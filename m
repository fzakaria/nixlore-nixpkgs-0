From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 13:17:50 +0000
Message-ID: <597918.c7438620261@nixpkgs.nixlore.dev>
In-Reply-To: <597918@nixpkgs.nixlore.dev>
References: <597918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597918#issuecomment-7438620261
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597918 --tests`
Commit: [`4b6ff09072e802fe8bec2e5b7658ed14fd2830cf`](https://github.com/NixOS/nixpkgs/commit/4b6ff09072e802fe8bec2e5b7658ed14fd2830cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b6ff09072e802fe8bec2e5b7658ed14fd2830cf..pull/597918/head))
Merge: [`202035cbe2e7d0f4d3a5924e51260171c58a2d16`](https://github.com/NixOS/nixpkgs/commit/202035cbe2e7d0f4d3a5924e51260171c58a2d16)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47523292585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jadz3pmplnvlshv3321dpw0cnj3pqzc1-nixpkgs-manual-26.11 \
  /nix/store/dnaxcc17rq75kfjbhwgwkwvl6pg1m2cj-passage-1.7.4a2 \
  /nix/store/kgyw6vyyrg0r2gwy2wj0msf6m4q6qa9v-source-salted-r9if69yk677r \
  /nix/store/3anqy5cfa9fqmnv93m5sqlvixrbis9m8-age-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/lff7arc33fbyr9acfq76szb7j2451qqc-passage-1.7.4a2 \
  /nix/store/518lv9d9lqkmw6g8jickkp1ckbjcc6z4-age-1.4.0 \
  /nix/store/84cv4y1b9mynx5dr679r6drgdd42rdv8-source-salted-qjsf43gj4fmv \
  /nix/store/lr0b7wigvrybdfyxza83ivgyrag0zqwc-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/vy4za63hlwpyhipknkjgwjwls5gw0q9b-age-1.4.0 \
  /nix/store/cckxhs1lnj2b1jk33fj1d4wad0xjh0ai-nixpkgs-manual-26.11 \
  /nix/store/7wx7cwyk62drxnyzv6wn8lcy4lq0j1hp-passage-1.7.4a2 \
  /nix/store/p488xn1rn9q8kdsfb6j6qm8aljal060b-source-salted-yj2wa4ysb3n7
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 3 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
- age-plugin-tpm.tests.decrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- passage
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- passage
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- nixpkgs-manual
- passage
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt
