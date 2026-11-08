From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: add zstd and libgit2 to buildInputs
Date: Sun, 08 Nov 2026 16:57:36 +0000
Message-ID: <584892.c6724340865@nixpkgs.nixlore.dev>
In-Reply-To: <584892@nixpkgs.nixlore.dev>
References: <584892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584892#issuecomment-6724340865
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584892 --tests`
Commit: [`ae2a5b1faa04db98b70cdc441f30e232123f7006`](https://github.com/NixOS/nixpkgs/commit/ae2a5b1faa04db98b70cdc441f30e232123f7006) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae2a5b1faa04db98b70cdc441f30e232123f7006..pull/584892/head))
Merge: [`119d7dd95d57a91e54075ec72f3219eddd699d38`](https://github.com/NixOS/nixpkgs/commit/119d7dd95d57a91e54075ec72f3219eddd699d38)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42501277720/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kqycmdc59p3kbmnyhn2zjay1wgrkn8c0-aiken-1.1.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/r42plawfy86042kmfw7ika8djbc9svsf-aiken-1.1.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jlvmc51ghzfkkim89hdyw3jvj966iz6f-aiken-1.1.24
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aiken

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aiken

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aiken
