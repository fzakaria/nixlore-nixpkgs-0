From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrdao: 1.2.5 -> 1.2.6
Date: Sat, 27 Dec 2025 00:39:35 +0000
Message-ID: <472764.c3693523267@nixpkgs.nixlore.dev>
In-Reply-To: <472764@nixpkgs.nixlore.dev>
References: <472764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472764#issuecomment-3693523267
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472764`
Commit: [`680261de1b3977ee3b622bf6f917ddaad0bf9c4d`](https://github.com/NixOS/nixpkgs/commit/680261de1b3977ee3b622bf6f917ddaad0bf9c4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/680261de1b3977ee3b622bf6f917ddaad0bf9c4d..pull/472764/head))
Merge: [`401f586fa86c7798df502310d859c7efbfa03c52`](https://github.com/NixOS/nixpkgs/commit/401f586fa86c7798df502310d859c7efbfa03c52)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20531788571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472764-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6 \
  /nix/store/0xzxvcbslz07wmhs8fdlb4p2r6115w0j-k3b-25.12.0 \
  /nix/store/a7yzg3rwjm4v4d1gkqa873kpmhh3j4cp-k3b-25.12.0-debug \
  /nix/store/kcqfwz1l3k8vgcffh7dm0zi7s597sdm2-k3b-25.12.0-dev \
  /nix/store/wy0kly4fw8bx2iwf59i2v35hggb3am36-k3b-25.12.0-devtools \
  /nix/store/dg3z9xc6bns9drd824dzvy7rpy91w0il-whipper-0.10.0 \
  /nix/store/1ilb5zz0hsh1dg1brypa0y728pf1cgv9-whipper-0.10.0-dist \
  /nix/store/n1pqvivgbj8qv02r7b71j9lz8w4b0yk8-whipper-0.10.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472764-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/sk4zsz0dp3m12grxx9qdknw7fgsmwy1v-cdrdao-1.2.6 \
  /nix/store/5zv5hbyynk6070vskb1f6plzdlcixi1s-k3b-25.12.0 \
  /nix/store/1p5dcskain64rd3c608kxyrxv6pffrav-k3b-25.12.0-debug \
  /nix/store/byn4ln8hhs92si794r85xyccbs4j0r5h-k3b-25.12.0-dev \
  /nix/store/zx0jlkyfi519k5j60q4l1j3h8zs6av45-k3b-25.12.0-devtools \
  /nix/store/gg57ab1piygl1vvi0m75zjf0fcifkhmd-whipper-0.10.0 \
  /nix/store/c1b8f10x7f021yma0ylwdcd8x8qbjism-whipper-0.10.0-dist \
  /nix/store/4i9pwv789ybd1db5106wlc8vvfd1kn3y-whipper-0.10.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472764-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/znz0xjlsk0q3pj1wz1m07hxwf0xifcnr-cdrdao-1.2.6 \
  /nix/store/a120cwwd33mbk52al0qyxy3bfc8zrn8j-whipper-0.10.0 \
  /nix/store/n7zza65fdykxlszl09h2d3afg3ivrw3p-whipper-0.10.0-dist \
  /nix/store/grmq79zkdb8kcx6ddzwcjgs6m89ib8gy-whipper-0.10.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472764-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/lpvvcjygi494sfwnif4035wp3d4czs9v-cdrdao-1.2.6 \
  /nix/store/3146kvfa2ppyh295z2sv8cjndsj0xaw1-whipper-0.10.0 \
  /nix/store/n0il0fxr1lfnqji1g0vmcspn86fhy6hb-whipper-0.10.0-dist \
  /nix/store/lhj92xydpz37z0fvdkf0bakhksa81685-whipper-0.10.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- cdrdao
- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- whipper
- whipper.dist
- whipper.man

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- cdrdao
- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- whipper
- whipper.dist
- whipper.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cdrdao
- whipper
- whipper.dist
- whipper.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cdrdao
- whipper
- whipper.dist
- whipper.man
