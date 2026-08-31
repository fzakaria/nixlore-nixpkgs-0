From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrl-cmakemodules: 2.2.4 -> 2.3.0
Date: Mon, 31 Aug 2026 09:25:30 +0000
Message-ID: <551441.c5476381647@nixpkgs.nixlore.dev>
In-Reply-To: <551441@nixpkgs.nixlore.dev>
References: <551441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551441#issuecomment-5476381647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551441`
Commit: `9fd9b12cdd47d4706ba875500831203e9eea1de9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.qpsolvers

  :white_check_mark: 45 packages built:

- aligator
- casadi
- coal
- crocoddyl
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- jrl-cmakemodules-scripts
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.qpsolvers
- python314Packages.tsid
- qgv
- toppra
- tsid

---
### `aarch64-linux`

  :white_check_mark: 46 packages built:

- aligator
- casadi
- coal
- crocoddyl
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- jrl-cmakemodules-scripts
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.qpsolvers
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.qpsolvers
- python314Packages.tsid
- qgv
- toppra
- tsid

---
### `aarch64-darwin`

  :white_check_mark: 46 packages built:

- aligator
- casadi
- coal
- crocoddyl
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- jrl-cmakemodules-scripts
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.qpsolvers
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.qpsolvers
- python314Packages.tsid
- qgv
- toppra
- tsid

---

python313Packages.qpsolvers
<pre>[piqp] build_time: 0.000044s, solve_time: 0.000060s
[proxqp] build_time: 0.000023s, solve_time: 0.000118s
[quadprog] build_time: 0.000027s, solve_time: 0.000042s
[scs] build_time: 0.000458s, solve_time: 0.000168s
....../nix/store/mqfjqncxdv37v9kh0x3d5qr2yyv0csrr-python3.13-osqp-1.1.3/lib/python3.13/site-packages/osqp/interface.py:405: PendingDeprecationWarning: The default value of raise_error will change to True in the future.
  warnings.warn(
......
======================================================================
FAIL: test_highs_tolerances (tests.test_highs.TestHiGHS.test_highs_tolerances)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_highs.py&quot;, line 37, in test_highs_tolerances
    self.assertIsNotNone(x)
    ~~~~~~~~~~~~~~~~~~~~^^^
AssertionError: unexpectedly None

----------------------------------------------------------------------
Ran 329 tests in 19.812s

FAILED (failures=1)</pre>
