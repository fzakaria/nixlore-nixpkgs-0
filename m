From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.5.2 -> 2026.11
Date: Thu, 18 Jun 2026 12:05:54 +0000
Message-ID: <532953.c4741758122@nixpkgs.nixlore.dev>
In-Reply-To: <532953@nixpkgs.nixlore.dev>
References: <532953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532953#issuecomment-4741758122
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532953`
Commit: [`9d0323fb9dae87a628017a7e98d5e6918318f9d2`](https://github.com/NixOS/nixpkgs/commit/9d0323fb9dae87a628017a7e98d5e6918318f9d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d0323fb9dae87a628017a7e98d5e6918318f9d2..pull/532953/head))
Merge: [`6b5c655ab5523115f55c8168f71adc1ecdeef736`](https://github.com/NixOS/nixpkgs/commit/6b5c655ab5523115f55c8168f71adc1ecdeef736)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/27757466163

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shader-slang

---

shader-slang
<pre>  error: could not find git for clone of dxc_source-populate
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for dxc_source failed: 1
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  cmake/FetchDXC.cmake:565 (FetchContent_MakeAvailable)
  CMakeLists.txt:559 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shader-slang

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- shader-slang

---

shader-slang
<pre>  error: could not find git for clone of dxc_source-populate
Call Stack (most recent call first):
  /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for dxc_source failed: 1
Call Stack (most recent call first):
  /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  cmake/FetchDXC.cmake:565 (FetchContent_MakeAvailable)
  CMakeLists.txt:559 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- shader-slang

---

shader-slang
<pre>  error: could not find git for clone of dxc_source-populate
Call Stack (most recent call first):
  /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for dxc_source failed: 1
Call Stack (most recent call first):
  /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  cmake/FetchDXC.cmake:565 (FetchContent_MakeAvailable)
  CMakeLists.txt:559 (include)

-- Configuring incomplete, errors occurred!</pre>
