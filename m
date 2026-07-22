From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumps: 5.9.0 -> 5.9.1
Date: Wed, 22 Jul 2026 08:05:24 +0000
Message-ID: <544257.c5043410837@nixpkgs.nixlore.dev>
In-Reply-To: <544257@nixpkgs.nixlore.dev>
References: <544257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544257#issuecomment-5043410837
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544257`
Commit: `7c580bacc65b1a88c358a98652feb94568c7a41f`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- cloudcompare
- freecad
- otb
- python313Packages.emmiai-noether
- python313Packages.mayavi
- python313Packages.ortools
- python313Packages.pymedio
- python313Packages.pyotb
- python313Packages.pyprecice
- python313Packages.pyradiomics
- python313Packages.slothy
- python314Packages.emmiai-noether
- python314Packages.mayavi
- python314Packages.pymedio
- python314Packages.pyotb
- python314Packages.pyprecice
- python314Packages.pyradiomics
- vtk_9_6

  :white_check_mark: 131 packages built:

- aligator
- ants
- appcsxcad
- bambuddy
- bonmin
- c3d
- casadi
- crocoddyl
- csxcad
- dartsim
- dolfinx
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- gdcm
- getdp
- haskellPackages.casadi-bindings-internal
- howdy
- ipopt
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- mumps
- mumps-mpi
- ndcurves
- octavePackages.dicom
- openems
- openturns
- optiland
- pagmo2
- paraview
- parmmg
- pcl
- petsc
- pflotran
- pinocchio
- precice
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.cyipopt
- python313Packages.dartsim
- python313Packages.dicom2nifti
- python313Packages.example-robot-data
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mim-solvers
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.openturns
- python313Packages.optiland
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pinocchio
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.slepc4py
- python313Packages.torchio
- python313Packages.tsid
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.cyipopt
- python314Packages.dartsim
- python314Packages.dicom2nifti
- python314Packages.example-robot-data
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.mim-solvers
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.openturns
- python314Packages.optiland
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pinocchio
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.slepc4py
- python314Packages.torchio
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- slepc
- therion
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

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

python313Packages.emmiai-noether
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
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.61s ===============================</pre>

python313Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/03xk25r91h9aizzwvdva8l8hyyckas1q-python3.13-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1784656871.604544] [localhost:270  :0]       tcp_iface.c:982  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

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

python314Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.70s ===============================</pre>

python314Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/k6nz18xnzds8kfwcxr52cby2q91x4bh2-python3.14-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1784656932.280675] [localhost:272  :0]       tcp_iface.c:982  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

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
  /nix/store/v63sqzc251ad0cb4ws0p5n6ca79y8jmf-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
