From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scs: 3.3.0 -> 3.3.1
Date: Sat, 05 Sep 2026 21:56:38 +0000
Message-ID: <560323.c5555050778@nixpkgs.nixlore.dev>
In-Reply-To: <560323@nixpkgs.nixlore.dev>
References: <560323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560323#issuecomment-5555050778
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560323`
Commit: `cd942b98975299e8ecb684480e9ef64b7193de18`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.brax
- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit
- python313Packages.qpsolvers
- python313Packages.qutip
- python313Packages.scs
- python314Packages.cvxpy
- python314Packages.jaxopt
- python314Packages.pepit
- python314Packages.qpsolvers
- python314Packages.qutip
- python314Packages.scs
- scs

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.brax
- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit

  :white_check_mark: 8 packages built:

- python313Packages.qpsolvers
- python313Packages.scs
- python314Packages.cvxpy
- python314Packages.jaxopt
- python314Packages.pepit
- python314Packages.qpsolvers
- python314Packages.scs
- scs

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.qpsolvers
- python314Packages.qpsolvers

  :white_check_mark: 9 packages built:

- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit
- python313Packages.scs
- python314Packages.cvxpy
- python314Packages.jaxopt
- python314Packages.pepit
- python314Packages.scs
- scs

---

python313Packages.cvxpy
<pre>      default order (&#x27;C&#x27;) in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    problem.solve(solver=cp.GLPK_MI)

cvxpy/tests/test_zero_sized.py::TestZeroSizedShapes::test_reshape_zero_sized
  /build/source/cvxpy/tests/test_zero_sized.py:314: FutureWarning:
      You didn&#x27;t specify the order of the reshape expression. The default order
      used in CVXPY is Fortran (&#x27;F&#x27;) order. This default will change to match NumPy&#x27;s
      default order (&#x27;C&#x27;) in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    expr = cp.reshape(x, (0, 3))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cvxpy/tests/test_dqcp.py::TestDqcp::test_psd_constraint_bug - AssertionError: Regex pattern did not match.
  Expected regex: &#x27;(Max iters hit during bisection|Unable to find suitable interval for bisection)&#x27;
  Actual message: &#x27;Solver failed with status solver_error&#x27;
= 1 failed, 2479 passed, 773 skipped, 21 deselected, 519 warnings in 79.89s (0:01:19) =</pre>
