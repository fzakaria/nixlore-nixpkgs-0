From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: fix riscv64-linux build
Date: Sun, 13 Sep 2026 23:38:55 +0000
Message-ID: <562779.c5657093235@nixpkgs.nixlore.dev>
In-Reply-To: <562779@nixpkgs.nixlore.dev>
References: <562779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562779#issuecomment-5657093235
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562779`
Commit: `f50fff8cfdc3ce0322348afa4b832965d89a30c6`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.alphashape
- python313Packages.brax
- python314Packages.alphashape
- python314Packages.emmiai-noether
- todds
- vtk_9_6

  :white_check_mark: 59 packages built:

- arrow
- bambuddy
- blender
- blendfarm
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
- inkscape-extensions.inkstitch
- ispc
- meshlab
- openimagedenoise
- openusd
- pixelorama
- python313Packages.embreex
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.mujoco-mjx
- python313Packages.openusd
- python313Packages.pymeshlab
- python313Packages.pyrender
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.embreex
- python314Packages.f3d
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.mujoco-mjx
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.pyrender
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- rbdoom-3-bfg

---

Error logs: `aarch64-linux`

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
  /nix/store/vlkbk5qk0n6w0gjkxwjqhydyhjlvff86-python3.13-numpy-2.5.2/lib/python3.13/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 12.53s ===========</pre>

python313Packages.brax
<pre>
brax/training/replay_buffers_test.py: 16 warnings
  /build/source/brax/training/replay_buffers.py:438: DeprecationWarning: `with mesh:` context manager has been deprecated. Please use `with jax.set_mesh(mesh):` instead.
    with self._mesh:

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl
  /build/source/brax/mjx/pipeline.py:77: DeprecationWarning: Accessing `contact` directly from `Data` is deprecated. Access it via `data._impl.contact` instead.
    brax_contact = _reformat_contact(sys, data.contact)

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
  /build/source/brax/mjx/pipeline.py:112: DeprecationWarning: Accessing `ncon` directly from `Data` is deprecated. Access it via `data._impl.ncon` instead.
    if data.ncon &gt; 0:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/envs/env_test.py::EnvTest::testSpeed0 - AssertionError: Array(694.3719, dtype=float32) not greater than 990.0
=========== 1 failed, 309 passed, 444 warnings in 2760.01s (0:46:00) ===========</pre>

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
  /nix/store/za49as3p6bicgyqzm0v7d47v3c3qa9va-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 27.46s ===========</pre>

python314Packages.emmiai-noether
<pre>    @pytest.mark.benchmark(group=&quot;radius&quot;)

tests/unit/noether/modeling/test_geometric_performance.py:104
  /build/source/tests/unit/noether/modeling/test_geometric_performance.py:104: PytestUnknownMarkWarning: Unknown pytest.mark.benchmark - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.benchmark(group=&quot;knn&quot;)

tests/unit/noether/modeling/modules/layers/test_rope_frequency.py::test_3d
tests/unit/noether/modeling/modules/test_rope.py::test_rope_standalone[real]
  /build/source/src/noether/modeling/modules/layers/rope_frequency.py:28: UserWarning: RopeFrequency implementation changed from real to complex because it is always faster, up to 70% for small models with low batch sizes. Consider setting implementation=&#x27;complex&#x27; for improved speed.
    warnings.warn(

tests/unit/noether/training/test_base_trainer.py::TestMaxUpdatesTrainingLoop::test_stops_at_exact_max_updates_mid_epoch
tests/unit/noether/training/test_base_trainer.py::TestMaxUpdatesTrainingLoop::test_stops_at_exact_max_updates_epoch_aligned
  /build/source/src/noether/training/trainers/base.py:517: UserWarning: Batch contains additional keys {&#x27;index&#x27;} or is missing keys: set()
    warnings.warn(f&quot;Batch contains additional keys {additional_keys} or is missing keys: {missing_keys}&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/noether/core/utils/common/test_stopwatch.py::test_real_time_accuracy - assert 0.12820023391395807 == 0.1 ± 0.02
= 1 failed, 1301 passed, 24 skipped, 181 deselected, 18 warnings in 322.00s (0:05:22) =</pre>

todds
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j12
[1/39] Compiling bc7e_ispc object files using /nix/store/5b8rh8m4nvd3034nxqbwl92rdqfyx068-ispc-1.31.0/bin/ispc
FAILED: [code=1] thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_ispc.h thirdparty/bc7enc_rdo/bc7e_ispc/bc7e.o thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_avx.o thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_sse2.o thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_sse4.o thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_avx2.o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_ispc.h /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e.o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_avx.o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_sse2.o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_sse4.o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_avx2.o
cd /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc &amp;&amp; /nix/store/5b8rh8m4nvd3034nxqbwl92rdqfyx068-ispc-1.31.0/bin/ispc --woff --pic -g -O3 /build/source/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e.ispc -o /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e.o -h /build/source/build/thirdparty/bc7enc_rdo/bc7e_ispc/bc7e_ispc.h --target=sse2,sse4,avx,avx2 --opt=disable-assertions
Error: Invalid architecture &quot;x86-64&quot;
       Options: aarch64_32, aarch64_be, aarch64, arm64_32, arm64, thumbeb,
       thumb, armeb, arm.
[2/39] Building CXX object src/util/CMakeFiles/todds_util.dir/string.cpp.o
[3/39] Building C object thirdparty/miniz/CMakeFiles/miniz.dir/miniz.c.o
[4/39] Building CXX object src/regex/CMakeFiles/todds_regex.dir/regex.cpp.o
[5/39] Building CXX object src/png/CMakeFiles/todds_png.dir/png.cpp.o
[6/39] Building CXX object src/image/CMakeFiles/todds_image.dir/image.cpp.o
[7/39] Building CXX object src/image/CMakeFiles/todds_image.dir/mipmap_image.cpp.o
[8/39] Building CXX object src/image/CMakeFiles/todds_image.dir/alpha_coverage.cpp.o
[9/39] Building CXX object src/image/CMakeFiles/todds_image.dir/image_types.cpp.o
[10/39] Building C object thirdparty/libspng/CMakeFiles/libspng.dir/spng.c.o
[11/39] Building CXX object src/arguments/CMakeFiles/todds_arguments.dir/arguments.cpp.o
ninja: build stopped: subcommand failed.</pre>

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
  /nix/store/9gv6jdrvbmafwz4ig673d206fa7wgy4a-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
