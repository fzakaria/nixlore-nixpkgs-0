From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pandas-stubs: 2.2.3.250308 -> 2.3.0.250703-unstable-2025-08-25; fix build
Date: Tue, 26 Aug 2025 02:08:09 +0000
Message-ID: <436974.c3222316237@nixpkgs.nixlore.dev>
In-Reply-To: <436974@nixpkgs.nixlore.dev>
References: <436974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436974#issuecomment-3222316237
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436974`
Commit: `434df3ff282860b4b41a2c39920d915a87ac61fa`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- contact
- contact.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 23 packages built:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- contact
- contact.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 18 packages built:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- tocpdf
- tocpdf.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 23 packages built:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 23 packages built:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 141.81s (0:02:21) =</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 134.57s (0:02:14) =</pre>

---

Error logs: `aarch64-linux`

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 326.16s (0:05:26) =</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 319.84s (0:05:19) =</pre>

---

Error logs: `x86_64-darwin`

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3921 passed, 47 skipped, 12 deselected, 47 xfailed, 7628 warnings in 217.67s (0:03:37) =</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-build-python3.13-pandera-0.25.0.drv-0/b/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /nix/var/nix/builds/nix-build-python3.13-pandera-0.25.0.drv-0/b/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /nix/var/nix/builds/nix-build-python3.13-pandera-0.25.0.drv-0/b/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3916 passed, 47 skipped, 17 deselected, 47 xfailed, 7628 warnings in 196.01s (0:03:16) =</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-build-python3.12-pandera-0.25.0.drv-0/b/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /nix/var/nix/builds/nix-build-python3.12-pandera-0.25.0.drv-0/b/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /nix/var/nix/builds/nix-build-python3.12-pandera-0.25.0.drv-0/b/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3885 passed, 47 skipped, 12 deselected, 47 xfailed, 7622 warnings in 124.70s (0:02:04) =</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() >= 0

tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
= 3 failed, 3880 passed, 47 skipped, 17 deselected, 47 xfailed, 7622 warnings in 110.82s (0:01:50) =</pre>
