From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.5.0 -> 2.6.0
Date: Wed, 25 Nov 2026 18:14:02 +0000
Message-ID: <592639.c7170626662@nixpkgs.nixlore.dev>
In-Reply-To: <592639@nixpkgs.nixlore.dev>
References: <592639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592639#issuecomment-7170626662
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592639 --tests`
Commit: [`6927c1f8717c72503b9090db6ada6277336d4e76`](https://github.com/NixOS/nixpkgs/commit/6927c1f8717c72503b9090db6ada6277336d4e76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6927c1f8717c72503b9090db6ada6277336d4e76..pull/592639/head))
Merge: [`d456490f6607314a8240f083110f720406feec3c`](https://github.com/NixOS/nixpkgs/commit/d456490f6607314a8240f083110f720406feec3c)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45666226525/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ih0k1794v4zvgw8jn3kxafci5x0j55xj-vm-test-run-garage-2.6.0-basic \
  /nix/store/s7c9f6v6a4lxa9n268bqy5krqrg7mkds-garage-2.6.0 \
  /nix/store/z5kp1aj6bly8aymxvbalj6g9cs9a432q-vm-test-run-garage-2.6.0-3node-replication
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/va28mbx4c48lrjs8lwdqrn1g72f166yg-garage-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/37sqnav29pjyzz8jl158pckk6fw3v376-garage-2.6.0
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- garage_2.tests.basic
- garage_2.tests.with-3node-replication
:white_check_mark: 1 package built:

- garage_2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- garage_2
:grey_question: 2 packages not supported on this runner:

- garage_2.tests.basic
- garage_2.tests.with-3node-replication

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- garage_2
:grey_question: 2 packages not supported on this runner:

- garage_2.tests.basic
- garage_2.tests.with-3node-replication
