From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 13:57:18 +0000
Message-ID: <458755.c3502713074@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#issuecomment-3502713074
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458755`
Commit: [`b4586035ee9c2f3ee6fe4b61d8dc45711672a4ce`](https://github.com/NixOS/nixpkgs/commit/b4586035ee9c2f3ee6fe4b61d8dc45711672a4ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4586035ee9c2f3ee6fe4b61d8dc45711672a4ce..pull/458755/head))
Merge: [`4b508ba915897b95760b92a6eb0f6b7625822eee`](https://github.com/NixOS/nixpkgs/commit/4b508ba915897b95760b92a6eb0f6b7625822eee)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19166029638

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- digikam
- hugin

  :white_check_mark: 9 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---

Error logs: `x86_64-linux`

hugin
<pre>[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/LensTools.cpp.o
[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxLensDB.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/HFOVDialog.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Command.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/PanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/CommandHistory.cpp.o
[ 61%] Linking CXX executable hugin_stacker
[ 61%] Built target hugin_stacker
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Executor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/AssistantExecutor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/StitchingExecutor.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxcms.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPlatform.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/GraphTools.cpp.o
[ 64%] Linking CXX shared library libhuginbasewx.so
[ 64%] Built target huginbasewx
[ 65%] Linking CXX executable verdandi
[ 65%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- digikam
- hugin

  :white_check_mark: 9 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---

Error logs: `aarch64-linux`

hugin
<pre>[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/LensTools.cpp.o
[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxLensDB.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/HFOVDialog.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Command.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/PanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/CommandHistory.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Executor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/AssistantExecutor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/StitchingExecutor.cpp.o
[ 62%] Linking CXX executable hugin_stacker
[ 62%] Built target hugin_stacker
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxcms.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPlatform.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/GraphTools.cpp.o
[ 64%] Linking CXX shared library libhuginbasewx.so
[ 64%] Built target huginbasewx
[ 65%] Linking CXX executable verdandi
[ 65%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pcl

  :white_check_mark: 5 packages built:

- colmap
- dartsim
- flann
- python312Packages.dartsim
- python313Packages.dartsim

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- colmap
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
