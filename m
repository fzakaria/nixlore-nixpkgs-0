From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] brave: 1.85.111 -> 1.85.116
Date: Sun, 14 Dec 2025 19:02:44 +0000
Message-ID: <470812.c3651821987@nixpkgs.nixlore.dev>
In-Reply-To: <470812@nixpkgs.nixlore.dev>
References: <470812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470812#issuecomment-3651821987
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#470812](https://github.com/NixOS/nixpkgs/pull/470812)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470812`
Commit: [`660e8b9fb0a09babeb4831a7f2d809d6849693fd`](https://github.com/NixOS/nixpkgs/commit/660e8b9fb0a09babeb4831a7f2d809d6849693fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/660e8b9fb0a09babeb4831a7f2d809d6849693fd..pull/470812/head))
Merge: [`f49eae350b2d90d4fddb06e59ac99e3260f013ab`](https://github.com/NixOS/nixpkgs/commit/f49eae350b2d90d4fddb06e59ac99e3260f013ab)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20212418126

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470812-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jqs1x6wblz64aln1jhic4zpbxi095wai-brave-1.85.116
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470812-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ark7y0gfc0z4vjhxl9ndilnmgwqvzdnf-brave-1.85.116
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470812-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4vf9wm2sn4w8nl0nx4d488r3gwwm2psy-brave-1.85.116
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470812-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1l6k3lly0qn76q7ldchbd5c9kr0gfzp8-brave-1.85.116
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave
