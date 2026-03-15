From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 1.2.0 -> 1.4.0
Date: Sun, 15 Mar 2026 17:22:26 +0000
Message-ID: <485054.c4063447784@nixpkgs.nixlore.dev>
In-Reply-To: <485054@nixpkgs.nixlore.dev>
References: <485054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485054#issuecomment-4063447784
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better! All of these failures are pre-existing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485054`
Commit: `0cdfc62837431ec4ed78af8fadcef78fe4714a3f`

---
### `aarch64-linux`

  :x: 32 packages failed to build:

- gplates
- openems
- osmscout-server
- otb
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- sonic-lineup
- valhalla

  :white_check_mark: 325 packages built:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- bitcoin
- bitcoind
- brise
- capnproto
- capnproto-java
- capnproto-rust
- capnproto.debug
- cargo-rr
- cloudcompare
- conmon-rs
- csxcad
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- fcitx5-rime
- flowgger
- freecad
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- g3proxy
- gdal (python313Packages.gdal)
- gdcm
- gitbutler
- gmt
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- ibus-engines.rime
- itk (itk_5)
- itk_5_2
- laminar
- laminar.doc
- librime
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_94.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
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
- lixPackageSets.lix_2_93.lix.debug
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
- lixStatic
- lixStatic.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mirtk
- mysql-workbench
- naja
- naja.dev
- naja.lib
- notify-client
- ocamlPackages.capnp (ocamlPackages_latest.capnp)
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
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
- python313Packages.f3d.man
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
- python313Packages.lida
- python313Packages.lida.dist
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
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.tiledb
- python313Packages.tiledb.dist
- python313Packages.vmas
- python313Packages.vmas.dist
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
- python314Packages.f3d.man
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
- python314Packages.lida
- python314Packages.lida.dist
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
- pytrainer
- pytrainer.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qgis.man
- qmapshack
- rime-data
- rime-ls
- rr
- rtabmap
- saga
- sequoia-sq
- sh4d0wup
- sonic-visualiser
- sumo
- supercell-wx
- surelog
- survex
- therion
- tiledb
- tunnelx
- turbo
- turbo-unwrapped
- uhdm
- umap
- umap.dist
- veilid
- veilid.dev
- veilid.lib
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `aarch64-linux`

gplates
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/3gxa4s9smhhmi763h97rm98a16blsig1-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/3gxa4s9smhhmi763h97rm98a16blsig1-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)

-- Configuring incomplete, errors occurred!</pre>

openems
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/a1wis5hpvics9crgjk7d3j4jfmwx46vs-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/a1wis5hpvics9crgjk7d3j4jfmwx46vs-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.momepy
<pre>collecting ...
collecting 0 items
collecting 212 items / 1 error
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 3.03s ===============================</pre>

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 4.04s ==================</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 423.38s (0:07:03) =</pre>

python314Packages.momepy
<pre>collecting ...
collecting 0 items
collecting 174 items / 1 error
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 3.02s ===============================</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 4.07s ==================</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 452.11s (0:07:32) =</pre>

python314Packages.pycapnp
<pre>                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
Traceback (most recent call last):
  File &quot;/build/source/test/../examples/async_ssl_calculator_client.py&quot;, line 331, in &lt;module&gt;
    loop = asyncio.get_event_loop()
  File &quot;/nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/asyncio/events.py&quot;, line 715, in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
Traceback (most recent call last):
  File &quot;/build/source/test/../examples/async_ssl_calculator_client.py&quot;, line 331, in &lt;module&gt;
    loop = asyncio.get_event_loop()
  File &quot;/nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/asyncio/events.py&quot;, line 715, in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
FAILED ../../../build/source/test/test_examples.py::test_ssl_async_example - AssertionError: Failed 2 server attempts
FAILED ../../../build/source/test/test_examples.py::test_async_ssl_calculator_example - AssertionError: Failed 2 server attempts
=================== 2 failed, 139 passed, 1 xfailed in 6.81s ===================</pre>

sonic-lineup
<pre>piper-vamp-cpp/vamp-server/simple-server.cpp:567:25: error: &#x27;class piper_vamp::CountingPluginHandleMapper&#x27; has no member named &#x27;pluginToHandle&#x27;
  567 |         auto h = mapper.pluginToHandle(freq.plugin);
      |                         ^~~~~~~~~~~~~~
piper-vamp-cpp/vamp-server/simple-server.cpp: In function &#x27;int main(int, char**)&#x27;:
piper-vamp-cpp/vamp-server/simple-server.cpp:743:33: error: &#x27;class piper_vamp::CountingPluginHandleMapper&#x27; has no member named &#x27;pluginToHandle&#x27;
  743 |                 auto h = mapper.pluginToHandle(request.finishRequest.plugin);
      |                                 ^~~~~~~~~~~~~~
piper-vamp-cpp/ext/base-n/include/basen.hpp: In instantiation of &#x27;void bn::impl::decode(Iter1, Iter1, Iter2) [with ConversionTraits = b64_conversion_traits; Iter1 = __gnu_cxx::__normal_iterator&lt;char*, std::__cxx11::basic_string&lt;char&gt; &gt;; Iter2 = std::back_insert_iterator&lt;std::__cxx11::basic_string&lt;char&gt; &gt;]&#x27;:
piper-vamp-cpp/ext/base-n/include/basen.hpp:284:34:   required from &#x27;void bn::decode_b64(Iter1, Iter1, Iter2) [with Iter1 = __gnu_cxx::__normal_iterator&lt;char*, std::__cxx11::basic_string&lt;char&gt; &gt;; Iter2 = std::back_insert_iterator&lt;std::__cxx11::basic_string&lt;char&gt; &gt;]&#x27;
  284 |     decode&lt;b64_conversion_traits&gt;(start, end, out);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
piper-vamp-cpp/vamp-json/VampJson.h:426:23:   required from here
  426 |         bn::decode_b64(encoded.begin(), encoded.end(), back_inserter(decoded));
      |         ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
piper-vamp-cpp/ext/base-n/include/basen.hpp:184:20: warning: conversion from &#x27;int&#x27; to &#x27;char&#x27; may change value [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wconversion-Wconversion8;;]
  184 |             buffer |= value &lt;&lt; (8 - output_current_bit - ConversionTraits::group_length());
      |             ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile.server:576: o/simple-server.o] Error 1
make[1]: Leaving directory &#x27;/build/sonic-lineup-1.1&#x27;
make: *** [Makefile:126: sub-server-pro-make_first-ordered] Error 2</pre>

valhalla
<pre>      |                                                                          ^
/nix/store/mgil30x3k6byp134r9xykjlii5a1l6id-gcc-15.2.0/include/c++/15.2.0/bits/stl_pair.h: In function &#x27;constexpr std::pair&lt;typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp&gt;::type&gt;::__type, typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp2&gt;::type&gt;::__type&gt; std::make_pair(_T1&amp;&amp;, _T2&amp;&amp;) [with _T1 = float&amp;; _T2 = float&amp;]&#x27;:
/nix/store/mgil30x3k6byp134r9xykjlii5a1l6id-gcc-15.2.0/include/c++/15.2.0/bits/stl_pair.h:1164:5: note: parameter passing for argument of type &#x27;std::pair&lt;float, float&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
 1164 |     make_pair(_T1&amp;&amp; __x, _T2&amp;&amp; __y)
      |     ^~~~~~~~~
In file included from /build/source/valhalla/baldr/graphreader.h:13,
                 from /build/source/valhalla/thor/route_matcher.h:8:
/build/source/valhalla/baldr/graphtile.h: In member function &#x27;valhalla::midgard::PointLL valhalla::baldr::GraphTile::get_node_ll(const valhalla::baldr::GraphId&amp;) const&#x27;:
/build/source/valhalla/baldr/graphtile.h:190:20: note: parameter passing for argument of type &#x27;valhalla::midgard::GeoPoint&lt;double&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  190 |   midgard::PointLL get_node_ll(const GraphId&amp; nodeid) const {
      |                    ^~~~~~~~~~~
/build/source/src/thor/route_matcher.cc: In static member function &#x27;static bool valhalla::thor::RouteMatcher::FormPath(const valhalla::sif::mode_costing_t&amp;, const valhalla::sif::TravelMode&amp;, valhalla::baldr::GraphReader&amp;, valhalla::Options&amp;, std::vector&lt;std::vector&lt;valhalla::thor::PathInfo&gt; &gt;&amp;)&#x27;:
/build/source/src/thor/route_matcher.cc:313:39: note: parameter passing for argument of type &#x27;std::pair&lt;float, float&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  313 |     distances.push_back(std::make_pair(d, total_distance));
      |                         ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
/build/source/src/thor/route_matcher.cc:381:16: note: parameter passing for argument of type &#x27;valhalla::midgard::GeoPoint&lt;double&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  381 |       if (to_ll(options.shape(index).ll()).ApproximatelyEqual(de_end_ll) &amp;&amp;
      |           ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 60%] Built target valhalla-thor
make: *** [Makefile:156: all] Error 2</pre>
