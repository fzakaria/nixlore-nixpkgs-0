From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.5.14 -> 3.11.3
Date: Wed, 15 Apr 2026 21:25:45 +0000
Message-ID: <510418.c4255598390@nixpkgs.nixlore.dev>
In-Reply-To: <510418@nixpkgs.nixlore.dev>
References: <510418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510418#issuecomment-4255598390
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510418`
Commit: [`ab4dba47a82f9fad0e768852df17fdbc3fadec10`](https://github.com/NixOS/nixpkgs/commit/ab4dba47a82f9fad0e768852df17fdbc3fadec10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab4dba47a82f9fad0e768852df17fdbc3fadec10..pull/510418/head))
Merge: [`78854d2759ba13c198ba2a02e745735e85faec1f`](https://github.com/NixOS/nixpkgs/commit/78854d2759ba13c198ba2a02e745735e85faec1f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24478904830

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510418-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/npc6gzay9yd9lwlh6559463vkn7kyrqf-algol68g-3.11.1 \
  /nix/store/nr5cyzn8flixm22i73g7rri8hwqbynxa-algol68g-3.11.1-doc \
  /nix/store/fjcbylwbci5nh00i60pzlhz7mpbb0j0a-algol68g-3.11.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510418-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hqaf8q92012jd2a75kap5yl4b40dfjjr-algol68g-3.11.1 \
  /nix/store/rw8zy94aqcfw11hqk0rg5740q1hvr61w-algol68g-3.11.1-doc \
  /nix/store/4nx0rfxy6jkgzfsvqqq25sr190z9kyv4-algol68g-3.11.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510418-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1hf47dp7pvqpfwjxwni1drn5n928ham9-algol68g-3.11.1 \
  /nix/store/kryh9fxmaj2bw7s94k104ra1axxdmrmh-algol68g-3.11.1-doc \
  /nix/store/b0pzksa50ccx2wshaf69c1xsckma2d6a-algol68g-3.11.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510418-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9d17yk2a6abi2k5865fn3br1ahzmhlbn-algol68g-3.11.1 \
  /nix/store/bkh4w0qmwll4g28gwspvadvrbr284laz-algol68g-3.11.1-doc \
  /nix/store/hxs5vac968fj1b5mm19x2f8l599d4x0v-algol68g-3.11.1-man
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
