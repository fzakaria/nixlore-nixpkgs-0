From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 143.0.7499.192 -> 144.0.7559.59
Date: Wed, 14 Jan 2026 21:57:49 +0000
Message-ID: <480172.c3751900396@nixpkgs.nixlore.dev>
In-Reply-To: <480172@nixpkgs.nixlore.dev>
References: <480172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480172#issuecomment-3751900396
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480172`
Commit: [`eedf301a905ad987ecf7c5b199c5b1a9241258a9`](https://github.com/NixOS/nixpkgs/commit/eedf301a905ad987ecf7c5b199c5b1a9241258a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eedf301a905ad987ecf7c5b199c5b1a9241258a9..pull/480172/head))
Merge: [`b810c8982ad60c4244769d8218c86109963f3daa`](https://github.com/NixOS/nixpkgs/commit/b810c8982ad60c4244769d8218c86109963f3daa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21011175523

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480172-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9ifms2v2p94y1xw2bz3qxamdm44gvc43-google-chrome-144.0.7559.59 \
  /nix/store/fa89vlilhcyj26akdajwf57vgnzrp13m-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480172-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/khxis9fjmzadh3xcb6ld07lxv8nfy8r7-google-chrome-144.0.7559.60 \
  /nix/store/dw4cfq7zf38246qcsaagnyb1g1hg6xk0-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480172-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hdspw1nnmzxqkqbz0079vdklmngnx1mi-google-chrome-144.0.7559.60 \
  /nix/store/kpjwllw7rcb6k9mk9rhj0w405y73v60f-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
