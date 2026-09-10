From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.13.2 -> 3.13.3
Date: Thu, 10 Sep 2026 17:17:28 +0000
Message-ID: <561017.c5622621840@nixpkgs.nixlore.dev>
In-Reply-To: <561017@nixpkgs.nixlore.dev>
References: <561017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561017#issuecomment-5622621840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561017 --skip-package-regex daphne --skip-package-regex umap`
Commit: `a8f9f9bee8664815a9c1780012f3e674d2f7ebc6`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- brlcad
- cloudcompare
- froide
- gplates
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- qgis-ltr
- vtk_9_6

  :white_check_mark: 198 packages built:

- ants
- appcsxcad
- bambuddy
- c3d
- cai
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
- grass
- haskellPackages.hgdal
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mirtk
- mrtrix
- mysql-workbench
- netboxPlugins.netbox-documents
- ocamlPackages.gdal
- ocamlPackages_latest.gdal
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- optiland
- otb
- overturemaps
- pandera
- paraview
- parmmg
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresql17Packages.postgis
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.postgis
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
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
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pygmt
- python313Packages.pygrib
- python313Packages.pykrige
- python313Packages.pyogrio
- python313Packages.pyotb
- python313Packages.pyradiomics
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
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pygmt
- python314Packages.pygrib
- python314Packages.pykrige
- python314Packages.pyogrio
- python314Packages.pyotb
- python314Packages.pyradiomics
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
- qmapshack
- rtabmap
- saga
- simpleitk
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        Start 330: bad_httpd_config_23
330/333 Test #330: bad_httpd_config_23 ...................................................   Passed    0.03 sec
        Start 331: bad_httpd_config_24
331/333 Test #331: bad_httpd_config_24 ...................................................   Passed    0.03 sec
        Start 332: bad_httpd_config_25
332/333 Test #332: bad_httpd_config_25 ...................................................   Passed    0.04 sec
        Start 333: bad_httpd_config_26
333/333 Test #333: bad_httpd_config_26 ...................................................   Passed    0.03 sec

99% tests passed, 4 tests failed out of 333

Total Test time (real) = 747.49 sec

