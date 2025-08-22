From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Fri, 22 Aug 2025 23:26:08 +0000
Message-ID: <435899.c3215937749@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#issuecomment-3215937749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435899`
Commit: `9b9bc57f7dc36387c662833d400fa0b454de86a8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 3 packages built:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

---

Error logs: `x86_64-linux`

openroad
<pre>-- TCL readline library: /nix/store/4caxmwz4yph7b55i6x83dd3an99wf2xz-tclreadline-2.4.1/lib/libtclreadline.so
-- TCL readline header: /nix/store/4caxmwz4yph7b55i6x83dd3an99wf2xz-tclreadline-2.4.1/include/tclreadline.h
-- CUDD library: /nix/store/pxnva0qn5dwhn714wlvgjc3ilpn76bnz-cudd-3.0.0/lib/libcudd.a
-- CUDD header: /nix/store/pxnva0qn5dwhn714wlvgjc3ilpn76bnz-cudd-3.0.0/include/cudd.h
-- SSTA: 0
-- Found SWIG: /nix/store/l365s6fwm2i0hq1bvm0crf149z6lskjd-swig-4.3.1/bin/swig (found suitable version "4.3.1", minimum required is "3.0")
-- STA executable: /build/source/src/sta/app/sta
-- Found Protobuf: /nix/store/b882rkpp80z0yqkwriayml6ggc7zbych-protobuf-29.5/lib/libprotobuf.so (found version "5.29.5")
-- Found re2: /nix/store/03rs4nbqnh9pk9ys4a0v8fdld5prxy8l-re2-2024-07-02-dev/lib/cmake/re2/re2Config.cmake (found version "11.0.0")
-- Found GLPK: /nix/store/xhlj1ndvz6bxpipzwld6kzcvdjaavmcc-glpk-5.0/lib/libglpk.so
-- SCIP_ROOT:
CMake Error at /nix/store/ff3wm1ixdr1d6n0krcdaplpaxw3k36xl-or-tools-9.12/lib/cmake/ortools/modules/FindSCIP.cmake:67 (message):
  SCIP_ROOT: not found
Call Stack (most recent call first):
  /nix/store/a3w3ka2d796ghlhf31il839c0658m5ih-cmake-3.31.7/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/ff3wm1ixdr1d6n0krcdaplpaxw3k36xl-or-tools-9.12/lib/cmake/ortools/ortoolsConfig.cmake:84 (find_dependency)
  src/gpl/CMakeLists.txt:44 (find_package)

-- Configuring incomplete, errors occurred!</pre>
