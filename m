From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuma-experimental: 2.14.5 -> 3.0.1
Date: Mon, 26 Oct 2026 04:32:32 +0000
Message-ID: <573751.c6408289342@nixpkgs.nixlore.dev>
In-Reply-To: <573751@nixpkgs.nixlore.dev>
References: <573751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573751#issuecomment-6408289342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573751`
Commit: [`2d20c22b9d8be2ff3f3aea1b8a31cd0ea78b8291`](https://github.com/NixOS/nixpkgs/commit/2d20c22b9d8be2ff3f3aea1b8a31cd0ea78b8291) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d20c22b9d8be2ff3f3aea1b8a31cd0ea78b8291..pull/573751/head))
Merge: [`c7e34d902116cac3de6cddc715a26fe78351f430`](https://github.com/NixOS/nixpkgs/commit/c7e34d902116cac3de6cddc715a26fe78351f430)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40268431866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qpsswmy8ihlnf9qgg52an3dv03vj2nhb-kuma-3.0.0 \
  /nix/store/4z2yv0jfvq8zl79dxv64z2pkkzllw2m8-kumactl-3.0.0 \
  /nix/store/ag3lxw1fhz8mfdcavkvn8gnr4r6lm4a4-kuma-experimental-3.0.0 \
  /nix/store/9icn3h08z1vai0j22kr0zhsh97mlx8qg-kuma-dp-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5j7lg70kdlz8jplb8a9w80m8fv3dkk0z-kumactl-3.0.0 \
  /nix/store/wrqdzdc5gi2nwkhavgmbmq8ll4963kzg-kuma-experimental-3.0.0 \
  /nix/store/pxrg9y6zz5cr9mvff8n4d5850j8dsrrr-kuma-dp-3.0.0 \
  /nix/store/9iwj7v4ps4wavj81gny1hgk278cbwd1n-kuma-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xn43f9hp4bgxiy7s90qlq34d2cn4nl3j-kuma-dp-3.0.0 \
  /nix/store/021sivcvsg0xqjg39x5sc04rgriscxrf-kumactl-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kuma
- kuma-experimental
- kumactl (kuma-cp)
- kuma-dp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kuma-cp (kumactl)
- kuma-experimental
- kuma-dp
- kuma

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 2 packages built:

- kuma-cp (kumactl)
- kuma-dp
