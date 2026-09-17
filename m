From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.8.1 -> 9.9.0
Date: Thu, 17 Sep 2026 23:47:56 +0000
Message-ID: <563627.c5722771537@nixpkgs.nixlore.dev>
In-Reply-To: <563627@nixpkgs.nixlore.dev>
References: <563627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563627#issuecomment-5722771537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563627 --skip-package-regex daphne --skip-package-regex umap`
Commit: `2bc18d8892db8a4e8a7e2b75020dde96935103f6`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- brlcad
- froide
- mapnik
- mysql-workbench
- ossim
- perlPackages.Tirex (perl5Packages.Tirex)
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.labelbox
- python314Packages.labelbox
- vtk_9_6

  :white_check_mark: 229 packages built:

- ants
- appcsxcad
- bambuddy
- c3d
- cai
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- fittrackee
- freecad
- froide-govplan
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- howdy
- itk (itk_5)
- itk_5_2
- libgeotiff
- liblas
- librasterlite2
- libspatialite
- linux-enable-ir-emitter
- mapcache
- mapproxy
- mapserver
- merkaartor
- mirtk
- mrtrix
- netboxPlugins.netbox-documents
- nominatim
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openems
- openorienteering-mapper
- optiland
- osm2pgsql
- osmscout-server
- otb
- overturemaps
- pandera
- paraview
- parmmg
- pcl
- pdal
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresql17Packages.postgis
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.postgis
- proj
- py3dtiles
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.basemap
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.dicom2nifti
- python313Packages.earth2studio
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gstools
- python313Packages.inequality
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.obspy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opencv4Full
- python313Packages.opensfm
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.py3dtiles
- python313Packages.pygmt
- python313Packages.pygrib
- python313Packages.pykrige
- python313Packages.pyogrio
- python313Packages.pyotb
- python313Packages.pyproj
- python313Packages.pyradiomics
- python313Packages.pyseries
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.shimmy
- python313Packages.simpleitk
- python313Packages.streamlit-folium
- python313Packages.torchio
- python313Packages.vmas
- python313Packages.vtk
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.basemap
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.dicom2nifti
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.earth2studio
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.folium
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gstools
- python314Packages.inequality
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.obspy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.opensfm
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.py3dtiles
- python314Packages.pygmt
- python314Packages.pygrib
- python314Packages.pykrige
- python314Packages.pyogrio
- python314Packages.pyotb
- python314Packages.pyproj
- python314Packages.pyradiomics
- python314Packages.pyseries
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.simpleitk
- python314Packages.streamlit-folium
- python314Packages.torchio
- python314Packages.vtk
- python314Packages.wktutils
- pytrainer
- qcsxcad
- qgis
- qgis-ltr
- qmapshack
- rtabmap
- saga
- simpleitk
- spatialite-gui
- spatialite-tools
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

brlcad
<pre>1062/1066 Test #1009: ged_test_drawing_select ....................................   Passed   10.93 sec
1063/1066 Test  #970: rt_search_stress ...........................................   Passed   12.22 sec
1064/1066 Test  #572: bu_mappedfile_parallel_2048 ................................   Passed   16.66 sec
1065/1066 Test  #973: rt_prim_tess ...............................................   Passed   57.78 sec
1066/1066 Test  #574: bu_mappedfile_parallel_16384 ...............................   Passed  387.23 sec

99% tests passed, 1 tests failed out of 1066

Total Test time (real) = 389.09 sec

The following tests FAILED:
	239 - bu_parallel_test (Subprocess aborted)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:76: CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/build/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:14943: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:14950: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:199: check] Error 2</pre>

froide
<pre>ERROR froide/foirequest/tests/test_misc.py::MailAttachmentSizeCheckerTest::test_attachment_size_checker - django.db.utils.OperationalError: out of shared memory
ERROR froide/searchalert/tests.py::test_change_alert_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_existing_import - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_proposals.py::test_new_publicbody_proposal - django.db.utils.OperationalError: out of shared memory
ERROR froide/searchalert/tests.py::test_collect_update - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_export_import - django.db.utils.OperationalError: out of shared memory
ERROR froide/document/tests.py::DocumentAccessTest::test_list_unlisted_documentcollection_api - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_api.py::ApiTest::test_authentication_profile_scope - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_api.py::ApiTest::test_authentication_not_loggedin - django.db.utils.OperationalError: out of shared memory
=========== 75 passed, 494 warnings, 256 errors in 115.03s (0:01:55) ===========
stopping postgresql
waiting for server to shut down....2026-09-17 23:35:39.523 UTC [4863] LOG:  received fast shutdown request
2026-09-17 23:35:39.534 UTC [4863] LOG:  aborting any active transactions
2026-09-17 23:35:39.539 UTC [4863] LOG:  background worker &quot;logical replication launcher&quot; (PID 4872) exited with exit code 1
2026-09-17 23:35:39.549 UTC [4867] LOG:  shutting down
2026-09-17 23:35:39.550 UTC [4867] LOG:  checkpoint starting: shutdown immediate
.2026-09-17 23:35:40.600 UTC [4867] LOG:  checkpoint complete: wrote 11601 buffers (70.8%), wrote 2 SLRU buffers; 0 WAL file(s) added, 0 removed, 30 recycled; write=0.224 s, sync=0.641 s, total=1.052 s; sync files=4640, longest=0.092 s, average=0.001 s; distance=503537 kB, estimate=530846 kB; lsn=0/40C80708, redo lsn=0/40C80708
2026-09-17 23:35:40.693 UTC [4863] LOG:  database system is shut down
 done
server stopped</pre>

mapnik
<pre>This warning is for project developers.  Use -Wno-author to suppress it.

