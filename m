From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet: 1.39.1 -> 1.40.1
Date: Sat, 22 Nov 2025 18:10:07 +0000
Message-ID: <462646.c3566937431@nixpkgs.nixlore.dev>
In-Reply-To: <462646@nixpkgs.nixlore.dev>
References: <462646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462646#issuecomment-3566937431
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462646`
Commit: [`9ccc72a911559a56cf6f99090676cbf444cd2173`](https://github.com/NixOS/nixpkgs/commit/9ccc72a911559a56cf6f99090676cbf444cd2173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ccc72a911559a56cf6f99090676cbf444cd2173..pull/462646/head))
Merge: [`dc962b0f9b07d301355ffb7baf126008bbe9522c`](https://github.com/NixOS/nixpkgs/commit/dc962b0f9b07d301355ffb7baf126008bbe9522c)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19599197414

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462646-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/9s7fkak99sfrzv7lrrbsjlspmdxpfzpl-janet-1.40.1 \
  /nix/store/q4wi9wvfyd0b9lnvcavzcbb4z903n0zz-jpm-1.1.0 \
  /nix/store/4pysz0xrp491rrc9wqq116qjypb2n1cr-tic-80-1.1-unstable-2025-10-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462646-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/742w28d1xwykrryr7aq1nr9bs845gwlq-janet-1.40.1 \
  /nix/store/f5z1v2y1jldh3xvgpgagwybcpbg02a43-jpm-1.1.0 \
  /nix/store/mb8893mmblp4dssv1aafwkax14akvxqz-tic-80-1.1-unstable-2025-10-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462646-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/liv3dl60gpd8br7viisn6ih0ncrflpbx-janet-1.40.1 \
  /nix/store/zhzx54jq17f3lvsbjpkc1kbf367r1gy5-jpm-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462646-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/xwfd59k8qzh2iwqs1lb3qr0q7r6gk59q-janet-1.40.1 \
  /nix/store/4bgrig20gr48rxr0sih31nd21s3pwzdy-jpm-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- janet
- jpm
- tic-80

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- janet
- jpm
- tic-80

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tic-80

  :white_check_mark: 2 packages built:

- janet
- jpm

---

Error logs: `x86_64-darwin`

tic-80
<pre>[ 25%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_compiler.c.o
[ 25%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_core.c.o
[ 26%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_debug.c.o
[ 27%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yuescript.cpp.o
[ 27%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 29%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 29%] Building CXX object CMakeFiles/yuescript.dir/src/api/yue.cpp.o
[ 29%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 30%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 31%] Building C object CMakeFiles/yuescript.dir/src/api/parse_note.c.o
[ 31%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:533: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 32%] Linking C static library lib/libwren.a
[ 32%] Built target wren
[ 33%] Linking CXX static library lib/libyuescript.a
[ 33%] Built target yuescript
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tic-80

  :white_check_mark: 2 packages built:

- janet
- jpm

---

Error logs: `aarch64-darwin`

tic-80
<pre>CMakeFiles/mruby_vendor.dir/build.make:87: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:533: CMakeFiles/mruby_vendor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 25%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_ast.cpp.o
[ 25%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_primitive.c.o
[ 26%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_parser.cpp.o
[ 27%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_utils.c.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_value.c.o
[ 28%] Building C object CMakeFiles/wren.dir/vendor/wren/src/vm/wren_vm.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/wren.c.o
[ 29%] Building C object CMakeFiles/wren.dir/src/api/parse_note.c.o
[ 30%] Linking C static library lib/libwren.a
[ 30%] Built target wren
[ 30%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yue_compiler.cpp.o
[ 31%] Building CXX object CMakeFiles/yuescript.dir/vendor/yuescript/src/yuescript/yuescript.cpp.o
[ 31%] Building CXX object CMakeFiles/yuescript.dir/src/api/yue.cpp.o
[ 32%] Building C object CMakeFiles/yuescript.dir/src/api/parse_note.c.o
[ 33%] Linking CXX static library lib/libyuescript.a
[ 33%] Built target yuescript
make: *** [Makefile:156: all] Error 2</pre>
