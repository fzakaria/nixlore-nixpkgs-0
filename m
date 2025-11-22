From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.16.0 -> 1.16.1
Date: Sat, 22 Nov 2025 15:35:16 +0000
Message-ID: <463945.c3566811016@nixpkgs.nixlore.dev>
In-Reply-To: <463945@nixpkgs.nixlore.dev>
References: <463945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463945#issuecomment-3566811016
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463945`
Commit: [`6eb8650314a055bd76a36bfe85cc089799a5efa4`](https://github.com/NixOS/nixpkgs/commit/6eb8650314a055bd76a36bfe85cc089799a5efa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eb8650314a055bd76a36bfe85cc089799a5efa4..pull/463945/head))
Merge: [`da8b901d0942884f1a143dcab111791517f84aeb`](https://github.com/NixOS/nixpkgs/commit/da8b901d0942884f1a143dcab111791517f84aeb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19597331323

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463945-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a5v1iyrygpsgjkqn7sxykbgbzhqyc9y5-cargo-binstall-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463945-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/iwkfgkd14z0n38ajh20ldv8q1vizk3kp-cargo-binstall-1.16.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463945-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ydx4pf6fp3x6vjp3xh3g2bg4i4hbq752-cargo-binstall-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463945-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r80m8252dvj5wx913vm1pq44qpi0a477-cargo-binstall-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
