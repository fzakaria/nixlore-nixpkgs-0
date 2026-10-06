From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy-healpix: 1.1.3 -> 2.0.1
Date: Tue, 06 Oct 2026 06:53:20 +0000
Message-ID: <545755.c6011037761@nixpkgs.nixlore.dev>
In-Reply-To: <545755@nixpkgs.nixlore.dev>
References: <545755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545755#issuecomment-6011037761
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545755`
Commit: `2c3fdcee27506eecf89ba0df322ff652e38b05bc`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist

  :white_check_mark: 12 packages built:

- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.astropy-healpix
- python313Packages.astropy-healpix.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.astropy-healpix
- python314Packages.astropy-healpix.dist
- python314Packages.reproject
- python314Packages.reproject.dist

---

Error logs: `aarch64-darwin`

python313Packages.spectral-cube
<pre>  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestSpectralCube::test_with_spectral_unit, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../../../../../nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestNumpyMethods::test_percentile, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR spectral_cube/tests/test_casafuncs.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
Test: build/lib/spectral_cube/tests/test_casafuncs.py::test_casa_read_basic, argvalues type: product
Please convert to a list or tuple.
See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 1 deselected, 21 warnings, 1 error in 1.50s ==================</pre>

python313Packages.sunpy
<pre>../../../../nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/biljjdj71a2rsk1mza945y9j87fw8v5d-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/private/tmp/nix-build-python3.13-sunpy-8.0.0.drv-0/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
====== 5 skipped, 117 deselected, 4 warnings, 1 error in 90.91s (0:01:30) ======</pre>

python314Packages.spectral-cube
<pre>  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestSpectralCube::test_with_spectral_unit, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../../../../../nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestNumpyMethods::test_percentile, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR spectral_cube/tests/test_casafuncs.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
Test: build/lib/spectral_cube/tests/test_casafuncs.py::test_casa_read_basic, argvalues type: product
Please convert to a list or tuple.
See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 1 deselected, 21 warnings, 1 error in 1.52s ==================</pre>

python314Packages.sunpy
<pre>../../../../nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../../../nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/private/tmp/nix-build-python3.14-sunpy-8.0.0.drv-0/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
====== 5 skipped, 117 deselected, 4 warnings, 1 error in 81.25s (0:01:21) ======</pre>
