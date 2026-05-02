From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymc: 5.28.4 -> 5.28.5
Date: Sat, 02 May 2026 08:46:40 +0000
Message-ID: <515620.c4363436751@nixpkgs.nixlore.dev>
In-Reply-To: <515620@nixpkgs.nixlore.dev>
References: <515620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515620#issuecomment-4363436751
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515620`
Commit: `a0d19d9c5de7618ee7fb2a497fb9aa067a240288`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist

  :white_check_mark: 2 packages built:

- python313Packages.pymc
- python313Packages.pymc.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist

  :white_check_mark: 2 packages built:

- python313Packages.pymc
- python313Packages.pymc.dist

---

Error logs: `x86_64-linux`

python313Packages.nutpie
<pre>tests/test_pymc.py::test_dims_model[numba-None]
  /nix/store/v7fnrcvpn3wqkr78a3461adkhzks9c8r-python3.13-pymc-5.28.5/lib/python3.13/site-packages/pymc/dims/__init__.py:66: UserWarning: The `pymc.dims` module is experimental and may contain critical bugs (p=0.070).
  Please report any issues you encounter at https://github.com/pymc-devs/pymc/issues.
  API changes are expected in future releases.

    __init__()

tests/test_pymc.py::test_dims_model[numba-None]
  /nix/store/rsw2vk3hsrlmdd4xz0kb9x4amfhivba0-python3.13-pytensor-2.38.3/lib/python3.13/site-packages/pytensor/link/c/cmodule.py:2986: UserWarning: PyTensor could not link to a BLAS installation. Operations that might benefit from BLAS will be severely degraded.
  This usually happens when PyTensor is installed via pip. We recommend it be installed via conda/mamba/pixi instead.
  Alternatively, you can use an experimental backend such as Numba or JAX that perform their own BLAS optimizations, by setting `pytensor.config.mode == &#x27;NUMBA&#x27;` or passing `mode=&#x27;NUMBA&#x27;` when compiling a PyTensor function.
  For more options and details see https://pytensor.readthedocs.io/en/latest/troubleshooting.html#how-do-i-configure-test-my-blas-library
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pymc.py::test_non_identifier_names[numba-None] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
FAILED tests/test_pymc.py::test_non_identifier_names[jax-pytensor] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
FAILED tests/test_pymc.py::test_non_identifier_names[jax-jax] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
======= 3 failed, 60 passed, 2 xpassed, 12 warnings in 66.38s (0:01:06) ========</pre>

---

Error logs: `aarch64-linux`

python313Packages.nutpie
<pre>tests/test_pymc.py::test_dims_model[numba-None]
  /nix/store/bl8rxb699d8x4zkqf0ci3cq58b0lwj7c-python3.13-pymc-5.28.5/lib/python3.13/site-packages/pymc/dims/__init__.py:66: UserWarning: The `pymc.dims` module is experimental and may contain critical bugs (p=0.070).
  Please report any issues you encounter at https://github.com/pymc-devs/pymc/issues.
  API changes are expected in future releases.

    __init__()

tests/test_pymc.py::test_dims_model[numba-None]
  /nix/store/zpsv6y3ygp9c1sdc4gxcbgawiz4xkc25-python3.13-pytensor-2.38.3/lib/python3.13/site-packages/pytensor/link/c/cmodule.py:2986: UserWarning: PyTensor could not link to a BLAS installation. Operations that might benefit from BLAS will be severely degraded.
  This usually happens when PyTensor is installed via pip. We recommend it be installed via conda/mamba/pixi instead.
  Alternatively, you can use an experimental backend such as Numba or JAX that perform their own BLAS optimizations, by setting `pytensor.config.mode == &#x27;NUMBA&#x27;` or passing `mode=&#x27;NUMBA&#x27;` when compiling a PyTensor function.
  For more options and details see https://pytensor.readthedocs.io/en/latest/troubleshooting.html#how-do-i-configure-test-my-blas-library
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pymc.py::test_non_identifier_names[numba-None] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
FAILED tests/test_pymc.py::test_non_identifier_names[jax-pytensor] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
FAILED tests/test_pymc.py::test_non_identifier_names[jax-jax] - ValueError: Variable name &#x27;a/b&#x27; cannot contain &#x27;/&#x27;.
= 3 failed, 59 passed, 1 deselected, 2 xpassed, 12 warnings in 126.32s (0:02:06) =</pre>
