From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] fleet: 4.76.1 -> 4.76.2
Date: Sun, 01 Feb 2026 21:17:38 +0000
Message-ID: <483082.c3832055273@nixpkgs.nixlore.dev>
In-Reply-To: <483082@nixpkgs.nixlore.dev>
References: <483082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483082#issuecomment-3832055273
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483082`
Commit: [`e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef`](https://github.com/NixOS/nixpkgs/commit/e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e43459b50d7d7f7c829334dcb0e1f6f4ae2231ef..pull/483082/head))
Merge: [`0ebe34d880898f6be810fae83b378a9477192b07`](https://github.com/NixOS/nixpkgs/commit/0ebe34d880898f6be810fae83b378a9477192b07)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21570161734

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483082-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dgjd1v2230ajwjz0xk4a1hx270g48qxl-fleet-4.76.2 \
  /nix/store/s4y1l2y2ghhzw8ffybzjsjbzvqh1yv0s-fleetctl-4.76.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483082-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3pkp8zkwlcgn81rmknka5w8kd7hjh294-fleet-4.76.2 \
  /nix/store/78g3k3gkl8iwch9cb3qgasnpzdc3k9ws-fleetctl-4.76.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483082-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kazcdgv8hyh0v5byh3fqr09w0ncvdz55-fleet-4.76.2 \
  /nix/store/b1gapmc0y2n4zpzbz7xxdihmbhggm2gv-fleetctl-4.76.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483082-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ajacz215x75wi6f4ksw44iqbmk5ahxpr-fleet-4.76.2 \
  /nix/store/pd4r72r3wcfkvr45p7d90wbjbcg2qlb8-fleetctl-4.76.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- fleet
- fleetctl
