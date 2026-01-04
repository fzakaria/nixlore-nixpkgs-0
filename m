From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build with gcc15
Date: Sun, 04 Jan 2026 19:03:04 +0000
Message-ID: <475996.c3708338598@nixpkgs.nixlore.dev>
In-Reply-To: <475996@nixpkgs.nixlore.dev>
References: <475996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475996#issuecomment-3708338598
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475996`
Commit: [`4ce3a4d1b8912f0f36b27fd59cd1b2f9c34377d6`](https://github.com/NixOS/nixpkgs/commit/4ce3a4d1b8912f0f36b27fd59cd1b2f9c34377d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ce3a4d1b8912f0f36b27fd59cd1b2f9c34377d6..pull/475996/head))
Merge: [`061668c485b6b7018c5f32253841ce23adf6ceac`](https://github.com/NixOS/nixpkgs/commit/061668c485b6b7018c5f32253841ce23adf6ceac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20697453433

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475996-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mr3arx3d46sq81x1wg7sqqrj5ca9maps-cargo-spellcheck-0.15.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475996-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rpnh7a1dld0zrl31iwyy433gwg4b3x1k-cargo-spellcheck-0.15.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475996-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g1idjlmm0j6pnjiryxdl2biy95qjrml9-cargo-spellcheck-0.15.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475996-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d4w70cxcbd7nxv2l2607np900z14fqk6-cargo-spellcheck-0.15.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-spellcheck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-spellcheck

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-spellcheck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-spellcheck
