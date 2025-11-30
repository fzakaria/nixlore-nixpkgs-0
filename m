From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmp: regenerate lockfile
Date: Sun, 30 Nov 2025 21:44:47 +0000
Message-ID: <466669.c3593539005@nixpkgs.nixlore.dev>
In-Reply-To: <466669@nixpkgs.nixlore.dev>
References: <466669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466669#issuecomment-3593539005
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466669`
Commit: [`5edea4b2bac3bbf9427c73f76003280b80f4f0cc`](https://github.com/NixOS/nixpkgs/commit/5edea4b2bac3bbf9427c73f76003280b80f4f0cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5edea4b2bac3bbf9427c73f76003280b80f4f0cc..pull/466669/head))
Merge: [`4fb394d7813c32c67604691df6b2c12d3a054e0e`](https://github.com/NixOS/nixpkgs/commit/4fb394d7813c32c67604691df6b2c12d3a054e0e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19805235495

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466669-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p0p7ryqc5ka5yh22d7qfr8dk0v4hp7m5-cbmp-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466669-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nzl603sqxj7f3jy4fx0k9avddz6k6k14-cbmp-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466669-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y3wz0q7zaxhhr6ghwlc5rmd3dhycnf31-cbmp-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466669-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rbnga3xn5xkf21fgmcjhpf9fydjky8fc-cbmp-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cbmp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cbmp

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cbmp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cbmp
