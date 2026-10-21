From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.casaconfig: 1.5.0 -> 1.5.2
Date: Wed, 21 Oct 2026 11:48:57 +0000
Message-ID: <569619.c6315166810@nixpkgs.nixlore.dev>
In-Reply-To: <569619@nixpkgs.nixlore.dev>
References: <569619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569619#issuecomment-6315166810
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569619`
Commit: [`b697a42115d66934d7b9eccc48a9af7fb3c33285`](https://github.com/NixOS/nixpkgs/commit/b697a42115d66934d7b9eccc48a9af7fb3c33285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b697a42115d66934d7b9eccc48a9af7fb3c33285..pull/569619/head))
Merge: [`ea91625d0bceec085f6675a7eb8b04d76a9c9e74`](https://github.com/NixOS/nixpkgs/commit/ea91625d0bceec085f6675a7eb8b04d76a9c9e74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39594064434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdg0f1nqiq4rbxs1ldpcsszq9afzjbiq-python3.14-casaconfig-1.5.2-dist \
  /nix/store/8z1m5pym03h0mf7ga8m1nqjriv6csxz0-python3.13-casaconfig-1.5.2-dist \
  /nix/store/zqrqymgkvwvqmkiw6qk8y8m736lspsfh-python3.14-casaconfig-1.5.2 \
  /nix/store/5sy2v02bld9p2vk1b8xwbhlfbmnh00dy-python3.13-casaconfig-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3blh6rl8nmrkcair110yzlhh8lr0spb-python3.14-casaconfig-1.5.2 \
  /nix/store/w1gca999zdd8qzzgi4ms57sk8k65mxcg-python3.13-casaconfig-1.5.2 \
  /nix/store/jv6zknqs63w8qm0lbk66ylq6cjdna1yn-python3.14-casaconfig-1.5.2-dist \
  /nix/store/2rzqzi7i627qsfvzqd91b7c75kf6nxz9-python3.13-casaconfig-1.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klngl3pdnx7fblgi8hh15nqv3gqzx946-python3.13-casaconfig-1.5.2-dist \
  /nix/store/wh7s0hpybg441qqjlwjwv8y9pbhv0ddw-python3.14-casaconfig-1.5.2 \
  /nix/store/a73jz1np2fdgdzl9q1p859sgzjiyg7iy-python3.13-casaconfig-1.5.2 \
  /nix/store/41b1ifcx3cfkqpp53nx47ymc2raf364n-python3.14-casaconfig-1.5.2-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.casatools
- python314Packages.casatools
- python314Packages.casatasks
- python313Packages.casatasks

  :white_check_mark: 2 packages built:

- python313Packages.casaconfig
- python314Packages.casaconfig

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.casatools
- python314Packages.casatools
- python314Packages.casatasks
- python313Packages.casatasks

  :white_check_mark: 2 packages built:

- python313Packages.casaconfig
- python314Packages.casaconfig

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 2 packages built:

- python313Packages.casaconfig
- python314Packages.casaconfig
