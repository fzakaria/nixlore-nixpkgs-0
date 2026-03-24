From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: fix build
Date: Tue, 24 Mar 2026 00:47:59 +0000
Message-ID: <502864.c4114656001@nixpkgs.nixlore.dev>
In-Reply-To: <502864@nixpkgs.nixlore.dev>
References: <502864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502864#issuecomment-4114656001
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502864`
Commit: [`fb65fb6be673bf0a906615bf13af37a7d5aafbda`](https://github.com/NixOS/nixpkgs/commit/fb65fb6be673bf0a906615bf13af37a7d5aafbda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb65fb6be673bf0a906615bf13af37a7d5aafbda..pull/502864/head))
Merge: [`35f13743a67ae8971f95322a0ae1de57fc2c3873`](https://github.com/NixOS/nixpkgs/commit/35f13743a67ae8971f95322a0ae1de57fc2c3873)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467477465

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502864-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qx20l3ksxhs7g6irfd4hbk9v1q8dwbwp-keyleds-unstable-2021-04-08
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502864-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/82wrjcacnm4brlqmvwfsyi27yrcps6dg-keyleds-unstable-2021-04-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keyleds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keyleds

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
