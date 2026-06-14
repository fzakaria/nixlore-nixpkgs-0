From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: disable enlightment by default
Date: Sun, 14 Jun 2026 17:59:42 +0000
Message-ID: <531730.c4702577157@nixpkgs.nixlore.dev>
In-Reply-To: <531730@nixpkgs.nixlore.dev>
References: <531730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531730#issuecomment-4702577157
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d64c98f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d64c98fcb5b46dd3366ead0add629f5c07432e2f))

Command: `nixpkgs-review pr 531730 -a fastfetch.minimal`
Commit: [`730d82700790b92a1f1401ae6b79c5dbc5b57084`](https://github.com/NixOS/nixpkgs/commit/730d82700790b92a1f1401ae6b79c5dbc5b57084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/730d82700790b92a1f1401ae6b79c5dbc5b57084..pull/531730/head))
Merge: [`8e444e64b9bf7272b084a6453e6aebcb1d470084`](https://github.com/NixOS/nixpkgs/commit/8e444e64b9bf7272b084a6453e6aebcb1d470084)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27507275596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6hbrv6pcdl3jkscgqdd5dpnj6rz9q3bn-fastfetch-2.64.2-man \
  /nix/store/dkihi4f619xba5pfgn1iwgv7bkv8zn4b-fastfetch-2.64.2 \
  /nix/store/w7lvk6dn2p3z358mqhhc2386nvmj6qhq-fastfetch-2.64.2-man \
  /nix/store/jm41a9x73208s7hfxjlbxzfr67cbg8gz-fastfetch-2.64.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jvcdjsmf9jdrwfs2ficv2agxwbp7z41r-fastfetch-2.64.2 \
  /nix/store/bsswqj7dlbf1y2nk75bk7hnmk683hs7s-fastfetch-2.64.2 \
  /nix/store/pdmg6llk8wmw5k6v3aici460acnbbvzb-fastfetch-2.64.2-man \
  /nix/store/a09h8qr39iryn9w1a0yx6ik6j78mjnmp-fastfetch-2.64.2-man
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- fastfetch
- fastfetch.minimal

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- fastfetch
- fastfetch.minimal
