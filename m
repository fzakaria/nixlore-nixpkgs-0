From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipsw: 3.1.736 -> 3.1.745
Date: Thu, 12 Nov 2026 18:58:26 +0000
Message-ID: <586833.c6833036864@nixpkgs.nixlore.dev>
In-Reply-To: <586833@nixpkgs.nixlore.dev>
References: <586833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586833#issuecomment-6833036864
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586833`
Commit: [`460200bb623ac0b4415d9df5d99a5ce01daa3065`](https://github.com/NixOS/nixpkgs/commit/460200bb623ac0b4415d9df5d99a5ce01daa3065) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/460200bb623ac0b4415d9df5d99a5ce01daa3065..pull/586833/head))
Merge: [`c06f83568518df9b153ee6e83ea84b44de03c349`](https://github.com/NixOS/nixpkgs/commit/c06f83568518df9b153ee6e83ea84b44de03c349)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43279348925/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qngzy1wymc1vbi27licy0y3rfcf9yrh8-ipsw-3.1.745
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yph9dssj01ld36dfc6bldsrljb9xxr7b-ipsw-3.1.745
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7pqf12di5miyizdz936bfqmc3fcparwy-ipsw-3.1.745
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipsw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipsw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ipsw
