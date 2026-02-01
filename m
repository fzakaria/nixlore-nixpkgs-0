From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: 29.0.2 -> 29.1.0
Date: Sun, 01 Feb 2026 18:36:46 +0000
Message-ID: <484993.c3831731921@nixpkgs.nixlore.dev>
In-Reply-To: <484993@nixpkgs.nixlore.dev>
References: <484993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484993#issuecomment-3831731921
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484993`
Commit: [`277caf412aa3c61d862daf698236bb7003fdf4b4`](https://github.com/NixOS/nixpkgs/commit/277caf412aa3c61d862daf698236bb7003fdf4b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/277caf412aa3c61d862daf698236bb7003fdf4b4..pull/484993/head))
Merge: [`87071eae32aa74bee0c573ee89c9f2711370cc7a`](https://github.com/NixOS/nixpkgs/commit/87071eae32aa74bee0c573ee89c9f2711370cc7a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21567975952

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484993-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pzwwa7rllsm8bjz2hkr4x124l12z726k-oh-my-posh-29.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484993-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sawhxggy2a13ggcqfmwik09r17cbpsmk-oh-my-posh-29.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484993-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vmspz3kip7jwxgqjg7gpw2vabzp73rs4-oh-my-posh-29.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484993-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cb0vwazf0g7rm3q18jr00n9izli4jah3-oh-my-posh-29.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-posh
