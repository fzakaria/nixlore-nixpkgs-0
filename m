From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] incus-ui-canonical: 0.23.1.1 -> 0.23.1.2
Date: Mon, 07 Dec 2026 12:59:55 +0000
Message-ID: <598735.c7482789493@nixpkgs.nixlore.dev>
In-Reply-To: <598735@nixpkgs.nixlore.dev>
References: <598735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598735#issuecomment-7482789493
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598735`
Commit: [`0146a91530bea1ac97a3a03935e93ec1b60b0e62`](https://github.com/NixOS/nixpkgs/commit/0146a91530bea1ac97a3a03935e93ec1b60b0e62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0146a91530bea1ac97a3a03935e93ec1b60b0e62..pull/598735/head))
Merge: [`b68ffd8a2413f7e1bcfb3b4b56e80d0d5fabadd1`](https://github.com/NixOS/nixpkgs/commit/b68ffd8a2413f7e1bcfb3b4b56e80d0d5fabadd1)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47824983971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kfjvwgn33ip98zlx9rpbdfdgm672wk54-incus-ui-canonical-0.23.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/i81r0n956srpzv96264sp2kmz1dwmaqa-incus-ui-canonical-0.23.1.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
