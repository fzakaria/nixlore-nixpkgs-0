From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] {nixos/,}nh: fix search, add maintainers
Date: Wed, 10 Dec 2025 00:44:22 +0000
Message-ID: <469449.c3634880363@nixpkgs.nixlore.dev>
In-Reply-To: <469449@nixpkgs.nixlore.dev>
References: <469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469449#issuecomment-3634880363
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469449`
Commit: [`f48ef8e17274fa03bb7709d2076b723b65843048`](https://github.com/NixOS/nixpkgs/commit/f48ef8e17274fa03bb7709d2076b723b65843048) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f48ef8e17274fa03bb7709d2076b723b65843048..pull/469449/head))
Merge: [`d3a3259f104028fb6562e3094f552f3510aa654f`](https://github.com/NixOS/nixpkgs/commit/d3a3259f104028fb6562e3094f552f3510aa654f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20082989170

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gw097lnzy05r4vm6iy9xxk81nf6wv0vh-nh-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5vy784sw9b089g4j3kj87k3797pwzjxn-nh-4.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469449-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c4g3iq8nm42mlp2sim82ldii2p8n1myh-nh-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fwb70p1xbxfwa0rmk83xpv7d3nma3cm7-nh-4.2.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nh
