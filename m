From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Fri, 07 Nov 2025 20:04:53 +0000
Message-ID: <458786.c3504673096@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#issuecomment-3504673096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458786`
Commit: `1f3b369dbfc46d4647f4798979843e9af5899cb1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---

Error logs: `x86_64-linux`

or-tools
<pre>[  SKIPPED ] HighsIncrementalMultiObjectiveTest/IncrementalMultiObjectiveTest.ModifyAuxiliaryObjectiveSenseInMultiObjectiveModel/0
[  FAILED  ] 1 test, listed below:
[  FAILED  ] HighsMessageCallbackTest/MessageCallbackTest.ObjectiveValueAndEndingSubstring/1, where GetParam() = { solver_type: highs, support_message_callback: 1, support_interrupter: 0, integer_variables: 1, ending_substring: &quot;(heuristics)&quot;, solve_parameters: gscip { } gurobi { } glop { } cp_sat { } pdlp { } glpk { } highs { } }

 1 FAILED TEST

648/652 Test  #31: cxx_graph_min_cost_flow_test ...............................................   Passed   55.59 sec
649/652 Test #606: python_python_no_wait_baking_scheduling_sat ................................   Passed   35.63 sec
650/652 Test #173: python_linear_solver_model_builder_test ....................................   Passed   56.86 sec
651/652 Test  #14: cxx_algorithms_radix_sort_test .............................................   Passed   68.06 sec
652/652 Test  #55: cxx_sat_cp_model_presolve_random_test ......................................   Passed  145.55 sec

99% tests passed, 1 tests failed out of 652

Total Test time (real) = 146.13 sec

The following tests FAILED:
	166 - cxx_math_opt_solvers_highs_solver_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python312Packages.ortools
<pre>642/652 Test #160: cxx_math_opt_solvers_gscip_solver_test .....................................   Passed   38.03 sec
643/652 Test #487: python_contrib_magic_sequence_sat ..........................................   Passed   33.27 sec
644/652 Test #606: python_python_no_wait_baking_scheduling_sat ................................   Passed   33.88 sec
645/652 Test #616: python_python_qubo_sat .....................................................   Passed   34.79 sec
646/652 Test #344: cxx_math_opt_time_indexed_scheduling .......................................   Passed   44.90 sec
647/652 Test #510: python_contrib_permutation_flow_shop .......................................   Passed   54.77 sec
648/652 Test  #78: cxx_sat_integer_expr_test ..................................................   Passed   62.51 sec
649/652 Test  #31: cxx_graph_min_cost_flow_test ...............................................   Passed   65.40 sec
650/652 Test #173: python_linear_solver_model_builder_test ....................................   Passed   66.53 sec
651/652 Test  #14: cxx_algorithms_radix_sort_test .............................................   Passed   78.28 sec
652/652 Test  #55: cxx_sat_cp_model_presolve_random_test ......................................   Passed  154.30 sec

99% tests passed, 1 tests failed out of 652

Total Test time (real) = 154.41 sec

The following tests FAILED:
	166 - cxx_math_opt_solvers_highs_solver_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---

Error logs: `aarch64-linux`

or-tools
<pre>642/652 Test #649: python_tests_issue4 ........................................................   Passed    2.90 sec
643/652 Test #632: python_python_weighted_latency_problem_sat .................................   Passed    8.55 sec
644/652 Test #622: python_python_spread_robots_sat ............................................   Passed   24.86 sec
645/652 Test #606: python_python_no_wait_baking_scheduling_sat ................................   Passed   32.89 sec
646/652 Test  #31: cxx_graph_min_cost_flow_test ...............................................   Passed   69.54 sec
647/652 Test #616: python_python_qubo_sat .....................................................   Passed   33.47 sec
648/652 Test  #14: cxx_algorithms_radix_sort_test .............................................   Passed   77.33 sec
649/652 Test #173: python_linear_solver_model_builder_test ....................................   Passed   76.17 sec
650/652 Test #510: python_contrib_permutation_flow_shop .......................................   Passed   53.12 sec
651/652 Test #351: python_math_opt_time_indexed_scheduling ....................................   Passed   68.66 sec
652/652 Test  #55: cxx_sat_cp_model_presolve_random_test ......................................   Passed  177.53 sec

99% tests passed, 1 tests failed out of 652

Total Test time (real) = 178.64 sec

The following tests FAILED:
        166 - cxx_math_opt_solvers_highs_solver_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python312Packages.ortools
<pre>642/652 Test #613: python_python_prize_collecting_vrp_sat .....................................   Passed   19.77 sec
643/652 Test #623: python_python_steel_mill_slab_sat ..........................................   Passed   10.29 sec
644/652 Test #351: python_math_opt_time_indexed_scheduling ....................................   Passed   47.34 sec
645/652 Test #632: python_python_weighted_latency_problem_sat .................................   Passed    7.37 sec
646/652 Test #622: python_python_spread_robots_sat ............................................   Passed   17.73 sec
647/652 Test #606: python_python_no_wait_baking_scheduling_sat ................................   Passed   32.62 sec
648/652 Test  #14: cxx_algorithms_radix_sort_test .............................................   Passed   80.40 sec
649/652 Test #510: python_contrib_permutation_flow_shop .......................................   Passed   50.74 sec
650/652 Test #173: python_linear_solver_model_builder_test ....................................   Passed   76.20 sec
651/652 Test #616: python_python_qubo_sat .....................................................   Passed   33.51 sec
652/652 Test  #55: cxx_sat_cp_model_presolve_random_test ......................................   Passed  174.46 sec

99% tests passed, 1 tests failed out of 652

Total Test time (real) = 175.61 sec

The following tests FAILED:
        166 - cxx_math_opt_solvers_highs_solver_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
