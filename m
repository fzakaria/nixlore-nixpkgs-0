From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: 5.8.0 -> 5.9.1
Date: Fri, 06 Nov 2026 02:30:19 +0000
Message-ID: <583493.c6675248932@nixpkgs.nixlore.dev>
In-Reply-To: <583493@nixpkgs.nixlore.dev>
References: <583493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583493#issuecomment-6675248932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583493`
Commit: [`c07a482cfb6bb22a29f684eee7a0030e3fe80acd`](https://github.com/NixOS/nixpkgs/commit/c07a482cfb6bb22a29f684eee7a0030e3fe80acd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c07a482cfb6bb22a29f684eee7a0030e3fe80acd..pull/583493/head))
Merge: [`da9ed73a84725eafaf72a577fa172c5d1d01f6d0`](https://github.com/NixOS/nixpkgs/commit/da9ed73a84725eafaf72a577fa172c5d1d01f6d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42149995466/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5a53bz7znn7pjxfixbi3nz82zb7c117-adminneo-5.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gc3k72bfi356kjwy3phg0w0vmj7k8w4-adminneo-5.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag64r48whpp2nc1v50kbjzqs0742aps5-adminneo-5.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adminneo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adminneo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- adminneo
