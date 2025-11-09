From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Sun, 09 Nov 2025 11:39:18 +0000
Message-ID: <458755.c3508047410@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#issuecomment-3508047410
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458755`
Commit: [`f3a46097839af662d88be974868d4937950ce211`](https://github.com/NixOS/nixpkgs/commit/f3a46097839af662d88be974868d4937950ce211) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3a46097839af662d88be974868d4937950ce211..pull/458755/head))
Merge: [`91eb7525bd7dc382bac17e6c134fed33fadb7e43`](https://github.com/NixOS/nixpkgs/commit/91eb7525bd7dc382bac17e6c134fed33fadb7e43)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19205382895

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
[ 61%] Linking CXX executable hugin_stacker
[ 61%] Built target hugin_stacker
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/CommandHistory.cpp.o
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
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxcms.cpp.o
[ 63%] Linking CXX executable hugin_stacker
[ 63%] Built target hugin_stacker
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPlatform.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/GraphTools.cpp.o
[ 64%] Linking CXX shared library libhuginbasewx.so
[ 64%] Built target huginbasewx
[ 65%] Linking CXX executable verdandi
[ 65%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- colmap
- dartsim
- flann
- pcl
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
