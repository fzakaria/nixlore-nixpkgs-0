From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airgradient: 0.10.0 -> 0.11.0
Date: Wed, 11 Nov 2026 10:35:13 +0000
Message-ID: <586574.c6793530857@nixpkgs.nixlore.dev>
In-Reply-To: <586574@nixpkgs.nixlore.dev>
References: <586574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586574#issuecomment-6793530857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586574`
Commit: [`90e0f3fa6fb9724cc0750bd8abd62d4f8f1fd94c`](https://github.com/NixOS/nixpkgs/commit/90e0f3fa6fb9724cc0750bd8abd62d4f8f1fd94c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90e0f3fa6fb9724cc0750bd8abd62d4f8f1fd94c..pull/586574/head))
Merge: [`ee14586aa559a225791045e4e8d56fa60cc0301c`](https://github.com/NixOS/nixpkgs/commit/ee14586aa559a225791045e4e8d56fa60cc0301c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003914652/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jci832kamhwfxiwmivnkmv2h71zfa94-python3.14-airgradient-0.11.0 \
  /nix/store/kjkjyqnbd6lx3qygblgcshpmcbzwpq61-python3.14-airgradient-0.11.0-dist \
  /nix/store/kwx6ak6h6m2d345wk3qcg62nv3wvqqca-python3.13-airgradient-0.11.0 \
  /nix/store/dmm3nz2k2p4sbzjrip65px85z64gg4gr-python3.13-airgradient-0.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xyc19bd3gl7j7l19knx3ivr5fd9c8959-python3.13-airgradient-0.11.0 \
  /nix/store/az7chqb9inrg96sl75hfnp4jg0nglpcc-python3.13-airgradient-0.11.0-dist \
  /nix/store/q34kqjkrnhzhrywzqmx37banwz8wp16w-python3.14-airgradient-0.11.0 \
  /nix/store/avgrhx47k9y0dyiahbm2bh4zfl72y689-python3.14-airgradient-0.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv93hzgrzx15qm55mjf8h9v27yjjcn8y-python3.14-airgradient-0.11.0-dist \
  /nix/store/f8djifwrwv107n48m62i2djbszc5x4d0-python3.13-airgradient-0.11.0-dist \
  /nix/store/3lakhbkllkv0gfxda3ld1iy35niv8ass-python3.14-airgradient-0.11.0 \
  /nix/store/7hgrgrw5p33cifcps8q8sdfb452fffl9-python3.13-airgradient-0.11.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airgradient

  :white_check_mark: 2 packages built:

- python314Packages.airgradient
- python313Packages.airgradient

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airgradient

  :white_check_mark: 2 packages built:

- python313Packages.airgradient
- python314Packages.airgradient

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.airgradient
- python314Packages.airgradient
