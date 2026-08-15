From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.8.8 -> 1.8.12
Date: Sat, 15 Aug 2026 15:57:58 +0000
Message-ID: <450978.c5303029923@nixpkgs.nixlore.dev>
In-Reply-To: <450978@nixpkgs.nixlore.dev>
References: <450978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450978#issuecomment-5303029923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450978`
Commit: `89dfac494736dc40ff4cf580f76d1a5593417af4`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- c3d
- mrtrix

  :x: 6 packages failed to build:

- cloudcompare
- otb
- python313Packages.pyotb
- python314Packages.pyotb
- therion
- vtk_9_6

  :white_check_mark: 59 packages built:

- alembic
- ants
- appcsxcad
- bambuddy
- blender
- blendfarm
- csxcad
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdcm
- itk
- itk_5_2
- mirtk
- octavePackages.dicom
- openems
- openusd
- optiland
- paraview
- parmmg
- pcl
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.mayavi
- python313Packages.openusd
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.vtk
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.mayavi
- python314Packages.openusd
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.vtk
- qcsxcad
- rtabmap
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `aarch64-linux`

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/10lphnfp1f29qrbazd17mphyxbi90x65-qtbase-5.15.19-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/10lphnfp1f29qrbazd17mphyxbi90x65-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/10lphnfp1f29qrbazd17mphyxbi90x65-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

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

therion
<pre>/build/source/src/therion-core/thcs.cxx: In function &#x27;void thcs_add_cs(char*, char*)&#x27;:
/build/source/src/therion-core/thcs.cxx:145:62: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  145 |   if (thcs_parse(id) != TTCS_UNKNOWN) throw thexception(fmt::format(&quot;cs already exists -- {}&quot;, id));
      |                                                              ^~~~~~
/build/source/src/therion-core/thcs.cxx:146:53: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  146 |   if (!th_is_extkeyword(id)) throw thexception(fmt::format(&quot;invalid cs identifier -- {}&quot;, id));
      |                                                     ^~~~~~
/build/source/src/therion-core/thcs.cxx: In function &#x27;void thcs_add_cs_trans_single(const char*, const char*, const char*)&#x27;:
/build/source/src/therion-core/thcs.cxx:177:57: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  177 |         if (fcs == TTCS_UNKNOWN) throw thexception(fmt::format(&quot;unknown coordinate system -- {}&quot;, from_cs));
      |                                                         ^~~~~~
/build/source/src/therion-core/thcs.cxx:179:57: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  179 |         if (tcs == TTCS_UNKNOWN) throw thexception(fmt::format(&quot;unknown coordinate system -- {}&quot;, to_cs));
      |                                                         ^~~~~~
make[2]: *** [src/therion-core/CMakeFiles/therion-core.dir/build.make:198: src/therion-core/CMakeFiles/therion-core.dir/thcs.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5327: src/therion-core/CMakeFiles/therion-core.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 43%] Linking CXX executable loch
[ 43%] Built target loch
make: *** [Makefile:136: all] Error 2</pre>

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
  /nix/store/iabhmk7j5ajxxcdlchbr4rn216mppkva-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
