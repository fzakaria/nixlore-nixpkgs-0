From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radio-beam: 0.3.9 -> 0.3.10
Date: Mon, 05 Oct 2026 13:24:36 +0000
Message-ID: <559836.c5995375242@nixpkgs.nixlore.dev>
In-Reply-To: <559836@nixpkgs.nixlore.dev>
References: <559836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559836#issuecomment-5995375242
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559836`
Commit: `484edf86d7dba2030d6ddba6c3ff2f97f030e898`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist

  :white_check_mark: 4 packages built:

- python313Packages.radio-beam
- python313Packages.radio-beam.dist
- python314Packages.radio-beam
- python314Packages.radio-beam.dist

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
================= 1 deselected, 21 warnings, 1 error in 1.56s ==================</pre>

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
================= 1 deselected, 21 warnings, 1 error in 1.63s ==================</pre>
