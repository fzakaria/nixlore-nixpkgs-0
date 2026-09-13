From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.16.0 -> 3.1.17.0
Date: Sun, 13 Sep 2026 12:38:02 +0000
Message-ID: <562476.c5653308577@nixpkgs.nixlore.dev>
In-Reply-To: <562476@nixpkgs.nixlore.dev>
References: <562476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562476#issuecomment-5653308577
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562476`
Commit: `beedebc101293ce1ecdba3f6bf593725b6ff0871`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- blender
- blendfarm
- python313Packages.openusd
- vtk_9_6

  :white_check_mark: 70 packages built:

- arrow
- bambuddy
- colmap
- colmapWithCuda
- embree
- exhibit
- f3d
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_7.godot, godot_4, godot_4_7)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_7.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_7.export-template-mono)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godotPackages_4_5.export-template
- godotPackages_4_5.export-template-mono
- godot_4_5 (godotPackages_4_5.godot)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godotPackages_4_6.export-template
- godotPackages_4_6.export-template-mono
- godot_4_6 (godotPackages_4_6.godot)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godsvg
- gpupad
- inkscape-extensions.inkstitch
- material-maker
- materialx
- meshlab
- opengamepadui
- openimageio (python314Packages.openimageio)
- openshadinglanguage (python314Packages.openshadinglanguage)
- openusd
- pixelorama
- python313Packages.alphashape
- python313Packages.brax
- python313Packages.embreex
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.materialx
- python313Packages.mujoco-mjx
- python313Packages.openimageio
- python313Packages.openshadinglanguage
- python313Packages.pymeshlab
- python313Packages.pyrender
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.alphashape
- python314Packages.embreex
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.materialx
- python314Packages.mujoco-mjx
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.pyrender
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python313Packages.alphashape
- python314Packages.alphashape
- vtk_9_6

  :white_check_mark: 36 packages built:

- bambuddy
- blender
- colmap
- embree
- f3d
- inkscape-extensions.inkstitch
- materialx
- meshlab
- openimageio (python314Packages.openimageio)
- openshadinglanguage (python314Packages.openshadinglanguage)
- openusd
- python313Packages.embreex
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.materialx
- python313Packages.openimageio
- python313Packages.openshadinglanguage
- python313Packages.openusd
- python313Packages.pymeshlab
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.embreex
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.materialx
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy

---

python313Packages.openusd
<pre>[4093/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/drawModeStandin.cpp.o
[4094/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceBasisCurves.cpp.o
[4095/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceRenderPrims.cpp.o
[4096/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceNurbsCurves.cpp.o
[4097/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/adapterRegistry.cpp.o
[4098/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourcePrimvars.cpp.o
[4099/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourcePoints.cpp.o
[4100/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceUsdPrimInfo.cpp.o
[4101/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourcePointInstancer.cpp.o
[4102/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceVolume.cpp.o
[4103/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceTetMesh.cpp.o
[4104/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourcePrim.cpp.o
[4105/4874] Building CXX object pxr/imaging/hdx/CMakeFiles/hdx.dir/taskController.cpp.o
[4106/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceMaterial.cpp.o
[4107/4874] Building CXX object pxr/imaging/hdx/CMakeFiles/hdx.dir/taskControllerSceneIndex.cpp.o
[4108/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/drawModeAdapter.cpp.o
[4109/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/delegate.cpp.o
[4110/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceAttribute.cpp.o
[4111/4874] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/niInstanceAggregationSceneIndex.cpp.o
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

python313Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/5xkpi51cn31cg0q793x7ijqnyrxalc8w-python3.13-numpy-2.5.2/lib/python3.13/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 0.96s ============</pre>

python314Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/ldfwk9labqqwddfq1213lww6nqyqjdjr-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 0.97s ============</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiMetal, hgiInterop, hd, hdar, hdGp, hdsi,
  hdSt, hdx, hdStorm, hdEmbree, hioImageIO, hioOpenEXR, hioAvif, usdImaging,
  usdImagingGL, usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils,
  usdviewq, sdrGlslfx

Call Stack (most recent call first):
  /nix/store/gwhcr24d1pxr4wf04axnvdi2aflrb62p-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
