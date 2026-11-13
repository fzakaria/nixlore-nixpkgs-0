From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-core: 1.3.5 -> 1.3.8
Date: Fri, 13 Nov 2026 10:43:10 +0000
Message-ID: <565710.c6850582406@nixpkgs.nixlore.dev>
In-Reply-To: <565710@nixpkgs.nixlore.dev>
References: <565710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565710#issuecomment-6850582406
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565710`
Commit: `bc1bdeb947c1919bba50790af12468726af38ba9`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python313Packages.executorch
- python313Packages.unsloth
- python313Packages.mmcv
- python314Packages.executorch
- python314Packages.mmcv
- python314Packages.unsloth
- python313Packages.torchrl

  ✅ 23 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.hydra-core
- python313Packages.dvc-hdfs
- python313Packages.hydra-joblib-launcher
- python313Packages.nocturne
- python313Packages.sam2
- python313Packages.mmengine
- python313Packages.emmiai-noether
- python313Packages.earth2studio
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python313Packages.xformers
- python314Packages.emmiai-noether
- python314Packages.hydra-core
- python314Packages.earth2studio
- python314Packages.dvc
- python314Packages.nocturne
- python314Packages.sam2
- python314Packages.mmengine
- python314Packages.xformers

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p64-avx512skx-u128.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:2614: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:254: portable_lib] Error 2
error: command &#x27;/nix/store/nhjvbxsnlfm0q3z1ydgbfdfj5y7bgad0-python3.13-cmake-4.4.4/bin/cmake&#x27; failed with exit code 2

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.unsloth
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/h7rsysfn6x6lbkvv4f4bv86nl39a41jr-python3.13-unsloth-2026.11.2/lib/python3.13/site-packages/unsloth/__init__.py&quot;, line 2157, in &lt;module&gt;
    from ._gpu_init import *
  File &quot;/nix/store/h7rsysfn6x6lbkvv4f4bv86nl39a41jr-python3.13-unsloth-2026.11.2/lib/python3.13/site-packages/unsloth/_gpu_init.py&quot;, line 112, in &lt;module&gt;
    torchvision_compatibility_check()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/h7rsysfn6x6lbkvv4f4bv86nl39a41jr-python3.13-unsloth-2026.11.2/lib/python3.13/site-packages/unsloth/import_fixes.py&quot;, line 6070, in torchvision_compatibility_check
    raise ImportError(message)
ImportError: Unsloth: torch==2.15.0 requires torchvision&gt;=0.30.0, but found torchvision==0.29.2. Try updating torchvision via `pip install --upgrade &quot;torchvision&gt;=0.30.0&quot;`. Please refer to https://pytorch.org/get-started/previous-versions/ for more information.</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f1jj9cndshxknbdsbcj39fcgwnfvm0gh-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2551, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f1jj9cndshxknbdsbcj39fcgwnfvm0gh-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2997, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.executorch
<pre>[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p64-avx512skx-u128.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:2614: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:254: portable_lib] Error 2
error: command &#x27;/nix/store/7lw53vjfg1film4cpnik5ajmmabbdx0r-python3.14-cmake-4.4.4/bin/cmake&#x27; failed with exit code 2

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/aas1gpm3gbrl274rq51rinnih87rzddi-python3.14-torch-2.15.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2551, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/aas1gpm3gbrl274rq51rinnih87rzddi-python3.14-torch-2.15.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2997, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.unsloth
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/mwvrcwlwnhgnnhncwqsjkj3qz5rcxmss-python3.14-unsloth-2026.11.2/lib/python3.14/site-packages/unsloth/__init__.py&quot;, line 2157, in &lt;module&gt;
    from ._gpu_init import *
  File &quot;/nix/store/mwvrcwlwnhgnnhncwqsjkj3qz5rcxmss-python3.14-unsloth-2026.11.2/lib/python3.14/site-packages/unsloth/_gpu_init.py&quot;, line 112, in &lt;module&gt;
    torchvision_compatibility_check()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mwvrcwlwnhgnnhncwqsjkj3qz5rcxmss-python3.14-unsloth-2026.11.2/lib/python3.14/site-packages/unsloth/import_fixes.py&quot;, line 6070, in torchvision_compatibility_check
    raise ImportError(message)
ImportError: Unsloth: torch==2.15.0 requires torchvision&gt;=0.30.0, but found torchvision==0.29.2. Try updating torchvision via `pip install --upgrade &quot;torchvision&gt;=0.30.0&quot;`. Please refer to https://pytorch.org/get-started/previous-versions/ for more information.</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[OpenSpielEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PermuteTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PettingZooEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PrioritizedSamplerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PrioritizedSliceSamplerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[QValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[R3MTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RandomCropTensorDictConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RemoveEmptySpecsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RenameTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[Reward2GoTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RewardSumConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SMACv2EnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/rb/test_rb_core.py::TestReplayBufferExport::test_shared_buffer_blocks_producer_process - assert False
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[True] - AssertionError: Leaked python processes detected after collector.shutdown().
= 6 failed, 25566 passed, 3511 skipped, 69 xfailed, 44404 warnings, 23 rerun in 2646.60s (0:44:06) =</pre>
