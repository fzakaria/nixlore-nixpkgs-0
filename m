From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft2-clone: 2.20 -> 2.21
Date: Sat, 11 Jul 2026 00:33:34 +0000
Message-ID: <540547.c4940778477@nixpkgs.nixlore.dev>
In-Reply-To: <540547@nixpkgs.nixlore.dev>
References: <540547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540547#issuecomment-4940778477
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540547 --package ft2-clone --package ft2-clone.passthru.tests.ft2-clone-starts`
Commit: [`a260673303dc7d62c1058619c8b94b838890bdfa`](https://github.com/NixOS/nixpkgs/commit/a260673303dc7d62c1058619c8b94b838890bdfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a260673303dc7d62c1058619c8b94b838890bdfa..pull/540547/head))
Merge: [`46be2e29f3d91f44cc134292337ec7214d24b43a`](https://github.com/NixOS/nixpkgs/commit/46be2e29f3d91f44cc134292337ec7214d24b43a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29132627649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9cbn74x23zw1cqs1nrda9ycw9fvp7w18-ft2-clone-2.21 \
  /nix/store/3h8r52mzb01vc9m5jikynn32fl9qw33l-vm-test-run-ft2-clone
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s63n4m9q2m9fb9km4y4lkhbk55iii545-ft2-clone-2.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zg4zzy1dy9amn6195ziswqr5kajkklp7-ft2-clone-2.21
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- ft2-clone
- ft2-clone.passthru.tests.ft2-clone-starts

---
### `aarch64-linux`
:x: 1 package failed to build:

- ft2-clone.passthru.tests.ft2-clone-starts
:white_check_mark: 1 package built:

- ft2-clone

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- ft2-clone.passthru.tests.ft2-clone-starts
:white_check_mark: 1 package built:

- ft2-clone
