From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: 3.7.1 -> 3.7.2
Date: Thu, 21 Aug 2025 05:39:38 +0000
Message-ID: <435347.c3209069528@nixpkgs.nixlore.dev>
In-Reply-To: <435347@nixpkgs.nixlore.dev>
References: <435347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435347#issuecomment-3209069528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435347`
Commit: `34174803217b4415512832ee7d1bcc0153d8bcc3`

---
### `aarch64-linux`

  :x: 44 packages failed to build:

- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 68 packages built:

- mapproxy
- mapproxy.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist

---

Error logs: `aarch64-linux`

python312Packages.folium
<pre>platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module '/build/source/tests/snapshots/test_snapshots.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in <module>
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named 'pixelmatch'
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.65s ========================</pre>

python312Packages.mapclassify
<pre>
mapclassify/tests/test_classify.py::TestClassify::test_natural_breaks
  /nix/store/ix11mw5bfph784fkkxn8hlsqa621mqrh-python3.12-joblib-1.5.1/lib/python3.12/site-packages/joblib/externals/loky/backend/context.py:131: UserWarning: Could not find the number of physical cores for the following reason:
  found 0 physical cores < 1
  Returning the number of logical cores instead. You can silence this warning by setting LOKY_MAX_CPU_COUNT to the number of cores you want to use.
    warnings.warn(

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_map[png] - pyogrio.errors.DataSourceError: None: No such file or directory
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_most_recent_cmap[png] - pyogrio.errors.DataSourceError: None: No such file or directory
=================== 2 failed, 37 passed, 6 warnings in 6.18s ===================</pre>

python312Packages.odc-stac
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/k22npwvw96i5b4blkmfgcdgmrngq3ncl-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_model.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/gx1dsm9bdibbis1klwc1m349npi18b6q-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'flit_core.buildapi'

ERROR Backend 'flit_core.buildapi' is not available.</pre>

python313Packages.folium
<pre>platform linux -- Python 3.13.6, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module '/build/source/tests/snapshots/test_snapshots.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in <module>
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named 'pixelmatch'
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.63s ========================</pre>

python313Packages.mapclassify
<pre>
mapclassify/tests/test_classify.py::TestClassify::test_natural_breaks
  /nix/store/6r6lbr0xg2bbjgjxxgxhjj6ziia1pv7f-python3.13-joblib-1.5.1/lib/python3.13/site-packages/joblib/externals/loky/backend/context.py:131: UserWarning: Could not find the number of physical cores for the following reason:
  found 0 physical cores < 1
  Returning the number of logical cores instead. You can silence this warning by setting LOKY_MAX_CPU_COUNT to the number of cores you want to use.
    warnings.warn(

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_map[png] - pyogrio.errors.DataSourceError: None: No such file or directory
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_most_recent_cmap[png] - pyogrio.errors.DataSourceError: None: No such file or directory
=================== 2 failed, 37 passed, 6 warnings in 5.97s ===================</pre>

python313Packages.odc-stac
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_model.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/wr21kdsac86vd75f7d3nazi91m6lx7dw-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'flit_core.buildapi'

ERROR Backend 'flit_core.buildapi' is not available.</pre>
