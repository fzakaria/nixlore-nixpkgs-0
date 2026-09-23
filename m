From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: modernize, remove `cudatoolkit`
Date: Wed, 23 Sep 2026 05:43:45 +0000
Message-ID: <566082.c5789726054@nixpkgs.nixlore.dev>
In-Reply-To: <566082@nixpkgs.nixlore.dev>
References: <566082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566082#issuecomment-5789726054
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566082 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `3038d7e8d4074939a15d16026c5c70ca784518b4`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- envision

  ❌ 2 packages failed to build:

- visp
- rtabmap

  ✅ 8 packages built:

- librealsense (librealsenseWithCuda)
- librealsenseWithoutCuda
- python314Packages.pyrealsense2WithoutCuda
- python314Packages.pyrealsense2 (python314Packages.pyrealsense2WithCuda)
- python313Packages.pyrealsense2WithoutCuda
- librealsense-gui
- python313Packages.pyrealsense2 (python313Packages.pyrealsense2WithCuda)
- monado

---

visp
<pre>-- eigen3 found
-- Found Coin3D: /nix/store/2vg7hdk3wy899b6zm3pq4amc4wigg8nj-coin-4.0.10/lib/libCoin.so
-- coin3d found
-- realsense2 found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- threads found
CMake Error at /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindCUDAToolkit.cmake:942 (message):
  Could not find `nvcc` executable in any searched paths, please set
  CUDAToolkit_ROOT
Call Stack (most recent call first):
  /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindCUDAToolkit.cmake:993 (_CUDAToolkit_find_failure_message)
  cmake/VISPUtils.cmake:49 (find_package)
  /nix/store/iravz5sf2dr7djzby0z3lxpzkpcikfvh-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  cmake/VISPUtils.cmake:530 (find_package)
  CMakeLists.txt:566 (VP_OPTION)

-- Configuring incomplete, errors occurred!</pre>
