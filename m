From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos: 1.52.0 -> 1.52.2
Date: Wed, 18 Nov 2026 21:47:27 +0000
Message-ID: <589526.c6992588608@nixpkgs.nixlore.dev>
In-Reply-To: <589526@nixpkgs.nixlore.dev>
References: <589526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589526#issuecomment-6992588608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589526`
Commit: [`2dd7a649100fcb0beed7a3a0c7594606d74a2106`](https://github.com/NixOS/nixpkgs/commit/2dd7a649100fcb0beed7a3a0c7594606d74a2106) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dd7a649100fcb0beed7a3a0c7594606d74a2106..pull/589526/head))
Merge: [`142c1624c57bdf3d50edfaf2c7febd7f8ade58a6`](https://github.com/NixOS/nixpkgs/commit/142c1624c57bdf3d50edfaf2c7febd7f8ade58a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44402834211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amvw455f2zbflvw7j4hdc0z699b9rq5x-typos-1.52.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6jdqsk13kg2ig5abzqfp598gpsl5plb-typos-1.52.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rhgl3cmf607h3kkp5g434jj0hw1y4r0p-typos-1.52.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- typos
