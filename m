From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydevd: cleanup
Date: Thu, 08 Jan 2026 12:07:41 +0000
Message-ID: <477697.c3723578129@nixpkgs.nixlore.dev>
In-Reply-To: <477697@nixpkgs.nixlore.dev>
References: <477697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477697#issuecomment-3723578129
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477697`
Commit: `b954f20bf9acf33c6bb2d770b57700711c34715a`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.detectron2
- python314Packages.detectron2.dist
- python314Packages.hydra-core
- python314Packages.hydra-core.dist
- python314Packages.hydra-joblib-launcher
- python314Packages.hydra-joblib-launcher.dist
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.sagemaker
- python314Packages.sagemaker.dist
- python314Packages.sam2
- python314Packages.sam2.dist

  :white_check_mark: 111 packages built:

- bbot
- bbot.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- immich-machine-learning
- immich-machine-learning.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- owocr
- owocr.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.detectron2
- python313Packages.detectron2.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.hydra-core
- python313Packages.hydra-core.dist
- python313Packages.hydra-joblib-launcher
- python313Packages.hydra-joblib-launcher.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nocturne
- python313Packages.nocturne.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.omegaconf
- python313Packages.omegaconf.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pydevd
- python313Packages.pydevd.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.rapidocr
- python313Packages.rapidocr.dist
- python313Packages.sagemaker
- python313Packages.sagemaker.dist
- python313Packages.sam2
- python313Packages.sam2.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.omegaconf
- python314Packages.omegaconf.dist
- python314Packages.pydevd
- python314Packages.pydevd.dist
- python314Packages.rapidocr
- python314Packages.rapidocr.dist
- python314Packages.treescope
- python314Packages.treescope.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>[ 67%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-fill/xx-fill-sse2-u64.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p16-sse2-u16.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 68%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 68%] Linking C static library libxnnpack-microkernels-prod.a
[ 68%] Built target xnnpack-microkernels-prod
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.hydra-core
<pre>FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_simple_cli_app[args1-output_conf1] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_working_directory - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_working_directory_original_cwd - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_logging[args0-expected0] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_logging[args1-expected1] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_config_file[args0-output_conf0] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_config_file_bad_key[args0-expected0] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_config_groups[args0-output_conf0] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_config_groups[args1-output_conf1] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_defaults[args0-expected0] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_defaults[args1-expected1] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_tutorial_defaults[args2-expected2] - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_examples/test_tutorials_basic.py::test_examples_using_the_config_object - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/pmb8clh66mryha2ijzz3dg...
FAILED tests/test_hydra_cli_errors.py::test_cli_error[parse_error_in_function] - AssertionError: Result:
FAILED tests/test_hydra_cli_errors.py::test_cli_error[empty_sort] - AssertionError: Result:
FAILED tests/test_hydra_cli_errors.py::test_cli_error[sort_interval] - AssertionError: Result:
FAILED tests/test_hydra_cli_errors.py::test_cli_error[empty choice0] - AssertionError: Result:
FAILED tests/test_hydra_cli_errors.py::test_cli_error[empty choice1] - AssertionError: Result:
FAILED tests/test_hydra_cli_errors.py::test_cli_error[config_dir_not_found] - AssertionError: Result:
= 208 failed, 1988 passed, 216 skipped, 44 deselected, 1 xfailed in 122.97s (0:02:02) =</pre>
