From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autograd: don't test coverage
Date: Sat, 21 Mar 2026 12:35:24 +0000
Message-ID: <501669.c4103251707@nixpkgs.nixlore.dev>
In-Reply-To: <501669@nixpkgs.nixlore.dev>
References: <501669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501669#issuecomment-4103251707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501669`
Commit: `923eac67e6a07733f7a6d43f0d7e6f08d8f3b30b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pymanopt
- python313Packages.pymanopt.dist

  :white_check_mark: 24 packages built:

- python313Packages.autograd
- python313Packages.autograd-gamma
- python313Packages.autograd-gamma.dist
- python313Packages.autograd.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.meep
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python314Packages.autograd
- python314Packages.autograd-gamma
- python314Packages.autograd-gamma.dist
- python314Packages.autograd.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.meep
- python314Packages.pymoo
- python314Packages.pymoo.dist

---

Error logs: `x86_64-linux`

python313Packages.pymanopt
<pre>/nix/store/4czf6gbah29qr1nrslqja8lavxjca574-python3.13-pymanopt-2.2.1/lib/python3.13/site-packages/pymanopt/tools/diagnostics.py:28: ValueError
=============================== warnings summary ===============================
tests/test_examples.py::TestExamples::test_low_rank_matrix_approximation[pytorch]
  /nix/store/4czf6gbah29qr1nrslqja8lavxjca574-python3.13-pymanopt-2.2.1/lib/python3.13/site-packages/pymanopt/autodiff/backends/_pytorch.py:35: UserWarning: PyTorch does not support numpy arrays with negative strides. Copying array to normalize strides.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_examples.py::TestExamples::test_check_gradient[autograd] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_gradient[jax] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_gradient[numpy] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_gradient[pytorch] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_gradient[tensorflow] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_hessian[autograd] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_hessian[jax] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_hessian[numpy] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_hessian[pytorch] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_hessian[tensorflow] - ValueError: setting an array element with a sequence.
FAILED tests/test_examples.py::TestExamples::test_check_retraction[numpy] - ValueError: setting an array element with a sequence.
================== 11 failed, 453 passed, 1 warning in 55.45s ==================</pre>
