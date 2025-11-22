From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] intelephense: update lockfile and dependencies
Date: Sat, 22 Nov 2025 15:34:15 +0000
Message-ID: <464025.c3566810150@nixpkgs.nixlore.dev>
In-Reply-To: <464025@nixpkgs.nixlore.dev>
References: <464025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464025#issuecomment-3566810150
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464025`
Commit: [`8f4eb779338e422edfe8db66c6c92762738bf87f`](https://github.com/NixOS/nixpkgs/commit/8f4eb779338e422edfe8db66c6c92762738bf87f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f4eb779338e422edfe8db66c6c92762738bf87f..pull/464025/head))
Merge: [`cb0a0f0a2889b090d271b5d7dbb707d9360d05fd`](https://github.com/NixOS/nixpkgs/commit/cb0a0f0a2889b090d271b5d7dbb707d9360d05fd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19597516502

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464025-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3w20h615yhj2h7c4a4lsskj2mbks4dsc-intelephense-1.14.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464025-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s2szr2nmg8m656b9yfhg0ij0j05bkxzn-intelephense-1.14.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464025-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y37fpd4h359chbkryalh6zfnbwri9h0m-intelephense-1.14.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464025-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p7j82r8bmj1hc5ny1i0rkdz8563c2k8x-intelephense-1.14.4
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
