From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcap: 0.6.11 -> 0.9.0
Date: Mon, 18 May 2026 19:48:48 +0000
Message-ID: <521678.c4481433261@nixpkgs.nixlore.dev>
In-Reply-To: <521678@nixpkgs.nixlore.dev>
References: <521678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521678#issuecomment-4481433261
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521678`
Commit: [`79910cfb4e129c324d0aa6f52e4b1eb00ad2957a`](https://github.com/NixOS/nixpkgs/commit/79910cfb4e129c324d0aa6f52e4b1eb00ad2957a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79910cfb4e129c324d0aa6f52e4b1eb00ad2957a..pull/521678/head))
Merge: [`14d86d106546000ba56b17061439b31aa8ed04b8`](https://github.com/NixOS/nixpkgs/commit/14d86d106546000ba56b17061439b31aa8ed04b8)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26055475274

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521678-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4b9kqjq42dn69f6g59b7hzw7j24x0702-netcap-0.9.0 \
  /nix/store/b3fxk6h7s0r6yd49x1q97j5lb79qw8dc-netcap-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521678-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yhljfdppf5mxqa8hspjrzw647224kxi3-netcap-0.9.0 \
  /nix/store/dgsiis95c4aaxbqn014dl7s03vp9ql0s-netcap-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521678-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gq9ynpxbbi55w27fsk464gc4xaasg5cv-netcap-0.9.0 \
  /nix/store/1dg3rxk3in2m8fl8x6gg2ibcxp5rhlj1-netcap-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521678-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xyds04r5i3ahgm7jyxz5nz535hr3pf8q-netcap-0.9.0 \
  /nix/store/9xa80i4l0dyixw88i16h1pca2bznjrz1-netcap-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- netcap
- netcap-nodpi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- netcap
- netcap-nodpi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- netcap
- netcap-nodpi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- netcap
- netcap-nodpi
