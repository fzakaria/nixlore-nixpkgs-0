From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu,qemu-python-utils: fix build
Date: Sat, 06 Jun 2026 14:24:47 +0000
Message-ID: <528803.c4639181451@nixpkgs.nixlore.dev>
In-Reply-To: <528803@nixpkgs.nixlore.dev>
References: <528803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528803#issuecomment-4639181451
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528803`
Commit: [`54f1d62c3403c770c286bed8c234aa9440b8fbf1`](https://github.com/NixOS/nixpkgs/commit/54f1d62c3403c770c286bed8c234aa9440b8fbf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54f1d62c3403c770c286bed8c234aa9440b8fbf1..pull/528803/head))
Merge: [`abfe00fa73a309fc058ffe4f212c80a54211e147`](https://github.com/NixOS/nixpkgs/commit/abfe00fa73a309fc058ffe4f212c80a54211e147)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27064294940

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528803-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gjnc55grh25jn6r08xby83c83ak9p4lz-python3.13-qemu-0.6.1.0a1 \
  /nix/store/41ns6q95zykghkf7njlvdinl7y28hxcs-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/0s7nyc0ixhxhbwl7y9jpq1j4rprlihak-python3.14-qemu-0.6.1.0a1 \
  /nix/store/8lr8g25ckqx7ymys8159j6f5li5ivkwd-python3.14-qemu-0.6.1.0a1-dist \
  /nix/store/9d93zs3sq56m267pkm7my2wn82ajqvcn-python3.13-qemu-0.6.1.0a1 \
  /nix/store/w6x7b7ffs70n5qmrw99idprp3wxcba1y-python3.13-qemu-0.6.1.0a1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528803-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ssr1xifslmjdrcg2ib7r8vnnziqyw4ji-python3.13-qemu-0.6.1.0a1 \
  /nix/store/76aj1qazbfb4vfiwsrryi5mi6xxb5m87-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/i1v3f38gaa6x8fbz3gpqvv5r3irx8kn5-python3.14-qemu-0.6.1.0a1 \
  /nix/store/4ndrk5nxrnb0xz67349m4jg0h98yplmb-python3.14-qemu-0.6.1.0a1-dist \
  /nix/store/4hvca4awpvl6zs4qmmmmj70q3lln5khs-python3.13-qemu-0.6.1.0a1 \
  /nix/store/qsqrnq85bx74bg7ysjr80j66xn55vywd-python3.13-qemu-0.6.1.0a1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528803-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hxa9i7c5bc3bginfqx1f9fp9yld2dqhy-python3.13-qemu-0.6.1.0a1 \
  /nix/store/pa769cb5l1zk46dwgwp4wpv0nqardjf1-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/mzfm9jxwl04biy73vrvzq304d75b186w-python3.14-qemu-0.6.1.0a1 \
  /nix/store/mjixa5q5i1v2m7j8vphf5l2r08g02h86-python3.14-qemu-0.6.1.0a1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528803-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xiqrsin473ixsmjxvbzg0p80k2rcqsff-python3.13-qemu-0.6.1.0a1 \
  /nix/store/605ra0a2j99ws6l6wi3k47v13cpm0siz-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/d9vhiwxlvzcz213whm1fak2yvb5kpipk-python3.14-qemu-0.6.1.0a1 \
  /nix/store/za233jkyz3p83kbibviya88kjsawircn-python3.14-qemu-0.6.1.0a1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.qemu
- python314Packages.qemu
- qemu-python-utils

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.qemu
- python314Packages.qemu
- qemu-python-utils

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qemu-python-utils

  :white_check_mark: 2 packages built:

- python313Packages.qemu
- python314Packages.qemu

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qemu-python-utils

  :white_check_mark: 2 packages built:

- python313Packages.qemu
- python314Packages.qemu
