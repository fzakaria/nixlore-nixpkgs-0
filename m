From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.5.14 -> 3.11.3
Date: Sun, 19 Apr 2026 21:49:01 +0000
Message-ID: <510418.c4276891229@nixpkgs.nixlore.dev>
In-Reply-To: <510418@nixpkgs.nixlore.dev>
References: <510418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510418#issuecomment-4276891229
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510418`
Commit: [`9757268b41c50b0521ed7b0925fac4f649063de2`](https://github.com/NixOS/nixpkgs/commit/9757268b41c50b0521ed7b0925fac4f649063de2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9757268b41c50b0521ed7b0925fac4f649063de2..pull/510418/head))
Merge: [`4e2a12c01853b1db2b3aa6ef66071580793d4032`](https://github.com/NixOS/nixpkgs/commit/4e2a12c01853b1db2b3aa6ef66071580793d4032)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24639766989

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510418-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cmh2sr0qfgp70c4kb3mcamm08ihdfa6b-algol68g-3.11.3 \
  /nix/store/627fhvvkm1fxsl0734nm3brda4bscm0g-algol68g-3.11.3-doc \
  /nix/store/bc8x6k64rszcbfkjvcwacqqn8fdwg61r-algol68g-3.11.3-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510418-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9i0ywmdbqlvagcfs3c0ilwrkraji5xcc-algol68g-3.11.3 \
  /nix/store/6fd3465iindn36gzfjh6p3k22p3w8x0w-algol68g-3.11.3-doc \
  /nix/store/dfkl6bipadrns09cy3ss13as9f16vabn-algol68g-3.11.3-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510418-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h5y88m5z3ni12pndhaarys6z1dqczlb9-algol68g-3.11.3 \
  /nix/store/ir4wvq20jc0ld15ra0wyi041ai9hh8c7-algol68g-3.11.3-doc \
  /nix/store/mmrn9fa4g15185h4waklr73zr6bkpff0-algol68g-3.11.3-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510418-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7yzv16iq458lhj9q66msq108k01b5cim-algol68g-3.11.3 \
  /nix/store/cs5xihpvf1bdihv9ysj3xq4z2q95l4rr-algol68g-3.11.3-doc \
  /nix/store/22g3ff4069df2lvsm647fiv0vvmkxsqv-algol68g-3.11.3-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man
