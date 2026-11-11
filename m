From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-compose-parser: 1.0.0 -> 1.1.0
Date: Wed, 11 Nov 2026 10:43:18 +0000
Message-ID: <586580.c6793688006@nixpkgs.nixlore.dev>
In-Reply-To: <586580@nixpkgs.nixlore.dev>
References: <586580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586580#issuecomment-6793688006
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586580`
Commit: [`5bba3448345a4912dd30b065e834ac2f039aaa88`](https://github.com/NixOS/nixpkgs/commit/5bba3448345a4912dd30b065e834ac2f039aaa88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bba3448345a4912dd30b065e834ac2f039aaa88..pull/586580/head))
Merge: [`1cae5f628379a7f0ea3e598fe3cea6363f216ab8`](https://github.com/NixOS/nixpkgs/commit/1cae5f628379a7f0ea3e598fe3cea6363f216ab8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003813295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2ghpfjqw1da5ddi0appzh7pw3nfgm2d-balena-cli-25.2.9 \
  /nix/store/29ai97n37cx4pmca76h986hjp3p24zqf-balena-compose-parser-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zz57502lcq45aara9k3an2ad5vln3cvf-balena-compose-parser-1.1.0 \
  /nix/store/vw134my46sfr0jdyrif1qajgwwk5bpip-balena-cli-25.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bfsnxlwjxwx7alr1b1fnqbsvp3aqynd-balena-cli-25.2.9 \
  /nix/store/n7qnqpidgnfgapm76hc1613zk7rm3dsq-balena-compose-parser-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- balena-compose-parser
- balena-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- balena-compose-parser
- balena-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- balena-cli
- balena-compose-parser
