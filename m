From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Sat, 24 Jan 2026 14:36:24 +0000
Message-ID: <483150.c3794754746@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3794754746
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483150`
Commit: `af7bc76fe7a4994d09e3f4ab9a4f997fde0422b6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.ortools (python314Packages.ortools.python)

  :white_check_mark: 6 packages built:

- librelane
- librelane.dist
- magic-vlsi
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)

---

Error logs: `x86_64-linux`

python314Packages.ortools
<pre>E       ?                        +++++

../../../ortools/linear_solver/python/model_builder_test.py:2271: AssertionError
=========================== short test summary info ============================
FAILED ../../../ortools/linear_solver/python/model_builder_test.py::ModelBuilderExamplesTest::testInPlaceSumModifications
======================= 1 failed, 10410 passed in 38.10s =======================

211/213 Test  #31: cxx_graph_min_cost_flow_test .....................................   Passed   46.97 sec
212/213 Test  #14: cxx_algorithms_radix_sort_test ...................................   Passed   66.46 sec
213/213 Test  #55: cxx_sat_cp_model_presolve_random_test ............................   Passed   82.65 sec

99% tests passed, 2 tests failed out of 213

Total Test time (real) =  83.59 sec

The following tests FAILED:
	173 - python_linear_solver_model_builder_test (Failed)
	180 - python_sat_cp_model_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
