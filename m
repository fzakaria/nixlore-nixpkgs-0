From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Tue, 02 Sep 2025 13:02:55 +0000
Message-ID: <439528.c3245245703@nixpkgs.nixlore.dev>
In-Reply-To: <439528@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#issuecomment-3245245703
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439528`
Commit: `89dce5b36d83369ce870ae3c38b696ea381cc568`

---
### `x86_64-linux`

  :x: 32 packages failed to build:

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
- python312Packages.pandera
- python312Packages.pandera.dist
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
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 55 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pixelmatch
- python312Packages.pixelmatch.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pixelmatch
- python313Packages.pixelmatch.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- supercell-wx

---

Error logs: `x86_64-linux`

python312Packages.mapclassify
<pre>  /nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py:157: UserWarning: Numba not installed. Using slow pure python version.
    result = testfunction(**testargs)

mapclassify/tests/test_classify.py::TestClassify::test_fisher_jenks_sampled
  /build/source/mapclassify/classifiers.py:708: UserWarning: Numba not installed. Using slow pure python version.
    self._set_bins()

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
=================== 2 failed, 37 passed, 5 warnings in 5.19s ===================</pre>

python312Packages.msticpy
<pre>adding &#x27;msticpy/vis/vtobject_browser.py&#x27;
adding &#x27;msticpy-2.16.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;msticpy-2.16.2.dist-info/licenses/NOTICE.txt&#x27;
adding &#x27;msticpy-2.16.2.dist-info/METADATA&#x27;
adding &#x27;msticpy-2.16.2.dist-info/WHEEL&#x27;
adding &#x27;msticpy-2.16.2.dist-info/top_level.txt&#x27;
adding &#x27;msticpy-2.16.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built msticpy-2.16.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/msticpy-2.16.2...OK
Repacking wheel as ./msticpy-2.16.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for msticpy-2.16.2-py3-none-any.whl
  - azure-kusto-data&lt;=5.0.0,&gt;=4.4.0 not satisfied by version 5.0.5</pre>

python312Packages.odc-stac
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/fchziciizl7dmxlh4xdzqhfp0giklq6y-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;flit_core.buildapi&#x27;

ERROR Backend &#x27;flit_core.buildapi&#x27; is not available.</pre>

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
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 441.37s (0:07:21) =</pre>

python313Packages.mapclassify
<pre>  /nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py:157: UserWarning: Numba not installed. Using slow pure python version.
    result = testfunction(**testargs)

mapclassify/tests/test_classify.py::TestClassify::test_fisher_jenks_sampled
  /build/source/mapclassify/classifiers.py:708: UserWarning: Numba not installed. Using slow pure python version.
    self._set_bins()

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
=================== 2 failed, 37 passed, 5 warnings in 4.54s ===================</pre>

python313Packages.odc-stac
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;flit_core.buildapi&#x27;

ERROR Backend &#x27;flit_core.buildapi&#x27; is not available.</pre>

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
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 493.99s (0:08:13) =</pre>
