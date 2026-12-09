; manual test for the Equivalence to Implication Rule, backward direction
;
; important is that each direction divides by the prior of its own antecedent:
; Rain (0.2) and Wet (0.4) overlapping at 0.4 give Rain -> Wet at 0.857 and
; Wet -> Rain at 0.429

!(import! &self (library lib_import))
!(git-import! "https://github.com/trueagi-io/PLN.git")
!(import! &self (library PLN lib_pln))

;1. Set up PLN reasoning context
(= (STV Rain) (stv 0.2 1.0))
(= (STV Wet) (stv 0.4 1.0))

;2. Query PLN
!(test (PLN.Query ((Sentence ((Equivalence Rain
                                           Wet) (stv 0.4 0.9)) (1)))
                  (Implication Rain
                               Wet) 1)
       ((stv 0.8571428571428573 0.9) (1)))

!(test (PLN.Query ((Sentence ((Equivalence Rain
                                           Wet) (stv 0.4 0.9)) (1)))
                  (Implication Wet
                               Rain) 1)
       ((stv 0.42857142857142866 0.9) (1)))
