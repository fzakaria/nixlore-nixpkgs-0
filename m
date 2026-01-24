From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Sat, 24 Jan 2026 14:19:24 +0000
Message-ID: <483150.c3794737492@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3794737492
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483150`
Commit: `d5e6ca0eaa85d0593f44fd4390305c1b8f3d7ce6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.ortools (python314Packages.ortools.python)

  :white_check_mark: 7 packages built:

- librelane
- librelane.dist
- magic-vlsi
- nixpkgs-manual
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)

---

Error logs: `x86_64-linux`

python314Packages.ortools
<pre>E       + (x0 + x1 + x2 + x3 + x4 + y0)
E       ?                        +++++

../../../ortools/linear_solver/python/model_builder_test.py:2271: AssertionError
=========================== short test summary info ============================
FAILED ../../../ortools/linear_solver/python/model_builder_test.py::ModelBuilderExamplesTest::testInPlaceSumModifications
======================= 1 failed, 10410 passed in 40.10s =======================

212/213 Test  #14: cxx_algorithms_radix_sort_test ...................................   Passed   75.71 sec
213/213 Test  #55: cxx_sat_cp_model_presolve_random_test ............................   Passed   82.19 sec

99% tests passed, 2 tests failed out of 213

Total Test time (real) =  83.16 sec

The following tests FAILED:
	173 - python_linear_solver_model_builder_test (Failed)
	180 - python_sat_cp_model_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
