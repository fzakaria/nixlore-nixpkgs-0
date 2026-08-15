From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asdf-astropy: unbreak, ignore CacheMissingWarning
Date: Sat, 15 Aug 2026 13:30:36 +0000
Message-ID: <552806.c5302452773@nixpkgs.nixlore.dev>
In-Reply-To: <552806@nixpkgs.nixlore.dev>
References: <552806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552806#issuecomment-5302452773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552806`
Commit: `baf2dbb373bec9be961d6861dd18626ac4fad057`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.pvextractor
- python313Packages.spectral-cube
- python313Packages.sunpy
- python314Packages.pvextractor
- python314Packages.spectral-cube
- python314Packages.sunpy

  :white_check_mark: 10 packages built:

- python313Packages.aplpy
- python313Packages.asdf-astropy
- python313Packages.asdf-wcs-schemas
- python313Packages.gwcs
- python313Packages.reproject
- python314Packages.aplpy
- python314Packages.asdf-astropy
- python314Packages.asdf-wcs-schemas
- python314Packages.gwcs
- python314Packages.reproject

---

Error logs: `x86_64-linux`

python313Packages.spectral-cube
<pre>  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestSpectralCube::test_with_spectral_unit, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../../../nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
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
======================== 21 warnings, 1 error in 2.13s =========================</pre>

python313Packages.sunpy
<pre>../../nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/build/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=========== 5 skipped, 117 deselected, 4 warnings, 1 error in 5.03s ============</pre>

python314Packages.spectral-cube
<pre>  Test: build/lib/spectral_cube/tests/test_spectral_cube.py::TestSpectralCube::test_with_spectral_unit, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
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
======================== 21 warnings, 1 error in 2.23s =========================</pre>

python314Packages.sunpy
<pre>../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/build/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=========== 5 skipped, 117 deselected, 4 warnings, 1 error in 4.98s ============</pre>
