From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-simple-history: 3.11.0 -> 3.13.0
Date: Sat, 31 Oct 2026 14:45:49 +0000
Message-ID: <471482.c6544896173@nixpkgs.nixlore.dev>
In-Reply-To: <471482@nixpkgs.nixlore.dev>
References: <471482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471482#issuecomment-6544896173
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 471482 --eval local`
Commit: [`4e2ea5adb1150aa7b2df7c3cf64ad7a5af0e1baf`](https://github.com/NixOS/nixpkgs/commit/4e2ea5adb1150aa7b2df7c3cf64ad7a5af0e1baf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e2ea5adb1150aa7b2df7c3cf64ad7a5af0e1baf..pull/471482/head))
Merge: [`088a94b8be44193147df352f273a2f7085bbea7a`](https://github.com/NixOS/nixpkgs/commit/088a94b8be44193147df352f273a2f7085bbea7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41209992187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xhjjw08c7kr6z9z6gb2df9pxzkvjhfc1-python3.13-django-simple-history-3.13.0-dist \
  /nix/store/7zk56ac2g1nlkx2km8rj0kwxmir75zb1-python3.14-django-simple-history-3.13.0 \
  /nix/store/7m7yf3jbsmdh3g0shny35dp0h7dmsq7p-python3.13-django-simple-history-3.13.0 \
  /nix/store/3xrb2n49dl6khcip54xl21ngaxd8fwfp-python3.14-django-simple-history-3.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hswwjwr9fwx1gli7jz2g819qlhkzx7pl-python3.14-django-simple-history-3.13.0-dist \
  /nix/store/ipjk93zcxswki515rg0dkfq1h5nyc3c7-python3.14-django-simple-history-3.13.0 \
  /nix/store/llxbwrxyvv5yzh325ikhszn5rffmvswj-python3.13-django-simple-history-3.13.0 \
  /nix/store/hjyknwyamibbjkis74nxcaazjxdpigjp-python3.13-django-simple-history-3.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ga3b1gxhxypa1j6h5ph41zmxh4cf125-python3.13-django-simple-history-3.13.0-dist \
  /nix/store/ns3bvx59mgjpakkr4fqddd0wbi6b7svq-python3.13-django-simple-history-3.13.0 \
  /nix/store/1iyr9rc2kkksd3qbzx5x47b706p82fcq-python3.14-django-simple-history-3.13.0-dist \
  /nix/store/3xbn0iqb1hk7ajchx3c248prlw1d4b4f-python3.14-django-simple-history-3.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-simple-history
- python313Packages.django-simple-history

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-simple-history
- python314Packages.django-simple-history

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-simple-history
- python314Packages.django-simple-history
