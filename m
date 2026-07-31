From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 15.2.3 -> 15.4.1
Date: Fri, 31 Jul 2026 23:49:07 +0000
Message-ID: <541258.c5148403284@nixpkgs.nixlore.dev>
In-Reply-To: <541258@nixpkgs.nixlore.dev>
References: <541258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541258#issuecomment-5148403284
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541258`
Commit: `9f15ca6df1b6d752e0cf75dff9e4731c92fce3bc`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- otb
- python313Packages.crawl4ai
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.netbox-documents
- python313Packages.pandera
- python313Packages.pyotb
- python314Packages.crawl4ai
- python314Packages.pandera
- python314Packages.pyotb
- qgis
- qgis-ltr
- umap
- vpv

  :white_check_mark: 108 packages built:

- armadillo
- brlcad
- cai
- entwine
- froide
- froide-govplan
- gdal (python314Packages.gdal)
- gmt
- gnss-sdr
- grass
- haskellPackages.hgdal
- in-formant
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mysql-workbench
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- ocamlPackages.gdal
- ocamlPackages_latest.gdal
- octavePackages.mapping
- openmolcas
- openorbitaloptimizer
- openorienteering-mapper
- osmscout-server
- overturemaps
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.pygmt
- python313Packages.pyogrio
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.pygmt
- python314Packages.pyogrio
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.streamlit-folium
- python314Packages.wktutils
- pytrainer
- qmapshack
- saga
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- valhalla

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>	219 - render_expired_sock_memcached_default (Timeout)
	220 - render_expired_config_sock_memcached_default (Timeout)
	223 - render_list_sock_memcached_default (Timeout)
	224 - render_list_config_sock_memcached_default (Timeout)
	225 - render_list_stdin_sock_memcached_default (Timeout)
	226 - render_list_stdin_config_sock_memcached_default (Timeout)
	227 - render_old_sock_memcached_default (Timeout)
	228 - render_old_config_sock_memcached_default (Timeout)
	229 - render_old_config_timestamp_sock_memcached_default (Timeout)
	240 - render_expired_tcp_memcached_default (Timeout)
	241 - render_expired_config_tcp_memcached_default (Timeout)
	244 - render_list_tcp_memcached_default (Timeout)
	245 - render_list_config_tcp_memcached_default (Timeout)
	246 - render_list_stdin_tcp_memcached_default (Timeout)
	247 - render_list_stdin_config_tcp_memcached_default (Timeout)
	248 - render_old_tcp_memcached_default (Timeout)
	249 - render_old_config_tcp_memcached_default (Timeout)
	250 - render_old_config_timestamp_tcp_memcached_default (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

gplates
<pre>      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In function &#x27;std::vector&lt;GPlatesPropertyValues::RasterType::Type&gt; {anonymous}::get_supported_band_types(const char*)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:138:61: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  138 |                 char **driver_metadata = driver-&gt;GetMetadata();
      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In constructor &#x27;GPlatesFileIO::GDALRasterWriter::GDALRasterWriter(const QString&amp;, const GPlatesFileIO::RasterWriter::FormatInfo&amp;, unsigned int, unsigned int, unsigned int, GPlatesPropertyValues::RasterType::Type, bool)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:440:65: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  440 |         char **file_driver_metadata = d_file_driver-&gt;GetMetadata();
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                                 |
      |                                                                 CSLConstList {aka const char* const*}
[ 25%] Building CXX object src/CMakeFiles/gplates-lib.dir/file-io/GMTFormatDeformationExport.cc.o
make[2]: *** [src/CMakeFiles/gplates-lib.dir/build.make:3507: src/CMakeFiles/gplates-lib.dir/file-io/GdalRasterWriter.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

otb
<pre>-- Performing Test COMPILE_GDAL_HAS_OGR - Success
-- Performing Test GDAL_FORMATS_LIST
-- Performing Test GDAL_FORMATS_LIST - Success
-- Performing Test GDAL_HAS_JPEG
-- Performing Test GDAL_HAS_JPEG - Success
-- Performing Test GDAL_HAS_GTiff
-- Performing Test GDAL_HAS_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff
Setting GDAL_CONFIG_CHECKING to ON. (all GDAL tests will run again)
CMake Error at Modules/ThirdParty/GDAL/otb-module-init.cmake:51 (message):
  Compiling Test GDAL_CAN_CREATE_GTiff - Failed

Call Stack (most recent call first):
  Modules/ThirdParty/GDAL/otb-module-init.cmake:66 (error_message)
  Modules/ThirdParty/GDAL/otb-module-init.cmake:125 (gdal_try_run)
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7070 warnings in 1245.15s (0:20:45) =</pre>

python314Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7068 warnings in 1625.88s (0:27:05) =</pre>

vpv
<pre>[ 84%] Building CXX object CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o
[ 85%] Building CXX object CMakeFiles/libvpv.dir/src/ImageProvider.cpp.o
[ 85%] Building CXX object CMakeFiles/libvpv.dir/src/LoadingThread.cpp.o
[ 86%] Building CXX object CMakeFiles/libvpv.dir/src/Terminal.cpp.o
[ 87%] Building CXX object CMakeFiles/libvpv.dir/src/EditGUI.cpp.o
[ 88%] Building CXX object CMakeFiles/libvpv.dir/src/icons.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/OpenGLDebug.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/collection_expression.cpp.o
/build/source/src/ImageCollection.cpp: In function &#x27;std::vector&lt;std::filesystem::__cxx11::path&gt; unpack_gdal_subdatasets(const std::string&amp;)&#x27;:
/build/source/src/ImageCollection.cpp:376:40: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  376 |     char** subdatasets = g-&gt;GetMetadata(&quot;SUBDATASETS&quot;);
      |                          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
      |                                        |
      |                                        CSLConstList {aka const char* const*}
[ 90%] Building CXX object CMakeFiles/libvpv.dir/src/strutils.cpp.o
[ 91%] Building CXX object CMakeFiles/libvpv.dir/src/globals.cpp.o
make[2]: *** [CMakeFiles/libvpv.dir/build.make:359: CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: CMakeFiles/libvpv.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
