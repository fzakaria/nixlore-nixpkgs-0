From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add package test
Date: Sat, 16 May 2026 14:41:03 +0000
Message-ID: <520946.c4467157064@nixpkgs.nixlore.dev>
In-Reply-To: <520946@nixpkgs.nixlore.dev>
References: <520946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520946#issuecomment-4467157064
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520946 -p swiftformat.tests`
Commit: [`a5b14cd5ebcc1fa0f88c9977e07b3f668d5468e3`](https://github.com/NixOS/nixpkgs/commit/a5b14cd5ebcc1fa0f88c9977e07b3f668d5468e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5b14cd5ebcc1fa0f88c9977e07b3f668d5468e3..pull/520946/head))
Merge: [`d12364fe97eb9fce1b38f7f03c9f436cde771c73`](https://github.com/NixOS/nixpkgs/commit/d12364fe97eb9fce1b38f7f03c9f436cde771c73)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25964530366

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520946-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/784sbp46d54xybz150fi9vv5a8y9wpq8-swiftformat-test-format
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520946-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/wbjpwhwqr5czb1yjkhhjc5az38v1mj0v-swiftformat-test-format
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520946-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zwymzbrnckq6mzjqp0bscrsc074yhjld-swiftformat-test-format
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520946-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/dxlq2yplszqqsympvy01fgqiqhs6ph4s-swiftformat-test-format
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swiftformat.tests.format

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swiftformat.tests.format

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat.tests.format

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat.tests.format
