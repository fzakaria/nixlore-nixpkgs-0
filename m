From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-cpp: 3.2.2 -> 3.2.3
Date: Wed, 18 Nov 2026 18:36:29 +0000
Message-ID: <589618.c6987949739@nixpkgs.nixlore.dev>
In-Reply-To: <589618@nixpkgs.nixlore.dev>
References: <589618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589618#issuecomment-6987949739
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589618`
Commit: [`583f0eb41d6c2525737e3bf0364180aaff761c82`](https://github.com/NixOS/nixpkgs/commit/583f0eb41d6c2525737e3bf0364180aaff761c82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/583f0eb41d6c2525737e3bf0364180aaff761c82..pull/589618/head))
Merge: [`8514318ca8247879a6d3fbb4fdb35d8e7e7182a9`](https://github.com/NixOS/nixpkgs/commit/8514318ca8247879a6d3fbb4fdb35d8e7e7182a9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44371109450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/840dy1irc2yxsgvan6qp6vihkdwka2c8-net-cpp-3.2.3-dev \
  /nix/store/pssbjjvbbpx71c5hfwmghxbm762y6hii-net-cpp-3.2.3 \
  /nix/store/r5x4djqh2r4v7qmxd2p03smcpy3l0m0k-net-cpp-3.2.3-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wb8vj3ndvqghd2j69vbc00bizwdp23k-net-cpp-3.2.3 \
  /nix/store/ry1qj770f50i54m2rw881d3kkgiw5l89-net-cpp-3.2.3-dev \
  /nix/store/9zgka4g74l8srizn56r9s9ms6yxxsm4m-net-cpp-3.2.3-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- net-cpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- net-cpp
