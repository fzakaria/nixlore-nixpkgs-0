From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: enable tests
Date: Sat, 15 Nov 2025 04:23:39 +0000
Message-ID: <458720.c3535769846@nixpkgs.nixlore.dev>
In-Reply-To: <458720@nixpkgs.nixlore.dev>
References: <458720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458720#issuecomment-3535769846
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458720`
Commit: `fc5cf31938b36b1c73407536c91e07c077270421`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist

---

Error logs: `x86_64-darwin`

python312Packages.boltztrap2
<pre>E        ACTUAL: array([[-1.650296e-01-6.428551e-15j, -1.171004e-01-1.944773e-14j,
E                1.153646e-02-3.424107e-16j, ..., -7.022013e-06+2.059828e-24j,
E               -1.240296e-06-8.061357e-22j,  6.696246e-07+1.213018e-22j],...
E        DESIRED: array([[-1.650296e-01-6.580596e-16j, -1.171004e-01-1.441497e-15j,
E                1.153646e-02-3.166899e-16j, ..., -1.240296e-06+1.198026e-22j,
E               -7.022013e-06-2.037889e-22j,  6.696246e-07+5.078019e-22j],...

tests/test_fite.py:73: AssertionError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: RuntimeWarning: numpy.ndarray size changed, may indicate binary incompatibility. Expected 16 from C header, got 96 from PyObject

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bandlib.py::test_DOS_Si - AssertionError:
FAILED tests/test_bandlib.py::test_BTPDOS_Si - AssertionError:
FAILED tests/test_bandlib.py::test_calc_cv_Si - AssertionError:
FAILED tests/test_bandlib.py::test_fermiintegrals_Si - AssertionError:
FAILED tests/test_fite.py::test_fitde3D_saved_noder - AssertionError:
======== 5 failed, 81 passed, 3 skipped, 1 warning in 592.04s (0:09:52) ========</pre>

python313Packages.boltztrap2
<pre>E        ACTUAL: array([[-1.650296e-01-6.428551e-15j, -1.171004e-01-1.944773e-14j,
E                1.153646e-02-3.424107e-16j, ..., -7.022013e-06+2.059828e-24j,
E               -1.240296e-06-8.061357e-22j,  6.696246e-07+1.213018e-22j],...
E        DESIRED: array([[-1.650296e-01-6.580596e-16j, -1.171004e-01-1.441497e-15j,
E                1.153646e-02-3.166899e-16j, ..., -1.240296e-06+1.198026e-22j,
E               -7.022013e-06-2.037889e-22j,  6.696246e-07+5.078019e-22j],...

tests/test_fite.py:73: AssertionError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: RuntimeWarning: numpy.ndarray size changed, may indicate binary incompatibility. Expected 16 from C header, got 96 from PyObject

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bandlib.py::test_DOS_Si - AssertionError:
FAILED tests/test_bandlib.py::test_BTPDOS_Si - AssertionError:
FAILED tests/test_bandlib.py::test_calc_cv_Si - AssertionError:
FAILED tests/test_bandlib.py::test_fermiintegrals_Si - AssertionError:
FAILED tests/test_fite.py::test_fitde3D_saved_noder - AssertionError:
======== 5 failed, 81 passed, 3 skipped, 1 warning in 590.21s (0:09:50) ========</pre>
