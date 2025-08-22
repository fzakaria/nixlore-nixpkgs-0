From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 06:11:27 +0000
Message-ID: <434827.c3213160575@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3213160575
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got the chance to run `nixpkgs-review`. Not sure what failures are expected, haven't been keeping track.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434827 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}'`
Commit: `e5026ccd9d8ed53fd3d5f6574294c743fd84331d`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 63 packages failed to build:

- cudaPackages.cudatoolkit-legacy-runfile
- cudaPackages.cudatoolkit-legacy-runfile.doc
- cudaPackages.cudatoolkit-legacy-runfile.lib
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- cudaPackages.cutensor.lib
- cudaPackages.cutensor.static
- cudaPackages.cutensor_1_3
- cudaPackages.cutensor_1_3.dev
- cudaPackages.cutensor_1_3.lib
- cudaPackages.cutensor_1_3.static
- cudaPackages.cutensor_1_4
- cudaPackages.cutensor_1_4.dev
- cudaPackages.cutensor_1_4.lib
- cudaPackages.cutensor_1_4.static
- cudaPackages.cutensor_1_5
- cudaPackages.cutensor_1_5.dev
- cudaPackages.cutensor_1_5.lib
- cudaPackages.cutensor_1_5.static
- cudaPackages.cutensor_1_6
- cudaPackages.cutensor_1_6.dev
- cudaPackages.cutensor_1_6.lib
- cudaPackages.cutensor_1_6.static
- cudaPackages.cutensor_1_7
- cudaPackages.cutensor_1_7.dev
- cudaPackages.cutensor_1_7.lib
- cudaPackages.cutensor_1_7.static
- cudaPackages.cutensor_2_0
- cudaPackages.cutensor_2_0.dev
- cudaPackages.cutensor_2_0.lib
- cudaPackages.cutensor_2_0.static
- monado
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymatting
- python312Packages.pymatting.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.tensorrt
- python313Packages.tensorrt.dist
- visp

  :white_check_mark: 82 packages built:

- alpaca
- ctranslate2
- dcgm
- envision
- hashcat
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- librealsense (librealsenseWithCuda)
- librealsense-gui
- librealsense-gui.dev
- librealsense.dev (librealsenseWithCuda.dev)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- newelle
- nixpkgs-manual
- open-webui
- open-webui.dist
- prometheus-dcgm-exporter
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.paddle2onnx
- python312Packages.paddle2onnx.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.paddlepaddle
- python312Packages.paddlepaddle.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pyrealsense2 (python312Packages.pyrealsense2WithCuda)
- python312Packages.pyrealsense2.dev (python312Packages.pyrealsense2WithCuda.dev)
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrealsense2 (python313Packages.pyrealsense2WithCuda)
- python313Packages.pyrealsense2.dev (python313Packages.pyrealsense2WithCuda.dev)
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rtabmap
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wifite2
- wifite2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

cudaPackages.cudatoolkit-legacy-runfile
<pre>autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.fatbinary-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/nvlink
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.cuda-gdbserver-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/nvcc
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.nvcc-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/fatbinary
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/__nvcc_device_query
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.nvdisasm-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.nvvp-wrapped_
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.cuda-gdb-python3.11-tui-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.bin2c-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/.ptxas-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/cuda-uninstaller
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/cuda-gdb-python3.12-tui
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/cuda-gdbserver
autoFixElfFiles: using addDriverRunpath to fix /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/bin/nvprof
autoFixElfFiles: using addDriverRunpath to fix /nix/store/4h1i0h72rvd47nks0ldnh50ps52icn5g-cudatoolkit-12.8.1-lib/lib/libcudart.so.12.8.90
ERROR: noBrokenSymlinks: the symlink /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/lib/lib64 points to a missing target: /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/lib/targets/x86_64-linux/lib
ERROR: noBrokenSymlinks: the symlink /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/include/include points to a missing target: /nix/store/blqaknyldk8hi5cqbbzrjv1w2kpbclhx-cudatoolkit-12.8.1/include/targets/x86_64-linux/include
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

cudaPackages.cutensor
<pre>Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pnxszm8gn3fh7d84xa6gvmvq6dw829vl-libcutensor-linux-x86_64-2.1.0.9-archive.tar.xz
source root is libcutensor-linux-x86_64-2.1.0.9-archive
setting SOURCE_DATE_EPOCH to timestamp 1737023194 of file "libcutensor-linux-x86_64-2.1.0.9-archive/lib/12/libcutensorMg.so.2.1.0"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/11.0
lib/12
lib/11
This release might not support your CUDA version</pre>

cudaPackages.cutensor_1_3
<pre>Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hqihs0z31dmd76ld4j7rlw3d77wmyd9m-libcutensor-linux-x86_64-1.3.3.2-archive.tar.xz
source root is libcutensor-linux-x86_64-1.3.3.2-archive
setting SOURCE_DATE_EPOCH to timestamp 1632280381 of file "libcutensor-linux-x86_64-1.3.3.2-archive/lib/11/libcutensor.so.1.3.3"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/11
lib/10.2
lib/11.0
This release might not support your CUDA version</pre>

cudaPackages.cutensor_1_4
<pre>Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q7jcksly352yawl1l7yzzf7l376ziwa3-libcutensor-linux-x86_64-1.4.0.6-archive.tar.xz
source root is libcutensor-linux-x86_64-1.4.0.6-archive
setting SOURCE_DATE_EPOCH to timestamp 1637293497 of file "libcutensor-linux-x86_64-1.4.0.6-archive/lib/11/libcutensorMg.so.1.4.0"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/10.2
lib/11
lib/11.0
This release might not support your CUDA version</pre>

cudaPackages.cutensor_1_5
<pre>Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k5xq37i1j3w710ppy8v0qqg91pkdxflc-libcutensor-linux-x86_64-1.5.0.3-archive.tar.xz
source root is libcutensor-linux-x86_64-1.5.0.3-archive
setting SOURCE_DATE_EPOCH to timestamp 1646732662 of file "libcutensor-linux-x86_64-1.5.0.3-archive/lib/11/libcutensorMg.so.1.5.0"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/11.0
lib/11
lib/10.2
This release might not support your CUDA version</pre>

cudaPackages.cutensor_1_6
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yxam1ah0h3lp7y15kjmj7mghnik2s799-libcutensor-linux-x86_64-1.6.2.3-archive.tar.xz
source root is libcutensor-linux-x86_64-1.6.2.3-archive
setting SOURCE_DATE_EPOCH to timestamp 1669925445 of file "libcutensor-linux-x86_64-1.6.2.3-archive/lib/12/libcutensorMg.so.1.6.2"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/10.2
lib/11
lib/12
lib/11.0
This release might not support your CUDA version</pre>

cudaPackages.cutensor_1_7
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wzffa3ih9157qvp25i1awmw9x7zwqgfg-libcutensor-linux-x86_64-1.7.0.1-archive.tar.xz
source root is libcutensor-linux-x86_64-1.7.0.1-archive
setting SOURCE_DATE_EPOCH to timestamp 1677551313 of file "libcutensor-linux-x86_64-1.7.0.1-archive/lib/12/libcutensorMg.so.1.7.0"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/12
lib/10.2
lib/11
lib/11.0
This release might not support your CUDA version</pre>

cudaPackages.cutensor_2_0
<pre>Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/20pn6l5w16rj87iy0sb33bq7z9c9gp42-libcutensor-linux-x86_64-2.0.2.4-archive.tar.xz
source root is libcutensor-linux-x86_64-2.0.2.4-archive
setting SOURCE_DATE_EPOCH to timestamp 1718133167 of file "libcutensor-linux-x86_64-2.0.2.4-archive/lib/12/libcutensorMg.so.2.0.2"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
libcutensor: 'lib/12.8' does not exist, only found:
lib/12
lib/11
lib/11.0
This release might not support your CUDA version</pre>

monado
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Python3: /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter
-- Found Eigen3: /nix/store/gbskkg1v3y2x5zz6f0kwhcgaxlnpb5wf-eigen-3.4.0-unstable-2022-05-19/include/eigen3 (Required is at least version "3")
-- Found Vulkan: /nix/store/mcc5zsprwwrkxbvi2j1s2kvhfx9pk23a-vulkan-loader-1.4.313.0/lib/libvulkan.so (found version "1.4.313") found components: glslc glslangValidator
-- Found HIDAPI: /nix/store/9mbxvvfn48yh3s69kdci2zlvvfqy3l79-hidapi-0.15.0/include/hidapi  found components: any
-- Found PkgConfig: /nix/store/7vrzhnby95407cbbahn3fj3y98qifgby-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found bluetooth: /nix/store/9s8r7f3ijyhmc5v379iv8qcjjqwhxsgx-bluez-5.83/lib/libbluetooth.so
-- Found OpenHMD: /nix/store/khm7gs615fgakcj732fy4yb8zavn420b-openhmd-0.3.0/include
CMake Error at /nix/store/a3w3ka2d796ghlhf31il839c0658m5ih-cmake-3.31.7/share/cmake-3.31/Modules/FindCUDAToolkit.cmake:896 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
Call Stack (most recent call first):
  /nix/store/2rds81gnibkka87lxm3d15x4ppcasf4n-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/2rds81gnibkka87lxm3d15x4ppcasf4n-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  CMakeLists.txt:93 (find_package)

-- Configuring incomplete, errors occurred!</pre>

visp
<pre>-- Found OpenMP: TRUE (found version "4.5")
-- openmp found
-- eigen3 found
-- Found Coin3D: /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so
-- coin3d found
-- realsense2 found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- threads found
CMake Error at /nix/store/a3w3ka2d796ghlhf31il839c0658m5ih-cmake-3.31.7/share/cmake-3.31/Modules/FindCUDAToolkit.cmake:896 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
Call Stack (most recent call first):
  cmake/VISPUtils.cmake:49 (find_package)
  /nix/store/2rds81gnibkka87lxm3d15x4ppcasf4n-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  cmake/VISPUtils.cmake:530 (find_package)
  CMakeLists.txt:566 (VP_OPTION)

-- Configuring incomplete, errors occurred!</pre>
