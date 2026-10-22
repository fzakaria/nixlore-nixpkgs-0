From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistral-common: 1.11.7 -> 1.12.0
Date: Thu, 22 Oct 2026 07:21:32 +0000
Message-ID: <565997.c6335147743@nixpkgs.nixlore.dev>
In-Reply-To: <565997@nixpkgs.nixlore.dev>
References: <565997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565997#issuecomment-6335147743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 565997`
Commit: [`61c936bbc601971a295a149341dd286e9128272f`](https://github.com/NixOS/nixpkgs/commit/61c936bbc601971a295a149341dd286e9128272f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61c936bbc601971a295a149341dd286e9128272f..pull/565997/head))
Merge: [`7c0500e59dcb3497502e6bfa239c0e2d0ff43301`](https://github.com/NixOS/nixpkgs/commit/7c0500e59dcb3497502e6bfa239c0e2d0ff43301)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39722393909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j9a8kiml5wj2xfxppciadsdlvqda3k7-python3.14-mistral-common-1.12.0 \
  /nix/store/piqd5sl4ca15gs64pb6g9qp1z2n6b2fh-python3.13-vllm-0.29.0 \
  /nix/store/23anhx988q6kv9whrv75rww81cvycsf5-python3.13-vllm-0.29.0-dist \
  /nix/store/nx4rcpx7a8qn6hi2lx1i22i3gs4h2cpp-python3.14-mistral-common-1.12.0-dist \
  /nix/store/gw7m2377jhgbggkj5ha8v744nb5jx391-python3.13-vllm-0.29.0 \
  /nix/store/5bdfm19634a36asb24lzlc6k6ay1r0dx-python3.13-vllm-0.29.0-dist \
  /nix/store/x77za18xaviczyg47sxc910mp9y8g682-python3.13-mistral-common-1.12.0 \
  /nix/store/wv0hqsgi9vffc9libaxwzrw4r2icwvik-python3.13-mistral-common-1.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwmm905n1lrylnbjy8rzdyv3wlwx47g1-python3.13-mistral-common-1.12.0-dist \
  /nix/store/ib320x18psmf36agiids43i19rj6m48i-python3.14-mistral-common-1.12.0 \
  /nix/store/gy0ihgw85f7qgzn0hxflzhqq30bfcznz-python3.13-mistral-common-1.12.0 \
  /nix/store/fkyrq7fn3xxiq3iyiq6g0xxkspdggbcx-python3.14-mistral-common-1.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bb8pl20c57ydrq33x4dr6jxnlnj67dj2-python3.14-mistral-common-1.12.0-dist \
  /nix/store/3zs08j841ynr2pjwz3z5gi1j351dg722-python3.14-mistral-common-1.12.0 \
  /nix/store/zf6ii6ljmz36myzrbbp744zizzg40kbq-python3.13-mistral-common-1.12.0 \
  /nix/store/k0sifa1yxbr9mhl2qq9a747bi0y1608l-python3.13-mistral-common-1.12.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl

  :white_check_mark: 4 packages built:

- python313Packages.mistral-common
- python313Packages.vllm
- vllm
- python314Packages.mistral-common

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.mistral-common
- python313Packages.mistral-common

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mistral-common
- python314Packages.mistral-common
