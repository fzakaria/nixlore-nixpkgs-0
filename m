From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: fix package test behavior for XFAILs
Date: Sun, 15 Mar 2026 19:48:03 +0000
Message-ID: <500186.c4063761601@nixpkgs.nixlore.dev>
In-Reply-To: <500186@nixpkgs.nixlore.dev>
References: <500186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500186#issuecomment-4063761601
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500186`
Commit: [`f91d891abdbdab4154735ce2a46bbef6fa25a7e6`](https://github.com/NixOS/nixpkgs/commit/f91d891abdbdab4154735ce2a46bbef6fa25a7e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f91d891abdbdab4154735ce2a46bbef6fa25a7e6..pull/500186/head))
Merge: [`18e1d03ab7a213bdecfd3957d109241add80cc27`](https://github.com/NixOS/nixpkgs/commit/18e1d03ab7a213bdecfd3957d109241add80cc27)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23117859959

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500186-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/aq1chiwyh5ygajg79nr4crj284lvljvd-nixpkgs-manual-26.05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500186-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qgb2xw6fvv7nk4yn3sfczk6csqp7ipqk-nixpkgs-manual-26.05
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500186-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nzgb49l9q01ccdyv0wq1rvdilfh2ic1l-nixpkgs-manual-26.05
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500186-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7ddhazphww7xv09dkknq3f347qrh17rw-nixpkgs-manual-26.05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-manual
