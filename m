From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] knope: init at 0.22.4
Date: Sun, 19 Apr 2026 00:34:27 +0000
Message-ID: <511260.c4274858984@nixpkgs.nixlore.dev>
In-Reply-To: <511260@nixpkgs.nixlore.dev>
References: <511260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511260#issuecomment-4274858984
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511260`
Commit: [`96932643825740355adbff5f5b729ebdfde05aa9`](https://github.com/NixOS/nixpkgs/commit/96932643825740355adbff5f5b729ebdfde05aa9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96932643825740355adbff5f5b729ebdfde05aa9..pull/511260/head))
Merge: [`3a45ed0269fcbee2d5c4c1ae7309b481c5b8b000`](https://github.com/NixOS/nixpkgs/commit/3a45ed0269fcbee2d5c4c1ae7309b481c5b8b000)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24617158081

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511260-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vw576v43j6wsp6cx827sv3xmrdpg5dz9-knope-0.22.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511260-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mypjihv5yc4xrvgbndiyz9flb3cnh762-knope-0.22.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511260-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hc91frvw4x4qp09wz5mi3g5i4k1zqpwp-knope-0.22.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511260-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qbw3n9a556mzb3s0fr1sb995i66kamsk-knope-0.22.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- knope
