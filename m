From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim-rs: 0.5.0 -> 0.6.1
Date: Mon, 01 Dec 2025 01:44:52 +0000
Message-ID: <466701.c3594186116@nixpkgs.nixlore.dev>
In-Reply-To: <466701@nixpkgs.nixlore.dev>
References: <466701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466701#issuecomment-3594186116
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466701`
Commit: [`05af2c938b93f817f64ce102d7f61abeb59709f3`](https://github.com/NixOS/nixpkgs/commit/05af2c938b93f817f64ce102d7f61abeb59709f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05af2c938b93f817f64ce102d7f61abeb59709f3..pull/466701/head))
Merge: [`aacc4ac0223134dca3a7932e0ab0a3f47b2ce109`](https://github.com/NixOS/nixpkgs/commit/aacc4ac0223134dca3a7932e0ab0a3f47b2ce109)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19808253460

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466701-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hc7hmw8n91kj1sij73gmsaf74gnx54x7-fim-rs-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466701-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3hz6nwi8mknl5wnkxiwi8vhjcj4qdm0l-fim-rs-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466701-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k0jbkz4fw0vjw8ydxf4fs3200mjpw37p-fim-rs-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466701-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1nrrnvgj91bpizrr31hk95nh36yiv90n-fim-rs-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fim-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fim-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fim-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fim-rs
