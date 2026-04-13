From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: fix build on darwin
Date: Mon, 13 Apr 2026 23:59:21 +0000
Message-ID: <509438.c4240371052@nixpkgs.nixlore.dev>
In-Reply-To: <509438@nixpkgs.nixlore.dev>
References: <509438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509438#issuecomment-4240371052
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509438 -p duckdb -p python313Packages.duckdb -p python314Packages.duckdb`
Commit: [`33dc39b949b8642d1542f6aa28c83b123208869d`](https://github.com/NixOS/nixpkgs/commit/33dc39b949b8642d1542f6aa28c83b123208869d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33dc39b949b8642d1542f6aa28c83b123208869d..pull/509438/head))
Merge: [`3bb8b335e894de7cd8f26361e66502d0e2bcb8a5`](https://github.com/NixOS/nixpkgs/commit/3bb8b335e894de7cd8f26361e66502d0e2bcb8a5)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/24371216125

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509438-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/9wc1c1k7dw67lkzxdvg68cfvwi0lxylw-duckdb-1.5.1 \
  /nix/store/9ysysqqqkdswkpdia7lhxka123x9cwdv-duckdb-1.5.1-dev \
  /nix/store/j3cg86l0maijxw731xvign7xiiaw8ajz-duckdb-1.5.1-lib \
  /nix/store/2vfsw51l4ramfhqrc0cl7cx0hgc5a403-python3.13-duckdb-1.5.1 \
  /nix/store/ry2428jb6hfl8j8xws09ck8sh9kp6s39-python3.13-duckdb-1.5.1-dist \
  /nix/store/3fz51b4caqxs3alnad0z92qy718s4ris-python3.14-duckdb-1.5.1 \
  /nix/store/bm3njxilkn36fpmpigikkry8k1j7xq3d-python3.14-duckdb-1.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509438-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/f7ym7n0qjdrb5jxm375dmpzdnss6s2d6-duckdb-1.5.1 \
  /nix/store/f27615gpkil4rci4pbqy4as1rp887350-duckdb-1.5.1-dev \
  /nix/store/5nmni0j13swah57l680jrmhncjk0ipp8-duckdb-1.5.1-lib \
  /nix/store/zgw9333y1lrjqn8wz9m4dz1pd81m0r1g-python3.13-duckdb-1.5.1 \
  /nix/store/glb9120r3977l0mc1ycm3l145qrsf64j-python3.13-duckdb-1.5.1-dist \
  /nix/store/fi3ylx9377x9kkfl5a74na4zq5i6jmxk-python3.14-duckdb-1.5.1 \
  /nix/store/0f43zb7hdc81wcy02mm366s70zvih44y-python3.14-duckdb-1.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509438-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/gvp408x3nniyw008yzcvf9v8x2sxcp06-duckdb-1.5.1 \
  /nix/store/n6fswv0g5s8j808xyiy54hwg3b829kh2-duckdb-1.5.1-dev \
  /nix/store/k696szsmxlaqw0lkfnhpk1xmp15yk860-duckdb-1.5.1-lib \
  /nix/store/3865ia56yx00l5n819z2aw13j8fj9jvz-python3.13-duckdb-1.5.1 \
  /nix/store/0li7iwdz5h410jbphbkp5lgmmsscvzm3-python3.13-duckdb-1.5.1-dist \
  /nix/store/9z59nvlwyr2qayw8ww3gh7sj988669lz-python3.14-duckdb-1.5.1 \
  /nix/store/6r5qs8dycc3i3vq0kd8ii3rmhd32ynm2-python3.14-duckdb-1.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)
