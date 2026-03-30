From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.4.4 -> 1.5.1, disable iejoin tests on darwin
Date: Mon, 30 Mar 2026 18:38:59 +0000
Message-ID: <505056.c4157285175@nixpkgs.nixlore.dev>
In-Reply-To: <505056@nixpkgs.nixlore.dev>
References: <505056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505056#issuecomment-4157285175
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505056 -p duckdb -p python313Packages.duckdb`
Commit: [`8674da8f81ece1d3e51fd416284e2fd1d0eae3ee`](https://github.com/NixOS/nixpkgs/commit/8674da8f81ece1d3e51fd416284e2fd1d0eae3ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8674da8f81ece1d3e51fd416284e2fd1d0eae3ee..pull/505056/head))
Merge: [`3ad81d7ee5c15ab2661d36303623e15ea32ca09a`](https://github.com/NixOS/nixpkgs/commit/3ad81d7ee5c15ab2661d36303623e15ea32ca09a)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/23758943849

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505056-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/9wc1c1k7dw67lkzxdvg68cfvwi0lxylw-duckdb-1.5.1 \
  /nix/store/9ysysqqqkdswkpdia7lhxka123x9cwdv-duckdb-1.5.1-dev \
  /nix/store/j3cg86l0maijxw731xvign7xiiaw8ajz-duckdb-1.5.1-lib \
  /nix/store/2vfsw51l4ramfhqrc0cl7cx0hgc5a403-python3.13-duckdb-1.5.1 \
  /nix/store/ry2428jb6hfl8j8xws09ck8sh9kp6s39-python3.13-duckdb-1.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505056-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/f7ym7n0qjdrb5jxm375dmpzdnss6s2d6-duckdb-1.5.1 \
  /nix/store/f27615gpkil4rci4pbqy4as1rp887350-duckdb-1.5.1-dev \
  /nix/store/5nmni0j13swah57l680jrmhncjk0ipp8-duckdb-1.5.1-lib \
  /nix/store/zgw9333y1lrjqn8wz9m4dz1pd81m0r1g-python3.13-duckdb-1.5.1 \
  /nix/store/glb9120r3977l0mc1ycm3l145qrsf64j-python3.13-duckdb-1.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505056-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/54w5k8mxs14m5w9kql6kxc9wzgznian1-duckdb-1.5.1 \
  /nix/store/8nih5d5j4f6ldcfq8zchc0sd38b8igw0-duckdb-1.5.1-dev \
  /nix/store/npzgk2h2arxy1mm73f59w6nwpcs2g3r5-duckdb-1.5.1-lib \
  /nix/store/ay7spj3zcs0nqyap2jyqy0rxliriwqrv-python3.13-duckdb-1.5.1 \
  /nix/store/z2rjzmvf6g4bglk1m6z1307q1r13i97c-python3.13-duckdb-1.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
