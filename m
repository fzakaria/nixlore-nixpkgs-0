From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: 5.12.13 -> 5.12.14
Date: Tue, 24 Nov 2026 14:51:44 +0000
Message-ID: <592566.c7135070293@nixpkgs.nixlore.dev>
In-Reply-To: <592566@nixpkgs.nixlore.dev>
References: <592566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592566#issuecomment-7135070293
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592566 --tests`
Commit: [`62a9aa7592f1afea6721377fcf808d34c631b1be`](https://github.com/NixOS/nixpkgs/commit/62a9aa7592f1afea6721377fcf808d34c631b1be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62a9aa7592f1afea6721377fcf808d34c631b1be..pull/592566/head))
Merge: [`88043ca9c758b5bb79a95a2a61880dd41ff8460d`](https://github.com/NixOS/nixpkgs/commit/88043ca9c758b5bb79a95a2a61880dd41ff8460d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45417979517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/540igqj1lsrqhwsv02fnhy2dr25afg0h-sogo-5.12.14 \
  /nix/store/ps3hyhcrz4zc5b75jqf0ilwnx1a19j93-vm-test-run-sogo
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/5p9hxjspaw1bf8fib3ahzwc3w3n72l29-sogo-5.12.14
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sogo.tests.sogo
:white_check_mark: 1 package built:

- sogo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sogo
:grey_question: 1 package not supported on this runner:

- sogo.tests.sogo