The following tests FAILED:
	 13 - render_expired_sock_file (Timeout)
	 14 - render_expired_config_sock_file (Timeout)
	 17 - render_list_sock_file (Timeout)
	 18 - render_list_config_sock_file (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

brlcad
<pre>  asked CMake to find a package configuration file provided by &quot;TinyGLTF&quot;,
  but CMake did not find one.

  Could not find a package configuration file provided by &quot;TinyGLTF&quot; with any
  of the following names:

    TinyGLTF.cps
    tinygltf.cps
    TinyGLTFConfig.cmake
    tinygltf-config.cmake

  Add the installation prefix of &quot;TinyGLTF&quot; to CMAKE_PREFIX_PATH or set
  &quot;TinyGLTF_DIR&quot; to a directory containing one of the above files.  If
  &quot;TinyGLTF&quot; provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  src/libgcv/plugins/gltf/CMakeLists.txt:1 (BRLCAD_Find_Package)

-- Configuring incomplete, errors occurred!</pre>

cloudcompare
<pre>/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/qCC/ccCommandLineCommands.cpp:6742:76: warning: &#x27;this&#x27; pointer is null [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-nonnull-Wnonnull8;;]
 6742 |                                 dataAsCloud-&gt;setCurrentDisplayedScalarField(dataWeightsSFIndex);
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
In file included from /build/source/libs/CCPluginAPI/include/ccCommandLineInterface.h:23,
                 from /build/source/qCC/ccCommandLineCommands.h:6,
                 from /build/source/qCC/ccCommandLineCommands.cpp:37:
/build/source/libs/qCC_db/include/ccPointCloud.h:251:14: note: in a call to non-static member function &#x27;void ccPointCloud::setCurrentDisplayedScalarField(int)&#x27;
  251 |         void setCurrentDisplayedScalarField(int index);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/qCC/ccCommandLineCommands.cpp:6756:77: warning: &#x27;this&#x27; pointer is null [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-nonnull-Wnonnull8;;]
 6756 |                                 modelAsCloud-&gt;setCurrentDisplayedScalarField(modelWeightsSFIndex);
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
/build/source/libs/qCC_db/include/ccPointCloud.h:251:14: note: in a call to non-static member function &#x27;void ccPointCloud::setCurrentDisplayedScalarField(int)&#x27;
  251 |         void setCurrentDisplayedScalarField(int index);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

froide
<pre>ERROR froide/account/tests/test_account.py::test_account_delete - django.db.utils.OperationalError: out of shared memory
ERROR froide/searchalert/tests.py::test_subscribe_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_admin.py::AdminActionTest::test_mark_checked - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_admin.py::AdminActionTest::test_approve - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_api.py::ApiTest::test_authentication_user_scope - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_account.py::test_profile_page - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::ApiTest::test_detail - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_api.py::ApiTest::test_authentication_not_loggedin - django.db.utils.OperationalError: out of shared memory
=========== 34 passed, 413 warnings, 297 errors in 230.91s (0:03:50) ===========
stopping postgresql
waiting for server to shut down....2026-09-10 17:09:04.121 UTC [4849] LOG:  received fast shutdown request
2026-09-10 17:09:04.173 UTC [4849] LOG:  aborting any active transactions
2026-09-10 17:09:04.220 UTC [4849] LOG:  background worker &quot;logical replication launcher&quot; (PID 4858) exited with exit code 1
..2026-09-10 17:09:06.981 UTC [4853] LOG:  checkpoint complete: wrote 4486 buffers (27.4%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=155.782 s, sync=2.462 s, total=158.529 s; sync files=30488, longest=0.035 s, average=0.001 s; distance=537354 kB, estimate=537354 kB; lsn=0/27B040D8, redo lsn=0/22428570
2026-09-10 17:09:06.987 UTC [4853] LOG:  shutting down
2026-09-10 17:09:06.989 UTC [4853] LOG:  checkpoint starting: shutdown immediate
.2026-09-10 17:09:07.268 UTC [4853] LOG:  checkpoint complete: wrote 2654 buffers (16.2%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 5 recycled; write=0.099 s, sync=0.132 s, total=0.281 s; sync files=1124, longest=0.035 s, average=0.001 s; distance=88942 kB, estimate=492512 kB; lsn=0/27B04150, redo lsn=0/27B04150
2026-09-10 17:09:07.424 UTC [4849] LOG:  database system is shut down
 done
server stopped</pre>

gplates
<pre>cc1plus: note: destination object is likely at address zero
In file included from /nix/store/3a8f1kpbz3fs87jjz3kd6zbngyy2h8db-boost-1.89.0-dev/include/boost/smart_ptr/detail/atomic_count.hpp:79,
                 from /nix/store/3a8f1kpbz3fs87jjz3kd6zbngyy2h8db-boost-1.89.0-dev/include/boost/detail/atomic_count.hpp:12,
                 from /build/source/src/utils/ReferenceCount.h:33,
                 from /build/source/src/app-logic/ReconstructionGeometry.h:35,
                 from /build/source/src/app-logic/ReconstructedFeatureGeometry.h:34,
                 from /build/source/src/app-logic/ReconstructMethodFlowline.h:31,
                 from /build/source/src/app-logic/ReconstructMethodFlowline.cc:29:
In member function &#x27;long int boost::detail::atomic_count::operator--()&#x27;,
    inlined from &#x27;long int GPlatesUtils::ReferenceCount&lt;Derived&gt;::decrement_ref_count() const [with Derived = GPlatesMaths::GeometryOnSphere]&#x27; at /build/source/src/utils/ReferenceCount.h:149:11,
    inlined from &#x27;void GPlatesUtils::intrusive_ptr_release(const ReferenceCount&lt;Derived&gt;*) [with Derived = GPlatesMaths::GeometryOnSphere]&#x27; at /build/source/src/utils/ReferenceCount.h:196:29,
    inlined from &#x27;GPlatesUtils::non_null_intrusive_ptr&lt;T, H&gt;::~non_null_intrusive_ptr() [with T = const GPlatesMaths::MultiPointOnSphere; H = GPlatesUtils::NullIntrusivePointerHandler]&#x27; at /build/source/src/utils/non_null_intrusive_ptr.h:96:30,
    inlined from &#x27;virtual void GPlatesAppLogic::{anonymous}::GetPresentDayGeometries::visit_gml_multi_point(GPlatesPropertyValues::GmlMultiPoint&amp;)&#x27; at /build/source/src/app-logic/ReconstructMethodFlowline.cc:94:35:
/nix/store/3a8f1kpbz3fs87jjz3kd6zbngyy2h8db-boost-1.89.0-dev/include/boost/smart_ptr/detail/atomic_count_gcc_atomic.hpp:43:34: warning: &#x27;unsigned int __atomic_add_fetch_4(volatile void*, unsigned int, int)&#x27; writing 4 bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-stringop-overflow-Wstringop-overflow=8;;]
   43 |         return __atomic_add_fetch( &amp;value_, -1, __ATOMIC_ACQ_REL );
      |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In member function &#x27;virtual void GPlatesAppLogic::{anonymous}::GetPresentDayGeometries::visit_gml_multi_point(GPlatesPropertyValues::GmlMultiPoint&amp;)&#x27;:
cc1plus: note: destination object is likely at address zero
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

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
  /nix/store/lis3yvv1hkn71ixli5908vq05vyafszj-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
