From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopengl: simplify patching, respect LD_PRELOAD_PATH
Date: Fri, 15 May 2026 22:36:58 +0000
Message-ID: <520169.c4464279289@nixpkgs.nixlore.dev>
In-Reply-To: <520169@nixpkgs.nixlore.dev>
References: <520169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520169#issuecomment-4464279289
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520169`
Commit: `a41fd1d9c516dc9214fec3cd7a2a6f6fb1bce319`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- gnuradioPackages.fosphor
- makehuman
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 124 packages built:

- blender
- blendfarm
- cfclient
- cfclient.dist
- exhibit
- f3d
- f3d.man
- friture
- friture.dist
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mnemosyne
- mnemosyne.dist
- mymcplus
- mymcplus.dist
- napari
- napari.dist
- opcua-client-gui
- opcua-client-gui.dist
- openusd
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist
- python313Packages.napari
- python313Packages.napari.dist
- python313Packages.openusd
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyopengl
- python313Packages.pyopengl.dist
- python313Packages.pyopengltk
- python313Packages.pyopengltk.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.dm-control
- python314Packages.dm-control.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.mujoco.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.openusd
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pyopengl
- python314Packages.pyopengl.dist
- python314Packages.pyopengltk
- python314Packages.pyopengltk.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- qradiolink
- sasview
- sasview.dist
- silx
- silx.dist
- tauon
- tauon.dist
- trunk-recorder
- vidcutter
- vidcutter.dist
- vtk_9_6
- x11docker
- xpra
- xpra.dist

---

Error logs: `x86_64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/jwf5zzrysvymsmlcd54227gv890jchp4-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
  CMakeLists.txt:34 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so (found suitable exact version &quot;3.13.12&quot;)
-- Could NOT find Git (missing: GIT_EXECUTABLE)
CMake Warning (dev) at CMakeLists.txt:94 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find Boost: missing: system (found /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.65&quot;))
CMake Error at CMakeLists.txt:97 (message):
  Boost required to compile gr-fosphor

-- Configuring incomplete, errors occurred!</pre>

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence &#x27;\D&#x27;
  value, type_ = &quot;%USERPROFILE%\Documents&quot;, winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File &quot;/build/makehuman-final/makehuman/./compile_targets.py&quot;, line 74, in &lt;module&gt;
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 404, in _packStringDict
    text = np.fromstring(text, dtype=&#x27;S1&#x27;)
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

python313Packages.brax
<pre>brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl
  /build/source/brax/mjx/pipeline.py:77: DeprecationWarning: Accessing `contact` directly from `Data` is deprecated. Access it via `data._impl.contact` instead.
    brax_contact = _reformat_contact(sys, data.contact)

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
  /build/source/brax/mjx/pipeline.py:112: DeprecationWarning: Accessing `ncon` directly from `Data` is deprecated. Access it via `data._impl.ncon` instead.
    if data.ncon &gt; 0:

brax/training/replay_buffers_test.py::QueueReplayTest::testInsert1
brax/training/replay_buffers_test.py::QueueReplayTest::testCyclicQueueSample1
brax/training/replay_buffers_test.py::QueueReplayTest::testQueueWrappedSample1
brax/training/replay_buffers_test.py::QueueReplayTest::testUniformSamplingQueueCyclicSample1
  /build/source/brax/training/replay_buffers.py:412: DeprecationWarning: jax.experimental.pjit.pjit has been deprecated. Please use `jax.jit` instead.
    self._partitioned_init = pjit.pjit(init, out_shardings=partition_spec)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/training/agents/ppo/checkpoint_test.py::CheckpointTest::test_save_and_load_checkpoint - AssertionError: array(0.) != 0.02
=========== 1 failed, 311 passed, 321 warnings in 452.84s (0:07:32) ============</pre>

xpraWithNvenc
<pre>
/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
