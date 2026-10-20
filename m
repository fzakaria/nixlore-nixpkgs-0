From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pudb: 2025.1.5 -> 2026.1
Date: Tue, 20 Oct 2026 01:41:06 +0000
Message-ID: <575202.c6281329014@nixpkgs.nixlore.dev>
In-Reply-To: <575202@nixpkgs.nixlore.dev>
References: <575202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575202#issuecomment-6281329014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575202`
Commit: [`d79f4ed5a424505ca0326464a872ac10bc1f1098`](https://github.com/NixOS/nixpkgs/commit/d79f4ed5a424505ca0326464a872ac10bc1f1098) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d79f4ed5a424505ca0326464a872ac10bc1f1098..pull/575202/head))
Merge: [`617dba0ffc0b477b1ea73b4597f8a556567a5211`](https://github.com/NixOS/nixpkgs/commit/617dba0ffc0b477b1ea73b4597f8a556567a5211)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39354264727/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lhjdsyncg5vzvnqpccfnq5kby2qg1shy-scriv-1.7.0-dist \
  /nix/store/l0glk9drlphw3m0f6szg4smpy6k7y1b0-python3.13-pudb-2026.1-dist \
  /nix/store/y4dc5phka0mmw4p7x3v7pqq9yfb930ga-python3.14-pudb-2026.1 \
  /nix/store/x2115a33gds02a2yb4wlca1dyyx3ly15-scriv-1.7.0 \
  /nix/store/20v8z6qgik6d1h2jngg68zddhjvjfjkm-python3.14-pudb-2026.1-dist \
  /nix/store/z7c9jhlygxjfw1sqh35ifb17qpx7p55j-python3.13-pudb-2026.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyghmi7m3rsandqwh999j1wjphfnf0yr-python3.14-pudb-2026.1 \
  /nix/store/mbnqp9vi6bcx9dnp7jnkzrmr8jfyamd3-python3.13-pudb-2026.1-dist \
  /nix/store/sgda20y67sicblaza9f1pdk8rg86mj5b-python3.14-pudb-2026.1-dist \
  /nix/store/kxl3xw1xkzbcxj7ga3aigxn1cb3nryjc-python3.13-pudb-2026.1 \
  /nix/store/b4jilg3v1r9kaf64il06nyl1n0zgmx45-scriv-1.7.0 \
  /nix/store/6nvjf56xf790mjbm7rjydzsgracmgbwp-scriv-1.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwjlg9kgsmv5sgc7qlih5g4m50ls6fgz-python3.13-pudb-2026.1 \
  /nix/store/hr0r798csnmw6yw2wz65i2wbkmx4ggdq-scriv-1.7.0-dist \
  /nix/store/x136zps5ba98fy8mira7bq86fcm3mnjd-python3.13-pudb-2026.1-dist \
  /nix/store/acfqj416c4f94v8pdbm0pf7bmgrh61sp-python3.14-pudb-2026.1 \
  /nix/store/3dbdm5g29pqqhk9v2s8x30ylpvs3shx5-python3.14-pudb-2026.1-dist \
  /nix/store/nsck4iggh09ccwmj314ir55j2xg049mr-scriv-1.7.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.recline
- python313Packages.recline

  :white_check_mark: 3 packages built:

- python314Packages.pudb
- python313Packages.pudb
- scriv

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.recline
- python314Packages.recline

  :white_check_mark: 3 packages built:

- python313Packages.pudb
- python314Packages.pudb
- scriv

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.recline
- python314Packages.recline

  :white_check_mark: 3 packages built:

- python313Packages.pudb
- python314Packages.pudb
- scriv
