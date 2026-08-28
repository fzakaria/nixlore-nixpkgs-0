From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: enable __structuredAttrs
Date: Fri, 28 Aug 2026 12:40:09 +0000
Message-ID: <556635.c5452614852@nixpkgs.nixlore.dev>
In-Reply-To: <556635@nixpkgs.nixlore.dev>
References: <556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556635#issuecomment-5452614852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556635`
Commit: `54908eb75ec6a52e8788e5643e21ddf54c774e90`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- cloudcompare
- otb
- python313Packages.pyotb
- python313Packages.pyradiomics
- python314Packages.pyotb
- python314Packages.pyradiomics
- therion
- vtk_9_6

  :white_check_mark: 91 packages built:

- adios2
- ants
- appcsxcad
- bambuddy
- c3d
- csxcad
- dolfinx
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdcm
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- optiland
- paraview
- parmmg
- pcl
- python313Packages.adios2
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fabio
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.hdf5plugin
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.nexusformat
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.adios2
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fabio
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.hdf5plugin
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.nexusformat
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- rtabmap
- silx
- simpleitk
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- zfp

---

Error logs: `x86_64-linux`

cloudcompare
<pre>  612 |     QStringList split(QChar sep, SplitBehavior behavior,
      |                 ^~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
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

python313Packages.pyradiomics
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

therion
<pre>/build/source/src/therion-core/thdataobject.cxx:450:38: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  450 |               throw thexception(fmt::format(&quot;longitude out of range -- {}&quot;, thcs_get_data(this-&gt;cs)-&gt;swap ? src_y : src_x));
      |                                      ^~~~~~
/build/source/src/therion-core/thdataobject.cxx:453:38: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  453 |               throw thexception(fmt::format(&quot;latitude out of range -- {}&quot;, thcs_get_data(this-&gt;cs)-&gt;swap ? src_x : src_y));
      |                                      ^~~~~~
/build/source/src/therion-core/thdataobject.cxx: In member function &#x27;void thdataobject::convert_cs(int, double, double, double&amp;, double&amp;)&#x27;:
/build/source/src/therion-core/thdataobject.cxx:512:30: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  512 |       throw thexception(fmt::format(&quot;mixing local and global coordinate systems not allowed -- {} [{}] conflict with cs specification at {} [{}]&quot;, this-&gt;source.name, this-&gt;source.line, thcfg.outcs_def.name, thcfg.outcs_def.line));
      |                              ^~~~~~
/build/source/src/therion-core/thdataobject.cxx: In member function &#x27;void thdataobject::parse_attribute(const char*, const char*)&#x27;:
/build/source/src/therion-core/thdataobject.cxx:541:28: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  541 |     throw thexception(fmt::format(&quot;invalid characters in attribute name -- {}&quot;, name));
      |                            ^~~~~~
make[2]: *** [src/therion-core/CMakeFiles/therion-core.dir/build.make:254: src/therion-core/CMakeFiles/therion-core.dir/thdataobject.cxx.o] Error 1
[ 48%] Linking CXX executable loch
make[1]: *** [CMakeFiles/Makefile2:5327: src/therion-core/CMakeFiles/therion-core.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 48%] Built target loch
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
  /nix/store/lbwbbjy8bbyxlw7is744q5lvjc6dwzcz-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
