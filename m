From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pims: fix broken tests
Date: Mon, 01 Jun 2026 23:19:35 +0000
Message-ID: <526910.c4597267155@nixpkgs.nixlore.dev>
In-Reply-To: <526910@nixpkgs.nixlore.dev>
References: <526910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526910#issuecomment-4597267155
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526910`
Commit: `b4edc57957036934bdf856b08a54d2cbe77ef886`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python313Packages.pvextractor
- python313Packages.stytra
- python313Packages.sunpy
- python314Packages.pvextractor
- python314Packages.stytra

  :white_check_mark: 11 packages built:

- python313Packages.aplpy
- python313Packages.dask-image
- python313Packages.pims
- python313Packages.reproject
- python313Packages.spectral-cube
- python314Packages.aplpy
- python314Packages.dask-image
- python314Packages.pims
- python314Packages.reproject
- python314Packages.spectral-cube
- python314Packages.sunpy

---

python313Packages.sunpy
<pre>../../../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/util/tests/test_logger.py::test_sunpy_warnings_logging - assert 2 == 1
 +  where 2 = len(WarningsChecker(record=True))
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 33.20s =====================================================</pre>
