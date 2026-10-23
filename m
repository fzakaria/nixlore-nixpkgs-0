From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.15.4 -> 1.16.1
Date: Fri, 23 Oct 2026 18:26:28 +0000
Message-ID: <545258.c6371909885@nixpkgs.nixlore.dev>
In-Reply-To: <545258@nixpkgs.nixlore.dev>
References: <545258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545258#issuecomment-6371909885
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 545258`
Commit: [`90c21a89a8b1105651dfc95553c9891b5ecf1b70`](https://github.com/NixOS/nixpkgs/commit/90c21a89a8b1105651dfc95553c9891b5ecf1b70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90c21a89a8b1105651dfc95553c9891b5ecf1b70..pull/545258/head))
Merge: [`d460ceab40b68a98b41e22b12da48115cf83f208`](https://github.com/NixOS/nixpkgs/commit/d460ceab40b68a98b41e22b12da48115cf83f208)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40001778752/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83sx834ldsn40lbm67d7i8s8avpp1i8i-packer-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/raqviqnivwnzidzvbi539qxlhygk4n8n-packer-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0a7m8gag83mgxyya13mkkybzvj5isxv-packer-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- packer
