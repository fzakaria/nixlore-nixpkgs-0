From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.15 -> 0.10.16
Date: Thu, 12 Nov 2026 10:13:24 +0000
Message-ID: <586417.c6820805566@nixpkgs.nixlore.dev>
In-Reply-To: <586417@nixpkgs.nixlore.dev>
References: <586417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586417#issuecomment-6820805566
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586417 --tests`
Commit: [`bc343390fb0362ab2087d9908bf0d8abbc8dc152`](https://github.com/NixOS/nixpkgs/commit/bc343390fb0362ab2087d9908bf0d8abbc8dc152) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc343390fb0362ab2087d9908bf0d8abbc8dc152..pull/586417/head))
Merge: [`8cb4ff936672a14af9cc8edaca7b6f0469c4b498`](https://github.com/NixOS/nixpkgs/commit/8cb4ff936672a14af9cc8edaca7b6f0469c4b498)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43194962727/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/z9flrqz11pw9rh8iqrrazkbzrl8wmybd-vm-test-run-matrix-conduit \
  /nix/store/ghl1i3jv4vlvv8gk6y9yakqr18k6wq68-matrix-conduit-0.10.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/g4a3llwsqc0pc5w9fsnggyg91j5yz9v2-matrix-conduit-0.10.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/v5606h7dxp5ma0fab2r6vb9lfy9k7pw7-matrix-conduit-0.10.16
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- matrix-conduit.tests.matrix-conduit
:white_check_mark: 1 package built:

- matrix-conduit

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- matrix-conduit
:grey_question: 1 package not supported on this runner:

- matrix-conduit.tests.matrix-conduit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matrix-conduit
:grey_question: 1 package not supported on this runner:

- matrix-conduit.tests.matrix-conduit
