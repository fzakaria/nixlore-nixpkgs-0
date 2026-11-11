From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 7.6.0 -> 7.6.1
Date: Wed, 11 Nov 2026 13:31:10 +0000
Message-ID: <586707.c6797183321@nixpkgs.nixlore.dev>
In-Reply-To: <586707@nixpkgs.nixlore.dev>
References: <586707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586707#issuecomment-6797183321
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586707 --tests`
Commit: [`a79fac063406a850afb71e19b4955be08bd0fd4a`](https://github.com/NixOS/nixpkgs/commit/a79fac063406a850afb71e19b4955be08bd0fd4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a79fac063406a850afb71e19b4955be08bd0fd4a..pull/586707/head))
Merge: [`e6b32a06cd9dde87d7502fe60ba0317a0a95b40e`](https://github.com/NixOS/nixpkgs/commit/e6b32a06cd9dde87d7502fe60ba0317a0a95b40e)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43027280997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/arcfd8dnvg1pcwcwl71mg3wzmgppdx6k-matrix-hookshot-7.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/q1m4rakwg5rdqy0bwkyp0yzwv0c3kwnj-matrix-hookshot-7.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/j9dif840sh7bh9q15pmq2yaiz6vr4k03-matrix-hookshot-7.6.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- matrix-hookshot

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- matrix-hookshot

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matrix-hookshot
