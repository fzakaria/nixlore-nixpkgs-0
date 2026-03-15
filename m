From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 1.2.0 -> 1.4.0
Date: Sun, 15 Mar 2026 20:01:06 +0000
Message-ID: <485054.c4063781811@nixpkgs.nixlore.dev>
In-Reply-To: <485054@nixpkgs.nixlore.dev>
References: <485054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485054#issuecomment-4063781811
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these are pre-existing (including sequoia-sq, which seems to not fail on Hydra, but fails on the community builder).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485054`
Commit: `0cdfc62837431ec4ed78af8fadcef78fe4714a3f`

---
### `aarch64-darwin`

  :x: 33 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixStatic
- lixStatic.dev
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist
- sequoia-sq
- sh4d0wup
- surelog

  :white_check_mark: 255 packages built:

- ants
- bitcoin
- bitcoind
- capnproto
- capnproto-java
- capnproto-rust
- elmerfem
- f3d
- flowgger
- froide-govplan
- froide-govplan.dist
- g3proxy
- gdal (python313Packages.gdal)
- gdcm
- gitbutler
- gmt
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- itk (itk_5)
- itk_5_2
- librime
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist, lixPackageSets.stable.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_94.nurl, lixPackageSets.stable.nurl)
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.lix.devdoc
- lixPackageSets.lix_2_93.lix.doc
- lixPackageSets.lix_2_93.lix.man
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- lixPackageSets.lix_2_93.nurl
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- naja
- naja.dev
- naja.lib
- ocamlPackages.capnp (ocamlPackages_latest.capnp)
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- openorienteering-mapper
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- perses
- perses.cue
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pycapnp
- python313Packages.pycapnp.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.tiledb
- python313Packages.tiledb.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fiona
- python314Packages.fiona.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.gdal
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.tiledb
- python314Packages.tiledb.dist
- python314Packages.vtk
- python314Packages.wktutils
- python314Packages.wktutils.dist
- rime-data
- saga
- survex
- tiledb
- turbo
- turbo-unwrapped
- uhdm
- veilid
- veilid.dev
- veilid.lib
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `aarch64-darwin`

lixPackageSets.git.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_reference_checks.py::test_regression_partial_build[files0]
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:17: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:46: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/build/test_fixed.py:107: TODO(Commentator2.0, 2025-10): Doesn&#x27;t work for some reason, f1 test is kept for now
SKIPPED [6] ../tests/functional2/testlib/fixtures/nix.py:291: darwin does not support full sandboxing
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
====== 2 failed, 728 passed, 15 skipped, 3 xfailed, 10 warnings in 28.24s ======

Ok:                114
Fail:              1
Skipped:           9

Full log written to /nix/var/nix/builds/nix-33685-973331429/source/build/meson-logs/testlog.txt</pre>

python313Packages.momepy
<pre>configfile: pyproject.toml
collecting ...
collecting 0 items
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/nix/var/nix/builds/nix-33685-973331430/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.71s ===============================</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-33685-973331431/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-33685-973331431/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/builds/nix-33685-973331431/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8395 warnings in 189.66s (0:03:09) =</pre>

python314Packages.momepy
<pre>configfile: pyproject.toml
collecting ...
collecting 0 items
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/nix/var/nix/builds/nix-33685-973331433/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.76s ===============================</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-33685-973331434/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-33685-973331434/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/builds/nix-33685-973331434/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8394 warnings in 216.69s (0:03:36) =</pre>

python314Packages.pycapnp
<pre>                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-33685-973331435/source/test/../examples/async_ssl_calculator_client.py&quot;, line 331, in &lt;module&gt;
    loop = asyncio.get_event_loop()
  File &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/asyncio/events.py&quot;, line 715, in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-33685-973331435/source/test/../examples/async_ssl_calculator_client.py&quot;, line 331, in &lt;module&gt;
    loop = asyncio.get_event_loop()
  File &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/asyncio/events.py&quot;, line 715, in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
FAILED ../../var/nix/builds/nix-33685-973331435/source/test/test_examples.py::test_ssl_async_example - AssertionError: Failed 2 server attempts
FAILED ../../var/nix/builds/nix-33685-973331435/source/test/test_examples.py::test_async_ssl_calculator_example - AssertionError: Failed 2 server attempts
=================== 2 failed, 139 passed, 1 xfailed in 4.55s ===================</pre>

sequoia-sq
<pre>   Compiling toml_datetime v0.6.8
   Compiling number_prefix v0.4.0
   Compiling winnow v0.7.3
   Compiling toml_edit v0.22.24
   Compiling indicatif v0.17.11
   Compiling rpassword v7.3.1
error: failed to run custom build command for `sequoia-sq v1.3.1 (/nix/var/nix/builds/nix-33685-973331436/source)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-33685-973331436/source/target/release/build/sequoia-sq-963e4e77769843d1/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-env-changed=ASSET_OUT_DIR

  --- stderr

  thread &#x27;main&#x27; (12198312) panicked at build.rs:22:41:
  called `Result::unwrap()` on an `Err` value: Permission denied (os error 13)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

surelog
<pre>make[1]: *** [CMakeFiles/Makefile2:956: CMakeFiles/PrecompileUVM.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
/nix/var/nix/builds/nix-33685-973331437/source/src/roundtrip.cpp:1163:32: warning: variable &#x27;lhs&#x27; set but not used [-Wunused-but-set-variable]
 1163 |     if (const UHDM::any *const lhs = object-&gt;Lhs()) {
      |                                ^
/nix/var/nix/builds/nix-33685-973331437/source/src/roundtrip.cpp:1175:32: warning: variable &#x27;lhs&#x27; set but not used [-Wunused-but-set-variable]
 1175 |     if (const UHDM::any *const lhs = object-&gt;Lhs()) {
      |                                ^
/nix/var/nix/builds/nix-33685-973331437/source/src/roundtrip.cpp:1254:32: warning: variable &#x27;else_stmt&#x27; set but not used [-Wunused-but-set-variable]
 1254 |     if (const UHDM::any *const else_stmt = object-&gt;Else_stmt()) {
      |                                ^
/nix/var/nix/builds/nix-33685-973331437/source/src/roundtrip.cpp:1285:32: warning: variable &#x27;stmt&#x27; set but not used [-Wunused-but-set-variable]
 1285 |     if (const UHDM::any *const stmt = object-&gt;Stmt()) {
      |                                ^
[ 98%] Linking CXX executable bin/hellouhdm
[ 98%] Built target hellouhdm
4 warnings generated.
[ 98%] Linking CXX executable bin/roundtrip
[ 98%] Built target roundtrip
make: *** [Makefile:146: all] Error 2</pre>
