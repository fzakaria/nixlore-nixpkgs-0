From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 13.3.0 -> 14.0.0
Date: Sun, 01 Mar 2026 15:56:56 +0000
Message-ID: <494431.c3980343188@nixpkgs.nixlore.dev>
In-Reply-To: <494431@nixpkgs.nixlore.dev>
References: <494431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494431#issuecomment-3980343188
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494431`
Commit: [`c86a457f8473b60fdeab29dfb634d2c357bfa5a4`](https://github.com/NixOS/nixpkgs/commit/c86a457f8473b60fdeab29dfb634d2c357bfa5a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c86a457f8473b60fdeab29dfb634d2c357bfa5a4..pull/494431/head))
Merge: [`df9d09c3d5cdba5328073fc0ebe0f4159ef45307`](https://github.com/NixOS/nixpkgs/commit/df9d09c3d5cdba5328073fc0ebe0f4159ef45307)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22546862373

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494431-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n0pk3b7a36jlvwwrz6vfamvasrmh3q8m-fastly-14.0.4 \
  /nix/store/1ajkyg0bnqz6h9az6m2jwi1r1p4gv4dd-nixpkgs-manual-26.05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494431-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5kidacv22qkig7ymq7yz47n3wzzf9iz9-fastly-14.0.4 \
  /nix/store/ggs45f93bqjcc4ph1077nkcljsigpbv0-nixpkgs-manual-26.05
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494431-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6yl0vwsgjcbg34szfsgx868p10k4yl5h-fastly-14.0.4 \
  /nix/store/47cak1gfjbhx0f7lv7h0095svyq71nlg-nixpkgs-manual-26.05
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494431-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fh9vikry4ngmwwc7l51353xs9fphnz1l-fastly-14.0.4 \
  /nix/store/ahjij0flf3s7wy7q70v9mdmhgqvyjgpn-nixpkgs-manual-26.05
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- fastly
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- fastly
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fastly
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fastly
- nixpkgs-manual
