From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.blackjax: 1.5 -> 1.6
Date: Sat, 11 Jul 2026 07:10:39 +0000
Message-ID: <540508.c4943419719@nixpkgs.nixlore.dev>
In-Reply-To: <540508@nixpkgs.nixlore.dev>
References: <540508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540508#issuecomment-4943419719
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540508`
Commit: `df45d2371b15949bed7c64474976ca67e9654dfe`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.bambi
- python313Packages.nutpie
- python313Packages.pymc
- python313Packages.pytensor

  :white_check_mark: 14 packages built:

- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-plots
- python313Packages.blackjax
- python313Packages.corner
- python313Packages.jax-tap
- python313Packages.minikanren
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-plots
- python314Packages.blackjax
- python314Packages.corner
- python314Packages.jax-tap
- python314Packages.minikanren

---

python313Packages.pytensor
<pre>FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-overwrite_a-r] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-overwrite_a-raw_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-no_overwrite-economic] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-no_overwrite-full_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-no_overwrite-r] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[False-no_overwrite-raw_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-overwrite_a-economic] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-overwrite_a-full_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-overwrite_a-r] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-overwrite_a-raw_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-no_overwrite-economic] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-no_overwrite-full_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-no_overwrite-r] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/linalg/test_decomposition.py::TestDecompositions::test_qr[True-no_overwrite-raw_pivot] - DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no ...
FAILED tests/link/numba/test_extra_ops.py::test_Searchsorted[a1-v1-left-None-None] - AssertionError:
= 17 failed, 3649 passed, 459 skipped, 28 xfailed, 1014 warnings in 2005.21s (0:33:25) =
0.15245070853777254
0.15245070853777254
0.15245070853777254
0.15245070853777254</pre>
