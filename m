From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbtree: 0.1.0 -> 0.1.1
Date: Sat, 15 Aug 2026 19:32:17 +0000
Message-ID: <553060.c5303880163@nixpkgs.nixlore.dev>
In-Reply-To: <553060@nixpkgs.nixlore.dev>
References: <553060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553060#issuecomment-5303880163
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on `aarch64-darwin`:
https://github.com/user-attachments/assets/1529d097-59ee-42d4-b488-d575e3c6ab7e

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553060`
Commit: [`f051f5766d44d3a7d5e80dafdf1621df7777db9c`](https://github.com/NixOS/nixpkgs/commit/f051f5766d44d3a7d5e80dafdf1621df7777db9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f051f5766d44d3a7d5e80dafdf1621df7777db9c..pull/553060/head))
Merge: [`f6218559233205e6135688126729524838365bee`](https://github.com/NixOS/nixpkgs/commit/f6218559233205e6135688126729524838365bee)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/31903965302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/a9w5zjf273xqaqkw1ldj3w8lj1n7slq6-usbtree-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bdgv9jarvr1n8r65bhrwkv8dkfvcsd51-usbtree-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/xjxy4sagwp87cigmr590f0mq8m9i09bp-usbtree-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- usbtree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- usbtree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- usbtree
