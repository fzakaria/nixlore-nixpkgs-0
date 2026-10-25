From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cantools: 41.4.3 -> 45.1.0
Date: Sun, 25 Oct 2026 05:00:10 +0000
Message-ID: <526845.c6393689701@nixpkgs.nixlore.dev>
In-Reply-To: <526845@nixpkgs.nixlore.dev>
References: <526845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526845#issuecomment-6393689701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 526845`
Commit: [`1a5a84f504aa8b1ceb79feddb6206c09769e506b`](https://github.com/NixOS/nixpkgs/commit/1a5a84f504aa8b1ceb79feddb6206c09769e506b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a5a84f504aa8b1ceb79feddb6206c09769e506b..pull/526845/head))
Merge: [`0d3a3cc8158ffe7969a966b5dfd2a1e930194362`](https://github.com/NixOS/nixpkgs/commit/0d3a3cc8158ffe7969a966b5dfd2a1e930194362)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40163752361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rj48g7wycwvnvrln1nx5jmkzpd077l7g-python3.13-cantools-45.1.0-dist \
  /nix/store/2qbzykpj0brc03rpsxbrj7nh5maspf0n-python3.14-cantools-45.1.0 \
  /nix/store/p01ka5675wk4giqpljdf68z45i5vz92i-python3.14-cantools-45.1.0-dist \
  /nix/store/j0l5adi2ashc20kipc00imjqsfz7cqqb-python3.13-cantools-45.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbfx89qg9n4sl4qpnqhsi5zf8q85xxki-python3.13-cantools-45.1.0 \
  /nix/store/8wnl2hmszvcgvwsdxc5k6nrc74jp9i66-python3.13-cantools-45.1.0-dist \
  /nix/store/62p40qkhzilnjqpz7a43xpz889bg96yd-python3.14-cantools-45.1.0-dist \
  /nix/store/mlk7x74s3s20vykxwxh3chr6ajl9plnk-python3.14-cantools-45.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.cantools
- python313Packages.cantools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.cantools
- python314Packages.cantools
