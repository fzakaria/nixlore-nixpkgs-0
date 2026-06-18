From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cp2k: 2025.2 -> 2026.1, update tblite, multicharge, dftd4, jonquil
Date: Thu, 18 Jun 2026 11:39:05 +0000
Message-ID: <532430.c4741561464@nixpkgs.nixlore.dev>
In-Reply-To: <532430@nixpkgs.nixlore.dev>
References: <532430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430#issuecomment-4741561464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532430`
Commit: `d0aaafe5cf9086506e20eaa7b064767efd22e1dd`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- dftd4
- python313Packages.dftd4
- python313Packages.sirius
- python313Packages.tblite
- python314Packages.dftd4
- python314Packages.sirius
- python314Packages.tblite
- sirius
- tblite

  :white_check_mark: 8 packages built:

- cp2k
- jonquil
- mctc-lib
- mstore
- multicharge
- python313Packages.simple-dftd3
- python314Packages.simple-dftd3
- simple-dftd3

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- dftd4
- python313Packages.dftd4
- python313Packages.sirius
- python313Packages.tblite
- python314Packages.dftd4
- python314Packages.sirius
- python314Packages.tblite
- sirius
- tblite

  :white_check_mark: 5 packages built:

- jonquil
- mctc-lib
- mstore
- multicharge
- simple-dftd3

---

dftd4
<pre>Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for mctc-lib failed: 1
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  config/cmake/dftd4-utils.cmake:94 (FetchContent_MakeAvailable)
  config/cmake/Findmctc-lib.cmake:33 (dftd4_find_package)
  CMakeLists.txt:48 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---

dftd4
<pre>Call Stack (most recent call first):
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for mctc-lib failed: 1
Call Stack (most recent call first):
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  config/cmake/dftd4-utils.cmake:94 (FetchContent_MakeAvailable)
  config/cmake/Findmctc-lib.cmake:33 (dftd4_find_package)
  CMakeLists.txt:48 (find_package)

-- Configuring incomplete, errors occurred!</pre>
