From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] roundcube: 1.7.6 -> 1.7.7
Date: Tue, 24 Nov 2026 16:19:09 +0000
Message-ID: <592298.c7137470927@nixpkgs.nixlore.dev>
In-Reply-To: <592298@nixpkgs.nixlore.dev>
References: <592298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592298#issuecomment-7137470927
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592298 --tests`
Commit: [`a71b33bf2384b4f9bc6717c98fb8a19f6330b049`](https://github.com/NixOS/nixpkgs/commit/a71b33bf2384b4f9bc6717c98fb8a19f6330b049) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a71b33bf2384b4f9bc6717c98fb8a19f6330b049..pull/592298/head))
Merge: [`adc6364664618fa6daab21c953e438eb7e21119b`](https://github.com/NixOS/nixpkgs/commit/adc6364664618fa6daab21c953e438eb7e21119b)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45412217605/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/c86ak761b66vz567x47abg4k3a1fn6kx-vm-test-run-roundcube \
  /nix/store/l5m0n6f8xmdpjvyzmgd3k0shdkj62zw1-roundcube-1.7.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/8fsc0qxibnaiipf7i4s1csgx3x8yp0z8-roundcube-1.7.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7h5qpfqqy6c3cn3qkcmwl1b0s075rbwf-roundcube-1.7.7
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- roundcube
:grey_question: 1 package not supported on this runner:

- roundcube.tests.roundcube
