From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.63.1 -> 2.64.2
Date: Mon, 08 Jun 2026 14:59:38 +0000
Message-ID: <529553.c4650305967@nixpkgs.nixlore.dev>
In-Reply-To: <529553@nixpkgs.nixlore.dev>
References: <529553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529553#issuecomment-4650305967
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`27b90f3`](https://github.com/Defelo/nixpkgs-review-gha/commit/27b90f3209d1917e6840f7b775de5faf2ee9dd38))

Command: `nixpkgs-review pr 529553 -a fastfetch.minimal`
Commit: [`2d2cce7f4cb3314bc1f532d3de3d1c9eeab7c247`](https://github.com/NixOS/nixpkgs/commit/2d2cce7f4cb3314bc1f532d3de3d1c9eeab7c247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d2cce7f4cb3314bc1f532d3de3d1c9eeab7c247..pull/529553/head))
Merge: [`ebff539cceefe842c284c30a0f5cfb62417675bc`](https://github.com/NixOS/nixpkgs/commit/ebff539cceefe842c284c30a0f5cfb62417675bc)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27146192721

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n24s3v49ykwzn8g34i9qibxacm5p89d8-fastfetch-2.64.2-man \
  /nix/store/jm41a9x73208s7hfxjlbxzfr67cbg8gz-fastfetch-2.64.2 \
  /nix/store/f6lwxgylc8g9c1ygr8gy6prnw8l0nbnd-fastfetch-2.64.2 \
  /nix/store/6hbrv6pcdl3jkscgqdd5dpnj6rz9q3bn-fastfetch-2.64.2-man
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
  /nix/store/mnz5wi76fdid670gcrgwb2pbgw2sddw7-fastfetch-2.64.2-man \
  /nix/store/5i1xrp4921hr5y9i6zcls92nq0anbbjy-fastfetch-2.64.2 \
  /nix/store/a09h8qr39iryn9w1a0yx6ik6j78mjnmp-fastfetch-2.64.2-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qfbbfmhwxlvmqxk21nnyq3m5wcdci8jk-fastfetch-2.64.2-man \
  /nix/store/95xc4yk9ilbfi8lq7jn3vc13l8hydjv0-fastfetch-2.64.2 \
  /nix/store/j07jjblz9lc7d6k54w6w51kga9jcliyg-fastfetch-2.64.2 \
  /nix/store/gskw0hslgn6q8ah1d83kkd47ilwiy4f4-fastfetch-2.64.2-man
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

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- fastfetch
- fastfetch.minimal
