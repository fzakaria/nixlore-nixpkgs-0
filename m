From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qutip: 5.2.2 -> 5.2.3
Date: Thu, 19 Mar 2026 00:33:29 +0000
Message-ID: <495590.r3971791336@nixpkgs.nixlore.dev>
In-Reply-To: <495590@nixpkgs.nixlore.dev>
References: <495590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495590#pullrequestreview-3971791336
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some tests are not passing
```
=========================== short test summary info ============================
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[sparse-0.0031-0.009738899-overrotation] - assert 0.009739151729018533 == 0.009738899 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[sparse-0.01-0.03141463-overrotation] - assert 0.03142335382747088 == 0.03141463 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[sparse-0.031-0.09735089-overrotation] - assert 0.09761082039850766 == 0.09735089 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[sparse-0.1-0.3128689-overrotation] - assert 0.3216515427836914 == 0.3128689 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[sparse-0.31-0.9358596-overrotation] - assert 1.2206324284115788 == 0.9358596 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[dense-0.0031-0.009738899-overrotation] - assert 0.009739151729018533 == 0.009738899 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[dense-0.01-0.03141463-overrotation] - assert 0.03142335382747088 == 0.03141463 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[dense-0.031-0.09735089-overrotation] - assert 0.09761082039850766 == 0.09735089 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[dense-0.1-0.3128689-overrotation] - assert 0.3216515427836914 == 0.3128689 ± 1.0e-07
FAILED ../tests/core/test_metrics.py::Test_dnorm::test_qubit_known_cases[dense-0.31-0.9358596-overrotation] - assert 1.2206324284115788 == 0.9358596 ± 1.0e-07
FAILED ../tests/core/test_superop_reps.py::TestSuperopReps::test_chi_known[superop3-chi_expected3] - AssertionError: assert 7.123564136305711 < 1e-08
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[0-0.1-H_04] - AssertionError: assert Quantum objec...8148836e-18j]] == Quantum objec...00...
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[0-0.5-H_04] - AssertionError: assert Quantum objec...5896688e-17j]] == Quantum objec...+0...
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[0-1-H_04] - AssertionError: assert Quantum objec...6661801e-17j]] == Quantum objec...00...
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[0--1-H_04] - AssertionError: assert Quantum objec...6661801e-17j]] == Quantum objec...00...
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[-0.1-0.1-H_04] - AssertionError: assert Quantum objec...5988194e-18j]] == Quantum objec...+0...
FAILED ../tests/solver/test_dysolve_propagator.py::test_zeroth_order[-0.5-0.5-H_04] - AssertionError: assert Quantum objec...6661801e-17j]] == Quantum objec...00...
FAILED ../tests/solver/test_mesolve.py::TestMESolveStepFuncCoeff::test_py_coeff[dop853] - TypeError: 'float' object cannot be interpreted as an integer
FAILED ../tests/solver/test_mesolve.py::TestMESolveStepFuncCoeff::test_array_cte_coeff - TypeError: 'float' object cannot be interpreted as an integer
FAILED ../tests/solver/test_mesolve.py::TestMESolveStepFuncCoeff::test_array_t_coeff - TypeError: 'float' object cannot be interpreted as an integer
FAILED ../tests/solver/test_mesolve.py::TestMESolveStepFuncCoeff::test_array_str_coeff - TypeError: 'float' object cannot be interpreted as an integer
FAILED ../tests/solver/test_mesolve.py::TestMESolveStepFuncCoeff::test_array_str_py_coeff - TypeError: 'float' object cannot be interpreted as an integer
FAILED ../tests/solver/test_sesolve.py::TestSeSolve::test_sesolve_method[lsoda-unitary] - AssertionError: 
= 23 failed, 18358 passed, 93 skipped, 21 deselected, 6 xfailed, 1268 warnings, 21 rerun in 423.97s (0:07:03) =
```
