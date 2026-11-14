From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kftray: add aws-lc, libgit2 and sqlite to fix build
Date: Sat, 14 Nov 2026 12:54:02 +0000
Message-ID: <588100.c6877549259@nixpkgs.nixlore.dev>
In-Reply-To: <588100@nixpkgs.nixlore.dev>
References: <588100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588100#issuecomment-6877549259
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588100`
Commit: [`e3da8fddcbaf8f1da0b55a38b2f365e458510546`](https://github.com/NixOS/nixpkgs/commit/e3da8fddcbaf8f1da0b55a38b2f365e458510546) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3da8fddcbaf8f1da0b55a38b2f365e458510546..pull/588100/head))
Merge: [`abbb197d1b058476929c7789291f042247cb35d9`](https://github.com/NixOS/nixpkgs/commit/abbb197d1b058476929c7789291f042247cb35d9)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43594577679/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hc4mlrsplqqzn8cgdb5n8w50a28pba2l-kftray-0.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/pppvps3wb9i1rwwgsj3pffyrp63839hf-kftray-0.29.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kftray

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kftray

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
