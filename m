From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.6.1 -> 17.6.2
Date: Sat, 20 Jun 2026 12:31:08 +0000
Message-ID: <533594.c4757798171@nixpkgs.nixlore.dev>
In-Reply-To: <533594@nixpkgs.nixlore.dev>
References: <533594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533594#issuecomment-4757798171
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533594`
Commit: [`5921e8bee9d5803e70e7b7a7466f59951327c641`](https://github.com/NixOS/nixpkgs/commit/5921e8bee9d5803e70e7b7a7466f59951327c641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5921e8bee9d5803e70e7b7a7466f59951327c641..pull/533594/head))
Merge: [`6e0e0ce3fd8f94cb8e637230525033711a3c4307`](https://github.com/NixOS/nixpkgs/commit/6e0e0ce3fd8f94cb8e637230525033711a3c4307)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27871037444/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7y2pwv1x52ykrcib58hrmsc3kr2ljj24-topgrade-17.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fy1riyggm74vjmyapjhr76502351i9rs-topgrade-17.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3rr3gf1mmvbscd9smiacd4acknf8b9ky-topgrade-17.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
