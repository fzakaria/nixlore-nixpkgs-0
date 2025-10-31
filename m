From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubazip: init at 0.3.5; tic-80: use system kubazip
Date: Fri, 31 Oct 2025 22:18:15 +0000
Message-ID: <455282.c3475058687@nixpkgs.nixlore.dev>
In-Reply-To: <455282@nixpkgs.nixlore.dev>
References: <455282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455282#issuecomment-3475058687
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455282`
Commit: `e688d84301470b1366c448dbc585afe33335687f`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- kubazip
- kubazip.dev
- tic-80

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- kubazip
- kubazip.dev
- tic-80

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tic-80

  :white_check_mark: 2 packages built:

- kubazip
- kubazip.dev

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tic-80

  :white_check_mark: 2 packages built:

- kubazip
- kubazip.dev

---

Error logs: `x86_64-darwin`

tic-80
<pre>[ 10%] Linking C static library lib/libfennel.a
[ 10%] Built target lpeg
[ 10%] Built target fennel
CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:466: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 10%] Building C object CMakeFiles/wren.dir/vendor/wren/src/optional/wren_opt_random.c.o
[ 11%] Building C object CMakeFiles/wren.dir/vendor/wren/src/optional/wren_opt_meta.c.o
[ 11%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_core.c.o
[ 12%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_compiler.c.o
[ 12%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_debug.c.o
[ 13%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 13%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 14%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 14%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 15%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 15%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
[ 16%] Linking C static library lib/libwren.a
[ 16%] Built target wren
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

tic-80
<pre>1 warning generated.
[ 10%] Building C object CMakeFiles/wren.dir/vendor/wren/src/optional/wren_opt_meta.c.o
[ 11%] Linking C static library lib/liblpeg.a
[ 11%] Built target lpeg
[ 11%] Building C object CMakeFiles/wren.dir/vendor/wren/src/optional/wren_opt_random.c.o
[ 12%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_compiler.c.o
[ 12%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_core.c.o
CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:466: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 12%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_debug.c.o
[ 13%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 13%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 14%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 14%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 15%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 15%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
[ 16%] Linking C static library lib/libwren.a
[ 16%] Built target wren
make: *** [Makefile:156: all] Error 2</pre>
