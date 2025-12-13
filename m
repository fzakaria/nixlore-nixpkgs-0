From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] meshlab: update patch to fix darwin build
Date: Sat, 13 Dec 2025 21:40:13 +0000
Message-ID: <470546.c3649837365@nixpkgs.nixlore.dev>
In-Reply-To: <470546@nixpkgs.nixlore.dev>
References: <470546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470546#issuecomment-3649837365
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470546`
Commit: [`c6cbd1f9a0bdfc3c0a462d79aed62f47489165e4`](https://github.com/NixOS/nixpkgs/commit/c6cbd1f9a0bdfc3c0a462d79aed62f47489165e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6cbd1f9a0bdfc3c0a462d79aed62f47489165e4..pull/470546/head))
Merge: [`1094e324044d596dac288b6297b7e010afd5c0c4`](https://github.com/NixOS/nixpkgs/commit/1094e324044d596dac288b6297b7e010afd5c0c4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20198032751

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470546-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/44cd8b5qqph5f2bjl0lj8w90rmsszqaj-meshlab-2025.07 \
  /nix/store/argd21h4bznz8icl6wra1f5x1iv652qh-pymeshlab-2025.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470546-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hvy4npq79gzcv4fckz4x4r9pkn3k346m-meshlab-2025.07 \
  /nix/store/scgsm6nr49r60hc6nzbqhl3xiw5cmagi-pymeshlab-2025.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)
