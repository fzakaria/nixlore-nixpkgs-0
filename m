From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: 1.3.2 -> 1.3.3
Date: Tue, 02 Jun 2026 00:15:55 +0000
Message-ID: <490947.c4597543928@nixpkgs.nixlore.dev>
In-Reply-To: <490947@nixpkgs.nixlore.dev>
References: <490947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490947#issuecomment-4597543928
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490947`
Commit: `d5fe4cc48f6e21bd460267d304bda63e2e284976`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.qpsolvers
- python314Packages.qpsolvers

  :white_check_mark: 23 packages built:

- python313Packages.brax
- python313Packages.control
- python313Packages.cvxopt
- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.mim-solvers
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.picos
- python313Packages.qutip
- python313Packages.scikit-survival
- python314Packages.control
- python314Packages.cvxopt
- python314Packages.cvxpy
- python314Packages.jaxopt
- python314Packages.mim-solvers
- python314Packages.osqp
- python314Packages.pepit
- python314Packages.picos
- python314Packages.qutip
- python314Packages.scikit-survival
- sage
- sageWithDoc

---

python313Packages.qpsolvers
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_solve_qp.py&quot;, line 570, in test
    self.assertIsNotNone(x)
    ~~~~~~~~~~~~~~~~~~~~^^^
AssertionError: unexpectedly None

======================================================================
FAIL: test_warmstart_highs (tests.test_solve_qp.TestSolveQP.test_warmstart_highs)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_solve_qp.py&quot;, line 712, in test
    self.assertIsNotNone(x)
    ~~~~~~~~~~~~~~~~~~~~^^^
AssertionError: unexpectedly None

----------------------------------------------------------------------
Ran 327 tests in 516.829s

FAILED (failures=18)</pre>

python314Packages.qpsolvers
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_solve_qp.py&quot;, line 570, in test
    self.assertIsNotNone(x)
    ~~~~~~~~~~~~~~~~~~~~^^^
AssertionError: unexpectedly None

======================================================================
FAIL: test_warmstart_highs (tests.test_solve_qp.TestSolveQP.test_warmstart_highs)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_solve_qp.py&quot;, line 712, in test
    self.assertIsNotNone(x)
    ~~~~~~~~~~~~~~~~~~~~^^^
AssertionError: unexpectedly None

----------------------------------------------------------------------
Ran 327 tests in 499.184s

FAILED (failures=18)</pre>
