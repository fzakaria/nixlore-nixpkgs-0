From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] incus-ui-canonical: 0.23.1.0 -> 0.23.1.1
Date: Tue, 01 Dec 2026 12:10:26 +0000
Message-ID: <596079.c7310756401@nixpkgs.nixlore.dev>
In-Reply-To: <596079@nixpkgs.nixlore.dev>
References: <596079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596079#issuecomment-7310756401
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596079`
Commit: [`c78ffdeed8a2def8a424fcbd4e875ac68facd322`](https://github.com/NixOS/nixpkgs/commit/c78ffdeed8a2def8a424fcbd4e875ac68facd322) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c78ffdeed8a2def8a424fcbd4e875ac68facd322..pull/596079/head))
Merge: [`16176b15c1a340940d00c8588844705b0cd3cf6d`](https://github.com/NixOS/nixpkgs/commit/16176b15c1a340940d00c8588844705b0cd3cf6d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46643006742/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/dfa92m7iixkp7r75xk68hyn2150m4h50-incus-ui-canonical-0.23.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4s54qy3ghh7a2wsx02a5sv5bkzmfh2lj-incus-ui-canonical-0.23.1.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical
