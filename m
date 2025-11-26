From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] intelephense: 1.14.4 -> 1.16.1
Date: Wed, 26 Nov 2025 03:09:23 +0000
Message-ID: <465132.c3578771233@nixpkgs.nixlore.dev>
In-Reply-To: <465132@nixpkgs.nixlore.dev>
References: <465132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465132#issuecomment-3578771233
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465132`
Commit: [`80cae34fa6c2d2552ad48abe3d8babd29d505774`](https://github.com/NixOS/nixpkgs/commit/80cae34fa6c2d2552ad48abe3d8babd29d505774) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80cae34fa6c2d2552ad48abe3d8babd29d505774..pull/465132/head))
Merge: [`4a450c68969adc2aa807847f8207af7b3a41de39`](https://github.com/NixOS/nixpkgs/commit/4a450c68969adc2aa807847f8207af7b3a41de39)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19691049877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465132-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x5xynpzb3bz2dxk1z7r75yf0mcqsfaj4-intelephense-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465132-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8swyq5006i2svs88kjab6x8fp771kxab-intelephense-1.16.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465132-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pa7a9zxxmg3c1h9f2phh4dkrjpa4pkgq-intelephense-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465132-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q21wwsqy9nk32brkbfazyhqg6m3xwani-intelephense-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense
