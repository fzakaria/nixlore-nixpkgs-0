From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.1.0 -> 3.2.0
Date: Tue, 24 Nov 2026 20:37:29 +0000
Message-ID: <588542.c7143833332@nixpkgs.nixlore.dev>
In-Reply-To: <588542@nixpkgs.nixlore.dev>
References: <588542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588542#issuecomment-7143833332
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588542 --tests`
Commit: [`c0b659ede4c13fc38cc8858dbf10dcd2deebe3bb`](https://github.com/NixOS/nixpkgs/commit/c0b659ede4c13fc38cc8858dbf10dcd2deebe3bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0b659ede4c13fc38cc8858dbf10dcd2deebe3bb..pull/588542/head))
Merge: [`b1d6d63056fa738cb36775547a3986bed6dc2035`](https://github.com/NixOS/nixpkgs/commit/b1d6d63056fa738cb36775547a3986bed6dc2035)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45481019246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6jyw6xsj0v622z12g1857qrks4l3mwwl-vm-test-run-draupnir \
  /nix/store/nfpj0la197phizbzsjf8pvf78gz9z30b-draupnir-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jw3d8ai99pqwy65xisqbz7jnmdlgpb0h-draupnir-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hafc30xxm08hjzza5m87q73pv6ii0939-draupnir-3.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- draupnir.tests.draupnir
:white_check_mark: 1 package built:

- draupnir

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir
