From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinocchio: 3.8.0 -> 3.9.0
Date: Sun, 08 Feb 2026 13:39:24 +0000
Message-ID: <478718.c3867189747@nixpkgs.nixlore.dev>
In-Reply-To: <478718@nixpkgs.nixlore.dev>
References: <478718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478718#issuecomment-3867189747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478718`
Commit: `8dc4414791db7330c7897683760e1fa04a929131`

---
### `x86_64-linux`

  :x: 26 packages failed to build:

- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.tsid
- python313Packages.tsid.doc
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.tsid
- python314Packages.tsid.doc

  :white_check_mark: 12 packages built:

- aligator
- aligator.doc
- crocoddyl
- crocoddyl.doc
- mim-solvers
- ndcurves
- ndcurves.doc
- nixpkgs-manual
- pinocchio
- pinocchio.doc
- tsid
- tsid.doc

---

Error logs: `x86_64-linux`

python313Packages.pinocchio
<pre>  error: could not find git for clone of pybind11-populate
Call Stack (most recent call first):
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for pybind11 failed: 1
Call Stack (most recent call first):
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978:EVAL:1 (__FetchContent_Populate)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978 (cmake_language)
  unittest/python/pybind11/CMakeLists.txt:10 (FetchContent_Populate)

-- Configuring incomplete, errors occurred!</pre>
