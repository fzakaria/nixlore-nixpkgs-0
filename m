From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] veracrypt: 1.26.30 -> 1.26.31
Date: Sat, 07 Nov 2026 00:22:00 +0000
Message-ID: <584188.c6699496965@nixpkgs.nixlore.dev>
In-Reply-To: <584188@nixpkgs.nixlore.dev>
References: <584188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584188#issuecomment-6699496965
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584188`
Commit: [`b382a37b10e871f244ef4bc8912fc720846a9e61`](https://github.com/NixOS/nixpkgs/commit/b382a37b10e871f244ef4bc8912fc720846a9e61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b382a37b10e871f244ef4bc8912fc720846a9e61..pull/584188/head))
Merge: [`2c4018e807818fb1a79b2481fdfa4a54be34c665`](https://github.com/NixOS/nixpkgs/commit/2c4018e807818fb1a79b2481fdfa4a54be34c665)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42306780232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/mw7045iy6p9qgq7b7h56q1wzbi4a7q00-veracrypt-1.26.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/39xq1dwy49v8wb9qf3pg7xy5jc7q8l38-veracrypt-1.26.31
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- veracrypt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- veracrypt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
