From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapclassify: disable tests depending on an internet connection
Date: Wed, 03 Sep 2025 16:39:32 +0000
Message-ID: <439902.c3249980094@nixpkgs.nixlore.dev>
In-Reply-To: <439902@nixpkgs.nixlore.dev>
References: <439902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439902#issuecomment-3249980094
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439902`
Commit: `4858a62b11cbd3798f6d38dea87366ae242460cf`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 59 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- supercell-wx

---

Error logs: `x86_64-linux`

python312Packages.folium
<pre>configfile: pyproject.toml
collecting ...
collecting 1 item
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/build/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.44s ========================</pre>

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 303.88s (0:05:03) =</pre>

python313Packages.folium
<pre>collecting ...
collecting 1 item
collecting 211 items / 1 error
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/build/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.62s ========================</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 487.77s (0:08:07) =</pre>
