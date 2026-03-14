From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: fix `can't resolve man7/groff_man.7` error when running `man man`
Date: Sat, 14 Mar 2026 18:14:19 +0000
Message-ID: <499732.c4061017947@nixpkgs.nixlore.dev>
In-Reply-To: <499732@nixpkgs.nixlore.dev>
References: <499732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499732#issuecomment-4061017947
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499732`
Commit: [`082660093584bffe39c5f12fec3a562bda373e20`](https://github.com/NixOS/nixpkgs/commit/082660093584bffe39c5f12fec3a562bda373e20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/082660093584bffe39c5f12fec3a562bda373e20..pull/499732/head))
Merge: [`c241d23fb57f25b9216d75337e1e488b394ecf16`](https://github.com/NixOS/nixpkgs/commit/c241d23fb57f25b9216d75337e1e488b394ecf16)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23093348161

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499732-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/99hd9ghlqc2iawyzmmyp853b7g7wdg9s-man-pages-6.17 \
  /nix/store/hpy8w4l6ikx5qca76fcs9cm72ajz1brc-man-pages-6.17-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499732-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1rjs5n4ghb879p13bd4m8i1f6ikgsavz-man-pages-6.17 \
  /nix/store/0mqgg9msmdmlzvyf62648gif53m87afa-man-pages-6.17-man
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- man-pages
- man-pages.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- man-pages
- man-pages.man
