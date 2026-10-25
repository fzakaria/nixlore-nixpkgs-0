From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oca-port: 0.22 -> 0.24
Date: Sun, 25 Oct 2026 08:51:07 +0000
Message-ID: <578317.c6395605621@nixpkgs.nixlore.dev>
In-Reply-To: <578317@nixpkgs.nixlore.dev>
References: <578317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578317#issuecomment-6395605621
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578317`
Commit: [`ee749b05a7d70c01a18accb3df4d4d3c2609c28f`](https://github.com/NixOS/nixpkgs/commit/ee749b05a7d70c01a18accb3df4d4d3c2609c28f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee749b05a7d70c01a18accb3df4d4d3c2609c28f..pull/578317/head))
Merge: [`90e36d3d0051966bdd64d0a827aa12ceaedbd47b`](https://github.com/NixOS/nixpkgs/commit/90e36d3d0051966bdd64d0a827aa12ceaedbd47b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177587311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbix8jm7ba4qfcxl36nqrwa0q4grxmiy-python3.14-oca-port-0.24-dist \
  /nix/store/0ywfvj7jdh0s5jl799apwg8qd19y4ki7-python3.13-oca-port-0.24 \
  /nix/store/yj0wrcd7xbwl7sfzn8fj5va2cnr8bfss-python3.14-oca-port-0.24 \
  /nix/store/l3k57dwcwhg5af3x32iq8amwya235lby-python3.13-oca-port-0.24-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bn97njc0sx3vh3gm78vrn7cv1bcmm0ra-python3.14-oca-port-0.24-dist \
  /nix/store/psw4x6gx3jkc274c7i9jn6b55xabi2kc-python3.14-oca-port-0.24 \
  /nix/store/d03hq4v8gbkc63wl1r5h4wwc7jvl84dr-python3.13-oca-port-0.24-dist \
  /nix/store/shdfrpygj0q827kzhxwf05qv0q11arhj-python3.13-oca-port-0.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vww3bqhyisil83970w6xfsmni0h8sil9-python3.14-oca-port-0.24 \
  /nix/store/9j5kfkz2x6avw4iagy1xng36ya2bh37r-python3.14-oca-port-0.24-dist \
  /nix/store/vaib36zj32c3w1kr5vbphmkkbsp8rg1y-python3.13-oca-port-0.24-dist \
  /nix/store/9w08sl41kg9knjl1rz08wpazs5jxgncd-python3.13-oca-port-0.24
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.oca-port
- python314Packages.oca-port

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.oca-port
- python314Packages.oca-port

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.oca-port
- python314Packages.oca-port
