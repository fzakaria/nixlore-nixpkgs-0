From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sat, 18 Oct 2025 03:09:49 +0000
Message-ID: <452792.c3417748294@nixpkgs.nixlore.dev>
In-Reply-To: <452792@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#issuecomment-3417748294
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on Darwin: lua seems to want GCC?

## `nixpkgs-review` result for [#452792](https://github.com/NixOS/nixpkgs/pull/452792)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452792  --build-args='-L'`
Commit: [`35e95bdb892c04366d397e59806dee76217a5ce2`](https://github.com/NixOS/nixpkgs/commit/35e95bdb892c04366d397e59806dee76217a5ce2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35e95bdb892c04366d397e59806dee76217a5ce2..pull/452792/head))
Merge: [`ca46fac5dd3937160556da6cc53d652a661ed406`](https://github.com/NixOS/nixpkgs/commit/ca46fac5dd3937160556da6cc53d652a661ed406)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18609415862

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- croncpp
- dragonflydb
- uni-algo

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- croncpp
- dragonflydb
- uni-algo

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dragonflydb

  :white_check_mark: 2 packages built:

- croncpp
- uni-algo

---

Error logs: `x86_64-darwin`

dragonflydb
<pre>[297/610] Building CXX object helio/io/CMakeFiles/io.dir/io.cc.o
[298/610] Building CXX object helio/io/CMakeFiles/io.dir/line_reader.cc.o
[299/610] Building CXX object helio/io/CMakeFiles/io.dir/proc_reader.cc.o
[300/610] Building CXX object helio/io/CMakeFiles/io.dir/zstd_sinksource.cc.o
[301/610] Performing build step for &#x27;lua_project&#x27;
FAILED: [code=1] third_party/src/lua_project-stamp/lua_project-build third_party/libs/lua/lib/liblua.a /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/src/lua_project-stamp/lua_project-build /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/libs/lua/lib/liblua.a
cd /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/lua &amp;&amp; /nix/store/6cjky7lsm3n9fd1l1yfs084vawf8qs2c-cmake-4.1.1/bin/cmake -P /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/src/lua_project-stamp/lua_project-build-Release.cmake &amp;&amp; /nix/store/6cjky7lsm3n9fd1l1yfs084vawf8qs2c-cmake-4.1.1/bin/cmake -E touch /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/src/lua_project-stamp/lua_project-build
CMake Error at /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/src/lua_project-stamp/lua_project-build-Release.cmake:49 (message):
  Command failed: 2

   &#x27;make&#x27; &#x27;all&#x27;

  See also

    /nix/build/nix-build-dragonflydb-1.34.2.drv-41207-4215298744/source/build/third_party/src/lua_project-stamp/lua_project-build-*.log

[302/610] Performing configure step for &#x27;gperf_project&#x27;
[303/610] Performing configure step for &#x27;cares_project&#x27;
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dragonflydb

  :white_check_mark: 2 packages built:

- croncpp
- uni-algo

---

Error logs: `aarch64-darwin`

dragonflydb
<pre>[300/610] Building CXX object helio/io/CMakeFiles/io.dir/file_util.cc.o
[301/610] Building CXX object helio/io/CMakeFiles/io.dir/io.cc.o
[302/610] Building CXX object helio/io/CMakeFiles/io.dir/line_reader.cc.o
[303/610] Building CXX object helio/io/CMakeFiles/io.dir/zstd_sinksource.cc.o
[304/610] Performing build step for &#x27;lua_project&#x27;
FAILED: [code=1] third_party/src/lua_project-stamp/lua_project-build third_party/libs/lua/lib/liblua.a /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/src/lua_project-stamp/lua_project-build /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/libs/lua/lib/liblua.a
cd /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/lua &amp;&amp; /nix/store/7f42ksnx9chv8clzni5k3ym0dp5sk3xq-cmake-4.1.1/bin/cmake -P /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/src/lua_project-stamp/lua_project-build-Release.cmake &amp;&amp; /nix/store/7f42ksnx9chv8clzni5k3ym0dp5sk3xq-cmake-4.1.1/bin/cmake -E touch /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/src/lua_project-stamp/lua_project-build
CMake Error at /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/src/lua_project-stamp/lua_project-build-Release.cmake:49 (message):
  Command failed: 2

   &#x27;make&#x27; &#x27;all&#x27;

  See also

    /nix/build/nix-build-dragonflydb-1.34.2.drv-12037-2189054501/source/build/third_party/src/lua_project-stamp/lua_project-build-*.log

[305/610] Building CXX object helio/io/CMakeFiles/io.dir/proc_reader.cc.o
[306/610] Performing build step for &#x27;reflex_project&#x27;
ninja: build stopped: subcommand failed.</pre>
```
 bat /nix/var/nix/builds/nix-53277-1750031114/source/build/third_party/src/lua_project-stamp/lua_project-build-*.log
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /nix/var/nix/builds/nix-53277-1750031114/source/build/third_party/src/lua_project-stamp/lua_project-build-err.log
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ make: gcc: No such file or directory
   2   │ make: *** [<builtin>: lapi.o] Error 127
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /nix/var/nix/builds/nix-53277-1750031114/source/build/third_party/src/lua_project-stamp/lua_project-build-out.log
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ gcc -Wall -O2  -Wfatal-errors -Wextra -Wshadow -Wundef -Wwrite-strings -Wredundant-decls -Wdisabled-optimization -Wdouble-promotion -Wmiss
       │ ing-declarations  -Wdeclaration-after-statement -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wc++-compat -Wold-style-definit
       │ ion  -Wlogical-op -Wno-aggressive-loop-optimizations  -std=c99 -g -DLUA_USE_LINUX -fno-stack-protector -fno-common -march=armv8.2-a+fp16+r
       │ cpc+dotprod+crypto   -c -o lapi.o lapi.c
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```
