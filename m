From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pims: fix tests
Date: Tue, 02 Jun 2026 23:56:52 +0000
Message-ID: <526365.c4607925860@nixpkgs.nixlore.dev>
In-Reply-To: <526365@nixpkgs.nixlore.dev>
References: <526365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526365#issuecomment-4607925860
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526365`
Commit: [`ddeadc2f1cf0e19eec4dd3dcf2ebb5de0bf118b0`](https://github.com/NixOS/nixpkgs/commit/ddeadc2f1cf0e19eec4dd3dcf2ebb5de0bf118b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddeadc2f1cf0e19eec4dd3dcf2ebb5de0bf118b0..pull/526365/head))
Merge: [`c97ee4c98352cd37ed379f0475e30d0a63db7257`](https://github.com/NixOS/nixpkgs/commit/c97ee4c98352cd37ed379f0475e30d0a63db7257)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/26854185520

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python313Packages.sunpy.dist

  :white_check_mark: 38 packages built:

- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.ngff-zarr
- python313Packages.ngff-zarr.dist
- python313Packages.pims
- python313Packages.pims.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.dask-image
- python314Packages.dask-image.dist
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.ngff-zarr
- python314Packages.ngff-zarr.dist
- python314Packages.pims
- python314Packages.pims.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist

---

Error logs: `x86_64-linux`

python313Packages.sunpy
<pre>../../nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/util/tests/test_logger.py::test_sunpy_warnings_logging - assert 2 == 1
 +  where 2 = len(WarningsChecker(record=True))
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 33.92s =====================================================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python313Packages.sunpy.dist

  :white_check_mark: 30 packages built:

- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.pims
- python313Packages.pims.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.dask-image
- python314Packages.dask-image.dist
- python314Packages.pims
- python314Packages.pims.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist

---

Error logs: `aarch64-linux`

python313Packages.sunpy
<pre>../../nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/aqn0q8wpg6biijl07fz6321f7bdiibm1-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/util/tests/test_logger.py::test_sunpy_warnings_logging - assert 2 == 1
 +  where 2 = len(WarningsChecker(record=True))
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 20.02s =====================================================</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.stytra
- python314Packages.stytra.dist

  :white_check_mark: 22 packages built:

- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.pims
- python313Packages.pims.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.dask-image
- python314Packages.dask-image.dist
- python314Packages.pims
- python314Packages.pims.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist

---

Error logs: `aarch64-darwin`

python313Packages.sunpy
<pre>../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/util/tests/test_logger.py::test_sunpy_warnings_logging - assert 2 == 1
 +  where 2 = len(WarningsChecker(record=True))
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 36.04s =====================================================</pre>
