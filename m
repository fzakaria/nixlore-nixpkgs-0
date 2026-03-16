From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Mon, 16 Mar 2026 03:37:54 +0000
Message-ID: <498606.c4064846799@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4064846799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498606`
Commit: `6a3934fe22d90835848cdd6409ce0850f5389565`

---
### `x86_64-linux`

  :x: 137 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- mapproxy
- mapproxy.dist
- openems
- osmscout-server
- otb
- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.basemap
- python314Packages.basemap.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.labelbox
- python314Packages.labelbox.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyproj
- python314Packages.pyproj.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- supercell-wx
- valhalla

  :white_check_mark: 206 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gnudatalanguage
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- howdy
- itk (itk_5)
- itk_5_2
- libgeotiff
- libgeotiff.dev
- liblas
- librasterlite2
- libspatialite
- libspatialite.dev
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapserver
- merkaartor
- mirtk
- mrtrix
- mysql-workbench
- nominatim
- nominatim.dist
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openorienteering-mapper
- osm2pgsql
- ossim
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- proj
- proj.dev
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
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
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
- python314Packages.gdal
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.vtk
- pytrainer
- pytrainer.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qgis.man
- qmapshack
- rtabmap
- saga
- simpleitk
- spatialite-gui
- spatialite-tools
- sumo
- survex
- therion
- tunnelx
- udig
- umap
- umap.dist
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>330/333 Test #330: bad_httpd_config_23 ...................................................   Passed    0.05 sec
        Start 331: bad_httpd_config_24
331/333 Test #331: bad_httpd_config_24 ...................................................   Passed    0.04 sec
        Start 332: bad_httpd_config_25
332/333 Test #332: bad_httpd_config_25 ...................................................   Passed    0.04 sec
        Start 333: bad_httpd_config_26
333/333 Test #333: bad_httpd_config_26 ...................................................   Passed    0.04 sec

98% tests passed, 5 tests failed out of 333

Total Test time (real) = 944.27 sec

The following tests FAILED:
         13 - render_expired_sock_file (Timeout)
         38 - render_list_tcp_file (Timeout)
         39 - render_list_config_tcp_file (Timeout)
        125 - render_expired_sock_memcached_custom (Timeout)
        126 - render_expired_config_sock_memcached_custom (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

gplates
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/bjj65mm9cv5mdchcqmhii8x39w75s9rc-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/bjj65mm9cv5mdchcqmhii8x39w75s9rc-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)

-- Configuring incomplete, errors occurred!</pre>

openems
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pyproj
<pre>test/test_transformer.py::test_transformer_group_allow_superseded_filter
  /nix/store/0s43iwvw5sl8yqwg58wi803qkpq2jz1m-python3.13-pyproj-3.7.2/lib/python3.13/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=au_icsm_National_84_02_07_01.tif, full_name=, package_name=, url=https://cdn.proj.org/au_icsm_National_84_02_07_01.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/crs/test_crs.py::test_coordinate_operation__from_user_input[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.CRSError: Invalid coordinate operation string: RGF93 v1 t...
FAILED test/crs/test_crs.py::test_coordinate_operation__from_string[urn:ogc:def:coordinateOperation:EPSG::1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/crs/test_crs.py::test_coordinate_operation__from_string[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.CRSError: Invalid coordinate operation string: RGF93 v1 t...
FAILED test/test_transformer.py::test_transformer_group__get_transform_crs - assert 3 == 1
FAILED test/test_transformer.py::test_transformer_allow_ballpark_filter - Failed: DID NOT RAISE &lt;class &#x27;pyproj.exceptions.ProjError&#x27;&gt;
FAILED test/test_transformer.py::test_transformer_authority_filter - AssertionError: assert &#x27;unavailable ...ans is called&#x27; == &#x27;Ballpark geo... 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[EPSG:1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.ProjError: Invalid projection RGF93 v1 to WGS 84 (1).: (I...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[urn:ogc:def:coordinateOperation:EPSG::1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__wkt_json[to_wkt] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__wkt_json[to_json] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_group_allow_ballpark_filter - assert not [&lt;Concatenated Operation Transformer: noop&gt;\nDescription: Invers...
FAILED test/test_transformer.py::test_transformer_group_authority_filter - assert 2 == 1
= 13 failed, 936 passed, 1 skipped, 22 deselected, 7 warnings in 89.43s (0:01:29) =</pre>

python314Packages.pyproj
<pre>test/test_transformer.py::test_transformer_group_allow_superseded_filter
  /nix/store/paixvjpv9hkswsc3wg4wbnvw12fka5zn-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=au_icsm_National_84_02_07_01.tif, full_name=, package_name=, url=https://cdn.proj.org/au_icsm_National_84_02_07_01.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/crs/test_crs.py::test_coordinate_operation__from_user_input[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.CRSError: Invalid coordinate operation string: RGF93 v1 t...
FAILED test/crs/test_crs.py::test_coordinate_operation__from_string[urn:ogc:def:coordinateOperation:EPSG::1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/crs/test_crs.py::test_coordinate_operation__from_string[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.CRSError: Invalid coordinate operation string: RGF93 v1 t...
FAILED test/test_transformer.py::test_transformer_group__get_transform_crs - assert 3 == 1
FAILED test/test_transformer.py::test_transformer_allow_ballpark_filter - Failed: DID NOT RAISE &lt;class &#x27;pyproj.exceptions.ProjError&#x27;&gt;
FAILED test/test_transformer.py::test_transformer_authority_filter - AssertionError: assert &#x27;unavailable ...ans is called&#x27; == &#x27;Ballpark geo... 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[EPSG:1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[RGF93 v1 to WGS 84 (1)] - pyproj.exceptions.ProjError: Invalid projection RGF93 v1 to WGS 84 (1).: (I...
FAILED test/test_transformer.py::test_transformer_from_pipeline__input_types[urn:ogc:def:coordinateOperation:EPSG::1671] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__wkt_json[to_wkt] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_from_pipeline__wkt_json[to_json] - AssertionError: assert &#x27;ETRS89-FRA [...to WGS 84 (1)&#x27; == &#x27;RGF93 v1 to WGS 8...
FAILED test/test_transformer.py::test_transformer_group_allow_ballpark_filter - assert not [&lt;Concatenated Operation Transformer: noop&gt;\nDescription: Invers...
FAILED test/test_transformer.py::test_transformer_group_authority_filter - assert 2 == 1
= 13 failed, 936 passed, 1 skipped, 22 deselected, 7 warnings in 93.12s (0:01:33) =</pre>

valhalla
<pre>make[1]: *** [CMakeFiles/Makefile2:1836: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 47%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/polygon_search.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/isochrone_action.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/locate_action.cc.o
[ 48%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/geometry_helpers.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/node_search.cc.o
[ 49%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/route_action.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/map_matcher_factory.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/config.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/search.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/trace_route_action.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/candidate_search.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/map_matcher.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/match_route.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/transition_cost_model.cc.o
[ 52%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/viterbi_search.cc.o
[ 52%] Built target valhalla-meili
[ 52%] Built target valhalla-loki
make: *** [Makefile:156: all] Error 2</pre>
