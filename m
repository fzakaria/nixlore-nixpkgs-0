From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: add aws-lc and zstd to fix build
Date: Sat, 14 Nov 2026 10:43:55 +0000
Message-ID: <587736.c6876093740@nixpkgs.nixlore.dev>
In-Reply-To: <587736@nixpkgs.nixlore.dev>
References: <587736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587736#issuecomment-6876093740
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 587736`
Commit: [`e49c3aa97e434014c1a1014a99cc519bd37c75b6`](https://github.com/NixOS/nixpkgs/commit/e49c3aa97e434014c1a1014a99cc519bd37c75b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e49c3aa97e434014c1a1014a99cc519bd37c75b6..pull/587736/head))
Merge: [`a31787839cf90080484b0ada04fe8d28afb7ea1a`](https://github.com/NixOS/nixpkgs/commit/a31787839cf90080484b0ada04fe8d28afb7ea1a)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43585141022/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4fp637filbw2rnpb81xdc2qann0waql8-proto-0.63.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/lbgf20fb5lf4mw5mylvwpy7ysg8fnbgp-proto-0.63.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/g5f4hs6wavq6kr9ck1f76bn1aclx4yr7-proto-0.63.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- proto

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- proto

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- proto
