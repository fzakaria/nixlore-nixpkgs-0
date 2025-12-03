From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: 1.9.1 -> 1.14.0; regenerate lockfile
Date: Wed, 03 Dec 2025 00:25:09 +0000
Message-ID: <467319.c3604496907@nixpkgs.nixlore.dev>
In-Reply-To: <467319@nixpkgs.nixlore.dev>
References: <467319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467319#issuecomment-3604496907
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467319`
Commit: [`e86959b4e6f08817e0c7783233370189da02dfd8`](https://github.com/NixOS/nixpkgs/commit/e86959b4e6f08817e0c7783233370189da02dfd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e86959b4e6f08817e0c7783233370189da02dfd8..pull/467319/head))
Merge: [`78b83b834c43c972b7ba06d22953122d42c60c0b`](https://github.com/NixOS/nixpkgs/commit/78b83b834c43c972b7ba06d22953122d42c60c0b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19877808123

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467319-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r52350a6ixypx2jc355h9f5zhmks3p66-travis-1.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467319-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fckrxsdlk7f61ippz26xl09b4hzf36xd-travis-1.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467319-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xs2b9mkg15la6x48xfrf51206a7s4jy3-travis-1.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467319-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mkislwdryv7bxqy0likm1brbgbwjsnfy-travis-1.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- travis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- travis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- travis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- travis
