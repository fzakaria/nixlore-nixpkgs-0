From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pims: fix broken tests
Date: Mon, 01 Jun 2026 23:13:25 +0000
Message-ID: <526910.c4597235496@nixpkgs.nixlore.dev>
In-Reply-To: <526910@nixpkgs.nixlore.dev>
References: <526910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526910#issuecomment-4597235496
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526910`
Commit: `b4edc57957036934bdf856b08a54d2cbe77ef886`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.sunpy

  :white_check_mark: 19 packages built:

- python313Packages.aplpy
- python313Packages.dask-image
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python313Packages.pims
- python313Packages.pvextractor
- python313Packages.reproject
- python313Packages.spectral-cube
- python313Packages.stytra
- python314Packages.aplpy
- python314Packages.dask-image
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.pims
- python314Packages.pvextractor
- python314Packages.reproject
- python314Packages.spectral-cube
- python314Packages.stytra
- python314Packages.sunpy

---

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
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 15.79s =====================================================</pre>
