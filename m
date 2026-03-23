From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.9.5 -> 0.9.6
Date: Mon, 23 Mar 2026 13:09:06 +0000
Message-ID: <500582.c4110486108@nixpkgs.nixlore.dev>
In-Reply-To: <500582@nixpkgs.nixlore.dev>
References: <500582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500582#issuecomment-4110486108
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500582`
Commit: [`4919484fe1b187f00d1ff10c1215c0a6ea48a2f4`](https://github.com/NixOS/nixpkgs/commit/4919484fe1b187f00d1ff10c1215c0a6ea48a2f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4919484fe1b187f00d1ff10c1215c0a6ea48a2f4..pull/500582/head))
Merge: [`878bdcec96c3e5318c3de11711ebdc30d7c12d7a`](https://github.com/NixOS/nixpkgs/commit/878bdcec96c3e5318c3de11711ebdc30d7c12d7a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23437580841

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500582-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j4h4q9581rl18gr2xkm0hxjmm8hfspvh-clash-rs-0.9.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500582-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5n961rrkrp5p7qrybfx7gpb5fa1nbprg-clash-rs-0.9.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500582-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hlnrc6m4fr77klkxqghlkkglsn6fg8js-clash-rs-0.9.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500582-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2dj0i6q72fj8ipdx8lcdaszzby2yb7i5-clash-rs-0.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clash-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clash-rs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clash-rs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clash-rs
