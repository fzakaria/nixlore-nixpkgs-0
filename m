From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibis-framework: fix build against duckdb 1.5.1
Date: Sat, 11 Apr 2026 21:00:50 +0000
Message-ID: <509064.c4230172506@nixpkgs.nixlore.dev>
In-Reply-To: <509064@nixpkgs.nixlore.dev>
References: <509064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509064#issuecomment-4230172506
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509064 -p python313Packages.ibis-framework -p python314Packages.ibis-framework`
Commit: [`b668b9ffaaee41eff651ad3faaab6d882d387a86`](https://github.com/NixOS/nixpkgs/commit/b668b9ffaaee41eff651ad3faaab6d882d387a86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b668b9ffaaee41eff651ad3faaab6d882d387a86..pull/509064/head))
Merge: [`de3e6183693f7f910a6efe5eb4d8a62f9c68a258`](https://github.com/NixOS/nixpkgs/commit/de3e6183693f7f910a6efe5eb4d8a62f9c68a258)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/24290585117

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509064-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/34z3ws14d0x6xwcjjigivik06zszgynl-python3.13-ibis-framework-12.0.0 \
  /nix/store/9b59b4fnapw937yj4rkg681ig7ixl33j-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/gf53gli6k8n8lp2hmc2358c0v4ax21jx-python3.14-ibis-framework-12.0.0 \
  /nix/store/lfid3x5hz2v90cbg3dni48q4m1775lzh-python3.14-ibis-framework-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509064-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/1hb96dp0dkmhkhchpq1z90rdlyivxw3a-python3.13-ibis-framework-12.0.0 \
  /nix/store/wah0xxspdlnjv91d1n91p804pvlh2vbn-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/l1vc4zlppl3cq2pimj9dqlxbhj10a53w-python3.14-ibis-framework-12.0.0 \
  /nix/store/56x8z93l5008jiw97y63g03rwranacgb-python3.14-ibis-framework-12.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509064-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/mcn5s7d6xjbszir53m89lqd9yyxjf31a-python3.13-ibis-framework-12.0.0 \
  /nix/store/lkysr81gi62zzs2nw9abl83xsjv6gg42-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/5rbcakhhhx676yck4ciw4mapwqi76d0h-python3.14-ibis-framework-12.0.0 \
  /nix/store/vi9zfrla5clc3w0y83zyrj10b787y32a-python3.14-ibis-framework-12.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)
