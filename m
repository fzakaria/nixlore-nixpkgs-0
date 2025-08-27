From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: 2.2.3.250308 -> 2.3.2.250827
Date: Wed, 27 Aug 2025 23:54:55 +0000
Message-ID: <437714.c3230191619@nixpkgs.nixlore.dev>
In-Reply-To: <437714@nixpkgs.nixlore.dev>
References: <437714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437714#issuecomment-3230191619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437714`
Commit: `035445eaaa84134d4433dceef07aa4e0e89118c9`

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
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 353.93s (0:05:53) =</pre>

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
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 372.43s (0:06:12) =</pre>
