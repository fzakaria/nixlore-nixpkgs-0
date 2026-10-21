From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyathena: 3.36.0 -> 3.37.0
Date: Wed, 21 Oct 2026 11:57:33 +0000
Message-ID: <569537.c6315323894@nixpkgs.nixlore.dev>
In-Reply-To: <569537@nixpkgs.nixlore.dev>
References: <569537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569537#issuecomment-6315323894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569537`
Commit: [`81317bcb5fa639d8002d5d97b9c47cf92949c697`](https://github.com/NixOS/nixpkgs/commit/81317bcb5fa639d8002d5d97b9c47cf92949c697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81317bcb5fa639d8002d5d97b9c47cf92949c697..pull/569537/head))
Merge: [`43d385df138989e92f73275427cbae99e471af2d`](https://github.com/NixOS/nixpkgs/commit/43d385df138989e92f73275427cbae99e471af2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39595263403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h8mw1xaj8xsaa250xrd920q188ww114-python3.14-pyathena-3.37.0-dist \
  /nix/store/vi2b6d8chjkxs3ias35zb59n8dhw41qk-python3.14-pyathena-3.37.0 \
  /nix/store/nkngr7jv2j3sy0c5d0bpnis5vq95hdkz-python3.13-pyathena-3.37.0-dist \
  /nix/store/19q5qhf0njqyfv2jw61cvkrkmj56x2vx-python3.13-pyathena-3.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs21m3prw616l97w3k5vxadjzss2lz9l-python3.13-pyathena-3.37.0 \
  /nix/store/vizjnck4mv0ca4hbqhpnr2z0vfndl06d-python3.14-pyathena-3.37.0-dist \
  /nix/store/iqmbmspmq0n117p8z9v8x3z612r8fygc-python3.14-pyathena-3.37.0 \
  /nix/store/ymmk09z03gn0myb4rz56n2l87sj0isag-python3.13-pyathena-3.37.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8274zda9dp65xjw9abba77djyp0z9sq-python3.13-pyathena-3.37.0 \
  /nix/store/9i4q5979dlwz2v0an0bx5ml09hl734vk-python3.14-pyathena-3.37.0-dist \
  /nix/store/wrwjy32jsqacs3bfivznf97wpn0zbs3n-python3.13-pyathena-3.37.0-dist \
  /nix/store/n7lb3rbd9xp3j9p11h1rbrrqaaai5rlr-python3.14-pyathena-3.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyathena
- python313Packages.pyathena

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyathena
- python313Packages.pyathena

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyathena
- python314Packages.pyathena
