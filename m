From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssmsh: 1.4.9 -> 2.1.0
Date: Wed, 11 Nov 2026 13:37:31 +0000
Message-ID: <585554.c6797327213@nixpkgs.nixlore.dev>
In-Reply-To: <585554@nixpkgs.nixlore.dev>
References: <585554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585554#issuecomment-6797327213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585554`
Commit: [`fcf918d9eb21374c2cea22ca0635393dd5ea7d43`](https://github.com/NixOS/nixpkgs/commit/fcf918d9eb21374c2cea22ca0635393dd5ea7d43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcf918d9eb21374c2cea22ca0635393dd5ea7d43..pull/585554/head))
Merge: [`f10cc29bdfdbb51d5e9e5458f18a6bc321567ce8`](https://github.com/NixOS/nixpkgs/commit/f10cc29bdfdbb51d5e9e5458f18a6bc321567ce8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43025796077/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1g2dd43fgwl3vzlrbp800ypqrf4ysf2h-ssmsh-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/673g81cyn1vnr3frw1s00x9y75xz4gxs-ssmsh-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fkydbqwz2gzgfns5bw6n7p4y3yb5qxn8-ssmsh-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssmsh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssmsh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ssmsh
