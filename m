From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.14.1 -> 17.15.0
Date: Thu, 05 Nov 2026 02:50:34 +0000
Message-ID: <583433.c6648344419@nixpkgs.nixlore.dev>
In-Reply-To: <583433@nixpkgs.nixlore.dev>
References: <583433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583433#issuecomment-6648344419
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 583433`
Commit: [`063184fb82a5c22943cab6ea57ffeb7c3004a69c`](https://github.com/NixOS/nixpkgs/commit/063184fb82a5c22943cab6ea57ffeb7c3004a69c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/063184fb82a5c22943cab6ea57ffeb7c3004a69c..pull/583433/head))
Merge: [`330aea56a0e278707f859d90335e5731106f2b8d`](https://github.com/NixOS/nixpkgs/commit/330aea56a0e278707f859d90335e5731106f2b8d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/41956782781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7478a0fgxbjkihffadkd98y97dyw8qrl-topgrade-17.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fp7xr3sv0z5r21i48y88m339k8w1il0k-topgrade-17.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5w80jqhc4cm3n7x8ah0qmp059aky52x6-topgrade-17.15.0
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
