From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] ruffle: 0.2.0-nightly-2025-11-16 -> 0.2.0-nightly-2025-11-29
Date: Sat, 06 Dec 2025 21:37:14 +0000
Message-ID: <468538.c3621207981@nixpkgs.nixlore.dev>
In-Reply-To: <468538@nixpkgs.nixlore.dev>
References: <468538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468538#issuecomment-3621207981
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468538`
Commit: [`feb0dd166d6db7a3995a7b871543925ad48acc81`](https://github.com/NixOS/nixpkgs/commit/feb0dd166d6db7a3995a7b871543925ad48acc81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/feb0dd166d6db7a3995a7b871543925ad48acc81..pull/468538/head))
Merge: [`ef571d2e9321fc930663805c1964be1ebf314755`](https://github.com/NixOS/nixpkgs/commit/ef571d2e9321fc930663805c1964be1ebf314755)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19994550011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468538-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h7yw24gl9y0d70dbb2i5222h10xghs95-ruffle-0.2.0-nightly-2025-11-29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468538-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n92x46a39lajzvb7q46jbsiazwm9hln4-ruffle-0.2.0-nightly-2025-11-29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468538-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cc6xifvvq7d9f5yz3v6fw492wwjgjdml-ruffle-0.2.0-nightly-2025-11-29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468538-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/812air7hlx20s7zimlc86cfkvz1pz9ah-ruffle-0.2.0-nightly-2025-11-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ruffle
