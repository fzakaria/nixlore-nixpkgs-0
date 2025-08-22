From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Fri, 22 Aug 2025 23:43:40 +0000
Message-ID: <435899.c3215955345@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#issuecomment-3215955345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435899`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17166832138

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

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 3 packages built:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

---

Error logs: `aarch64-linux`

openroad
<pre>-- TCL readline library: /nix/store/5xx71819pssbyvm10gkcrmj9rld5kmkw-tclreadline-2.4.1/lib/libtclreadline.so
-- TCL readline header: /nix/store/5xx71819pssbyvm10gkcrmj9rld5kmkw-tclreadline-2.4.1/include/tclreadline.h
-- CUDD library: /nix/store/d9lp152qicqnk15c1zx21p8zbq3d4w5p-cudd-3.0.0/lib/libcudd.a
-- CUDD header: /nix/store/d9lp152qicqnk15c1zx21p8zbq3d4w5p-cudd-3.0.0/include/cudd.h
-- SSTA: 0
-- Found SWIG: /nix/store/xqf8v3kxjq8p798lp01ddrwrvxhxmb88-swig-4.3.1/bin/swig (found suitable version "4.3.1", minimum required is "3.0")
-- STA executable: /build/source/src/sta/app/sta
-- Found Protobuf: /nix/store/85jnqlw2gq66wdlz4mypnlj2yrxnxkyn-protobuf-29.5/lib/libprotobuf.so (found version "5.29.5")
-- Found re2: /nix/store/i63vakgidmfk5d2vhzs2akpgsm27p7hs-re2-2024-07-02-dev/lib/cmake/re2/re2Config.cmake (found version "11.0.0")
-- Found GLPK: /nix/store/ppccsy9rlk3f2l4b451d3lnsbmlicrcz-glpk-5.0/lib/libglpk.so
-- SCIP_ROOT:
CMake Error at /nix/store/x6g229g5x7jv97jhdbr3yv67ncvkb6xm-or-tools-9.12/lib/cmake/ortools/modules/FindSCIP.cmake:67 (message):
  SCIP_ROOT: not found
Call Stack (most recent call first):
  /nix/store/2pbjx4gij8dvgs4cmh01dny1727jy5mi-cmake-3.31.7/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/x6g229g5x7jv97jhdbr3yv67ncvkb6xm-or-tools-9.12/lib/cmake/ortools/ortoolsConfig.cmake:84 (find_dependency)
  src/gpl/CMakeLists.txt:44 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