CMake Warning (author) at utils/pgsql2sqlite/CMakeLists.txt:11 (target_link_libraries):
  The library that is being linked to, SQLite::SQLite3, is marked as being
  deprecated by the owner.  The message provided by the developer is:

  The target name SQLite::SQLite3 is deprecated.  Please use SQLite3::SQLite3
  instead.

This warning is for project developers.  Use -Wno-author to suppress it.

CMake Error in CMakeLists.txt:
  No known features for C compiler

  &quot;&quot;

  version .

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

mysql-workbench
<pre>/build/mysql-workbench-community-8.0.46-src/library/grt/src/grt.h:1816:37: note: remove the &#x27;&lt; &gt;&#x27;
[393/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_view.cpp.o
[394/788] Building CXX object frontend/linux/sqlide/CMakeFiles/sqlide.dir/recordset_view.cpp.o
In file included from /build/mysql-workbench-community-8.0.46-src/backend/wbpublic/grt/tree_model.h:33,
                 from /build/mysql-workbench-community-8.0.46-src/frontend/linux/linux_utilities/listmodel_wrapper.h:46,
                 from /build/mysql-workbench-community-8.0.46-src/frontend/linux/sqlide/grid_view_model.h:28,
                 from /build/mysql-workbench-community-8.0.46-src/frontend/linux/sqlide/grid_view.h:28,
                 from /build/mysql-workbench-community-8.0.46-src/frontend/linux/sqlide/recordset_view.h:28,
                 from /build/mysql-workbench-community-8.0.46-src/frontend/linux/sqlide/recordset_view.cpp:25:
/build/mysql-workbench-community-8.0.46-src/library/grt/src/grt.h:1388:40: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1388 |     explicit ListRef&lt;internal::Integer&gt;(const ValueRef &amp;lvalue) : BaseListRef(lvalue) {
      |                                        ^
/build/mysql-workbench-community-8.0.46-src/library/grt/src/grt.h:1388:40: note: remove the &#x27;&lt; &gt;&#x27;
/build/mysql-workbench-community-8.0.46-src/library/grt/src/grt.h:1816:37: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1816 |     explicit ListRef&lt;internal::Dict&gt;(const ValueRef &amp;lvalue) : BaseListRef(lvalue) {
      |                                     ^
/build/mysql-workbench-community-8.0.46-src/library/grt/src/grt.h:1816:37: note: remove the &#x27;&lt; &gt;&#x27;
[395/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_treeview.cpp.o
[396/788] Building CXX object library/forms/CMakeFiles/mforms.dir/jsonview.cpp.o
ninja: build stopped: subcommand failed.</pre>

ossim
<pre>

-- OSSIM_REVISION                  = &quot;2.12.0&quot;
-- FREETYPE_LIBRARY                = /nix/store/85v143gw8jcqjg04gxb38c4han2z7myb-freetype-2.14.3/lib/libfreetype.so
-- FREETYPE_INCLUDE                = /nix/store/xa5glgq2k665cnhn8qmslcfq4rw71ja8-freetype-2.14.3-dev/include/freetype2
-- GEOTIFF_LIBRARY                 = /nix/store/p63y9i532kbcgg32gjfwf79xaxm2bycw-libgeotiff-1.7.4/lib/libgeotiff.so
-- GEOTIFF_INCLUDE                 = /nix/store/qki7d75ljaq1hgd07dzpphbr50g2yndl-libgeotiff-1.7.4-dev/include
-- GEOTRANS_LIBRARY                =
-- GEOTRANS_INCLUDE                =
-- GEOS_C_LIBRARY                  = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/lib/libgeos_c.so
-- GEOS_INCLUDE                    = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/include
-- JPEG_LIBRARY                    = /nix/store/wfg9zbfa46hjr2qa7zb8yc7909si2w5l-libjpeg-turbo-3.1.4.1/lib/libjpeg.so
-- JPEG_INCLUDE                    = /nix/store/yl2lwwx4p4bbv99b9vb03s60qk05fh7i-libjpeg-turbo-3.1.4.1-dev/include
-- OSSIM DEPENDENT LIBRARIES       = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/lib/libgeos_c.so;/nix/store/wfg9zbfa46hjr2qa7zb8yc7909si2w5l-libjpeg-turbo-3.1.4.1/lib/libjpeg.so;/nix/store/j6a4iqpw44kzy6a2fa2hbrfrxzhvwd21-jsoncpp-1.9.8/lib/libjsoncpp.so;/nix/store/lw86vj9kfwgvlivg3p8qg2nibpmhmsl9-zlib-1.3.2/lib/libz.so;/nix/store/alw189csp6spfiw5np500xmfqsw67l0k-libtiff-4.7.2/lib/libtiff.so;/nix/store/s21axjr25zw6x9g6ripn7kamgbvw0y69-curl-8.22.0/lib/libcurl.so;/nix/store/7a0nx1a0rdc5s07vxrsdhplqnzncl5z9-sqlite-3.53.3/lib/libsqlite3.so;/nix/store/ipjz3mp0ch3335m16k28mnvkh2nb0r97-proj-9.9.0/lib/libproj.so;/nix/store/p63y9i532kbcgg32gjfwf79xaxm2bycw-libgeotiff-1.7.4/lib/libgeotiff.so;/nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libdl.so;/nix/store/85v143gw8jcqjg04gxb38c4han2z7myb-freetype-2.14.3/lib/libfreetype.so
-- OSSIM_HAS_HDF5                  = 0
################## end of OSSIM core library setup #########################

-- HDF5 components are being excluded from the build.
../include/ossim/ossimConfig.h;../include/ossim/ossimVersion.h
-- Configuring incomplete, errors occurred!</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/0rzgb43qcnxf755ksa3i80ms95978pkj-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
