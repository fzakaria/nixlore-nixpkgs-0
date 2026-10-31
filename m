From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask-gateway: 2025.4.0 -> 2026.3.0
Date: Sat, 31 Oct 2026 08:30:58 +0000
Message-ID: <506248.c6541174946@nixpkgs.nixlore.dev>
In-Reply-To: <506248@nixpkgs.nixlore.dev>
References: <506248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506248#issuecomment-6541174946
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 506248 --eval local`
Commit: [`b278b2d847efd6f78fa635a4bc108bae4896bc9c`](https://github.com/NixOS/nixpkgs/commit/b278b2d847efd6f78fa635a4bc108bae4896bc9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b278b2d847efd6f78fa635a4bc108bae4896bc9c..pull/506248/head))
Merge: [`9f223b32e322abf5a69244b93bf06e6a0c4c2e81`](https://github.com/NixOS/nixpkgs/commit/9f223b32e322abf5a69244b93bf06e6a0c4c2e81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41182668286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gs327xbgzp0qzgb1zxz8xwv0xiqzf2z-python3.13-dask-gateway-2026.3.0-dist \
  /nix/store/mdiqpm731bmcyyfcgha238bkh3ps508v-python3.14-dask-gateway-2026.3.0 \
  /nix/store/rq656cfcsc3xzm1z292k5aagq3brwf2y-python3.14-dask-gateway-2026.3.0-dist \
  /nix/store/pbz7cgnw98vkdz66zfcx6xv7x94ji6sr-python3.13-dask-gateway-2026.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b3hriff1y45md9y3r60n84kpi0h88a2s-python3.14-dask-gateway-2026.3.0-dist \
  /nix/store/qyrp36jppwwx7796667mxaaz033pqr6n-python3.13-dask-gateway-2026.3.0-dist \
  /nix/store/f9d0rfkk5b6r2z0lhgwdjwqrnr083yi1-python3.13-dask-gateway-2026.3.0 \
  /nix/store/xsxaikgxbnfgrxhmbf3sasja1pjzf3af-python3.14-dask-gateway-2026.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcrdd8xgrxf1f5gqaimhd57jicl1714z-python3.14-dask-gateway-2026.3.0 \
  /nix/store/qlv81lr0xgdm4kj6czv89hvap9h1n3wf-python3.13-dask-gateway-2026.3.0-dist \
  /nix/store/nh1x1vq0npkd6jxymclp6m9lhqd0s5mc-python3.13-dask-gateway-2026.3.0 \
  /nix/store/cc23q5swggz3h2rzn3vhhcf00pp1bq58-python3.14-dask-gateway-2026.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.dask-gateway
- python313Packages.dask-gateway

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.dask-gateway
- python313Packages.dask-gateway

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.dask-gateway
- python314Packages.dask-gateway
