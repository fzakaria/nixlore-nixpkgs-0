From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 145.0.7632.159 -> 146.0.7680.71
Date: Wed, 11 Mar 2026 22:16:12 +0000
Message-ID: <499051.c4042592662@nixpkgs.nixlore.dev>
In-Reply-To: <499051@nixpkgs.nixlore.dev>
References: <499051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499051#issuecomment-4042592662
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499051`
Commit: [`8f5d248ccf63d8c5c29d7b9d976403e39d4d7ef9`](https://github.com/NixOS/nixpkgs/commit/8f5d248ccf63d8c5c29d7b9d976403e39d4d7ef9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f5d248ccf63d8c5c29d7b9d976403e39d4d7ef9..pull/499051/head))
Merge: [`c4d53a23ebfa5527a57603bda73325b59f4deab8`](https://github.com/NixOS/nixpkgs/commit/c4d53a23ebfa5527a57603bda73325b59f4deab8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22976873083

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499051-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mb2qcb6j5w7z0nd0x0zykc82jzdqkijj-google-chrome-146.0.7680.71 \
  /nix/store/cjm9ar6vdwfl13gypvwhvizbpmvdqa76-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499051-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z595j3p1r383rv1fs8b9gmd37ccbqypg-google-chrome-146.0.7680.72 \
  /nix/store/hfcb5sqihn40v8i32m8fma46zv4qzc16-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499051-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r7dng5hn6j6vf97c47q0d22fjb2zcdhq-google-chrome-146.0.7680.72 \
  /nix/store/brzahax1mphszwwz423v594bd3i5ca68-netflix-via-google-chrome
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
