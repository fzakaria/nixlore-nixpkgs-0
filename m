From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] roundcube: 1.7.5 -> 1.7.6
Date: Fri, 13 Nov 2026 00:08:23 +0000
Message-ID: <587431.c6839699068@nixpkgs.nixlore.dev>
In-Reply-To: <587431@nixpkgs.nixlore.dev>
References: <587431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587431#issuecomment-6839699068
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 587431 --tests`
Commit: [`d9a18362fb4e440c33c76ffcf8e26767e463b8b6`](https://github.com/NixOS/nixpkgs/commit/d9a18362fb4e440c33c76ffcf8e26767e463b8b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9a18362fb4e440c33c76ffcf8e26767e463b8b6..pull/587431/head))
Merge: [`fd18f88bc0f5c0d245637e0badb919ae9fd5d807`](https://github.com/NixOS/nixpkgs/commit/fd18f88bc0f5c0d245637e0badb919ae9fd5d807)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43333502560/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/2csgiskhah1zbrghqiyzw8k96629piy1-vm-test-run-roundcube \
  /nix/store/chji9kfwjzj07wncl3rbd2kw7r28jxww-roundcube-1.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kybgqnmvqjd3q0iqnn634yapqjzk4snn-roundcube-1.7.6
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jrmmwdy8frss1kxlybgrwr39sn8b9mr9-roundcube-1.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/k4jx5amr5560qqlv9wcblxs5ny88chhb-roundcube-1.7.6
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- roundcube.tests.roundcube
:white_check_mark: 1 package built:

- roundcube

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- roundcube
:grey_question: 1 package not supported on this runner:

- roundcube.tests.roundcube

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- roundcube
:grey_question: 1 package not supported on this runner:

- roundcube.tests.roundcube

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- roundcube
:grey_question: 1 package not supported on this runner:

- roundcube.tests.roundcube
