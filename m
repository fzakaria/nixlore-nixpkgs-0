From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] age-plugin-se: 0.2.1 -> 0.3.0
Date: Sat, 05 Dec 2026 14:07:50 +0000
Message-ID: <597928.c7439314052@nixpkgs.nixlore.dev>
In-Reply-To: <597928@nixpkgs.nixlore.dev>
References: <597928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597928#issuecomment-7439314052
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597928 --tests`
Commit: [`52e91f002561a2ff8382a5913c541c4b051dbd17`](https://github.com/NixOS/nixpkgs/commit/52e91f002561a2ff8382a5913c541c4b051dbd17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52e91f002561a2ff8382a5913c541c4b051dbd17..pull/597928/head))
Merge: [`472ff0cf03be0bc6b79559da2a222bd7799a2f85`](https://github.com/NixOS/nixpkgs/commit/472ff0cf03be0bc6b79559da2a222bd7799a2f85)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47526001610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/yrm8w1igxmvxa7rdyl0zy8j7dxgsavp5-age-plugin-se-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/lj633rjlnzj1jpkfp55df8yys2kpjbf9-age-plugin-se-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/18yyzi6vjnza76k3r3ha0k3f76adra03-age-plugin-se-0.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- age-plugin-se

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- age-plugin-se

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- age-plugin-se
