From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:04:30 +0000
Message-ID: <445014.c3316261769@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316261769
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445014`
Commit: `63fc6ed1b61f7a85e9c58a57e76bf03a9a9ef4ce`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- llama-cpp-rocm

  :white_check_mark: 5 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---

Error logs: `x86_64-linux`

llama-cpp-rocm
<pre>-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- GGML_SYSTEM_ARCH: x86
-- Including CPU backend
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP: TRUE (found version &quot;4.5&quot;)
-- x86 detected
-- Adding CPU backend variant ggml-cpu:
-- The HIP compiler identification is unknown
CMake Error at /nix/store/62i53n6ggr9a5m3i3m2m3i83rz39qlwf-clr-6.3.3/lib/cmake/hip-lang/hip-lang-config.cmake:139 (message):
  hip-lang Error:Illegal instruction - clangrt builtins lib could not be
  found.
Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/CMakeHIPInformation.cmake:108 (find_package)
  ggml/src/ggml-hip/CMakeLists.txt:36 (enable_language)

-- Configuring incomplete, errors occurred!</pre>
