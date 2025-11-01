From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: 1.1-unstable-2025-05-26 -> 1.1-2025-10-21
Date: Sat, 01 Nov 2025 10:10:51 +0000
Message-ID: <457348.c3476125793@nixpkgs.nixlore.dev>
In-Reply-To: <457348@nixpkgs.nixlore.dev>
References: <457348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457348#issuecomment-3476125793
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457348`
Commit: `7fa488570012870ecba2a6b0467c631081bf658f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tic-80

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tic-80

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tic-80

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tic-80

---

Error logs: `x86_64-darwin`

tic-80
<pre>[ 25%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_parser.cpp.o
[ 26%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_debug.c.o
[ 26%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 27%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
[ 30%] Linking C static library lib/libwren.a
[ 30%] Built target wren
[ 30%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_compiler.cpp.o
CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:533: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 31%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yuescript.cpp.o
[ 31%] Building CXX object CMakeFiles/yuescript.dir/src/api/yue.cpp.o
[ 32%] Building C object CMakeFiles/yuescript.dir/src/api/parse_note.c.o
[ 33%] Linking CXX static library lib/libyuescript.a
[ 33%] Built target yuescript
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

tic-80
<pre>[ 25%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_debug.c.o
[ 25%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 26%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 27%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 28%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_parser.cpp.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
[ 30%] Linking C static library lib/libwren.a
[ 30%] Built target wren
CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:533: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 30%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_compiler.cpp.o
[ 31%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yuescript.cpp.o
[ 31%] Building CXX object CMakeFiles/yuescript.dir/src/api/yue.cpp.o
[ 32%] Building C object CMakeFiles/yuescript.dir/src/api/parse_note.c.o
[ 33%] Linking CXX static library lib/libyuescript.a
[ 33%] Built target yuescript
make: *** [Makefile:156: all] Error 2</pre>
