From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopengl: fix runtimeLibs, enable checks on linux
Date: Sun, 01 Nov 2026 00:57:11 +0000
Message-ID: <580590.c6551458516@nixpkgs.nixlore.dev>
In-Reply-To: <580590@nixpkgs.nixlore.dev>
References: <580590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590#issuecomment-6551458516
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580590 --skip-package python314Packages.openusd`
Commit: `75680aeff052d9468df226277265fb17087e1aaa`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.torchrl
- silx

  ✅ 100 packages built:

- cfclient
- blender-oneapi
- blendfarm
- friture
- blender
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gr-dect2
- inkcut
- inkscape-extensions.inkcut
- gnss-sdr
- gnuradio
- exhibit
- gnuradioPackages.fosphor
- mymcplus
- opcua-client-gui
- openusd
- f3d
- comfyui
- mnemosyne
- python313Packages.enamlx
- padne
- python313Packages.f3d
- napari
- minari
- python313Packages.dm-control
- python313Packages.evosax
- python313Packages.mjviser
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-warp
- python313Packages.napari
- python313Packages.openusd
- python313Packages.ale-py
- python313Packages.pettingzoo
- python313Packages.pglive
- python313Packages.pyopengl
- python313Packages.pyopengltk
- python313Packages.pyqtgraph
- python313Packages.padne
- python313Packages.shimmy
- python313Packages.brax
- python313Packages.minari
- python313Packages.skrl
- python313Packages.pyrender
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.tkinter-gl
- python313Packages.manimgl
- python313Packages.stytra
- python313Packages.gymnasium
- python313Packages.spyder
- python313Packages.lerobot
- python314Packages.enamlx
- python314Packages.ale-py
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.dm-control
- python314Packages.f3d
- python313Packages.snappy
- python314Packages.minari
- python314Packages.mujoco-mjx
- python314Packages.mujoco-warp
- python314Packages.manimgl
- python314Packages.padne
- python314Packages.pettingzoo
- python314Packages.pglive
- python314Packages.pyopengl
- python314Packages.pyopengltk
- python314Packages.pyqtgraph
- python314Packages.pyrender
- python314Packages.evosax
- python314Packages.brax
- python314Packages.skrl
- python314Packages.napari
- python314Packages.stable-baselines3
- python313Packages.vmas
- python314Packages.shimmy
- python314Packages.tkinter-gl
- python314Packages.vmas
- python314Packages.mujoco
- python314Packages.mjviser
- qradiolink
- python314Packages.tianshou
- python314Packages.spyder
- python314Packages.stytra
- spyder
- tauon
- vtk_9_6
- vidcutter
- trunk-recorder
- sasview
- rayforge
- xpra
- x11docker
- snappy-topology
- python314Packages.snappy
- xpraWithNvenc

---

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnaryTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnityMLAgentsEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnsqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VC1TransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPRewardTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecGymEnvTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormV2Config] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[WriterConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_parent_replay_write_and_post_collect_hook[True-multiprocessing-queue-1-True-1] - assert not True
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_process_slot_worker_failure_with_active_stream[reset] - assert False
= 8 failed, 24845 passed, 3407 skipped, 69 xfailed, 43386 warnings, 27 rerun in 3526.44s (0:58:46) =</pre>
