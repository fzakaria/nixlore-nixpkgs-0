From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlistsvg: regenerate lockfile
Date: Sat, 16 May 2026 00:37:00 +0000
Message-ID: <520666.c4464763527@nixpkgs.nixlore.dev>
In-Reply-To: <520666@nixpkgs.nixlore.dev>
References: <520666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520666#issuecomment-4464763527
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520666`
Commit: [`6dd7c4cd786942d609cfe0b9cd4981a77e0d96e6`](https://github.com/NixOS/nixpkgs/commit/6dd7c4cd786942d609cfe0b9cd4981a77e0d96e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6dd7c4cd786942d609cfe0b9cd4981a77e0d96e6..pull/520666/head))
Merge: [`1247e624f96b00312c0c553e3be75ba22a314b7e`](https://github.com/NixOS/nixpkgs/commit/1247e624f96b00312c0c553e3be75ba22a314b7e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25947858575

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520666-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sgxh7kh5vhgwh62gvabq6zpdh20c1mzz-netlistsvg-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520666-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vsqpw8fgib77l8b9ckq9gb021fwkhzrk-netlistsvg-1.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520666-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/za6qjfp04jyzvgssbcrf6y5zkbnjim4p-netlistsvg-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520666-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dwdsrsdh4aisa62h7nrbl6ic0js2iapy-netlistsvg-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netlistsvg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netlistsvg

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netlistsvg

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netlistsvg
