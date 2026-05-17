From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: 0.14.3 -> 0.15.0
Date: Sun, 17 May 2026 09:55:22 +0000
Message-ID: <521203.c4470212718@nixpkgs.nixlore.dev>
In-Reply-To: <521203@nixpkgs.nixlore.dev>
References: <521203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521203#issuecomment-4470212718
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521203`
Commit: [`b094945dc7de37fbb100896c8373fcc3af2fec3d`](https://github.com/NixOS/nixpkgs/commit/b094945dc7de37fbb100896c8373fcc3af2fec3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b094945dc7de37fbb100896c8373fcc3af2fec3d..pull/521203/head))
Merge: [`19796f20996da7fdd32cac5c75f392ce8ddbca57`](https://github.com/NixOS/nixpkgs/commit/19796f20996da7fdd32cac5c75f392ce8ddbca57)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25987477350

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521203-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p94n26m8z0n20h02y4qdi54fdjvqnwq6-zenith-0.15.0 \
  /nix/store/wwnh2qh1wknm8ns01fg94khwh3gfvbij-zenith-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521203-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5l9xl0nxvc1w66hb291q1xwk6xvxb1n6-zenith-0.15.0 \
  /nix/store/wvpjnk5c92r0hgzmgjib713nhwlqq076-zenith-0.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521203-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m9j9sr769jb0jh4538vafp99s69qci8s-zenith-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521203-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3slg93ra3nycbnfgibh9yq8508ma50r0-zenith-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zenith
- zenith-nvidia

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zenith
- zenith-nvidia

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zenith

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zenith
