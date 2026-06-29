From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.63.3 -> 0.65.0
Date: Mon, 29 Jun 2026 13:23:23 +0000
Message-ID: <536463.c4833086137@nixpkgs.nixlore.dev>
In-Reply-To: <536463@nixpkgs.nixlore.dev>
References: <536463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536463#issuecomment-4833086137
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536463  -p swiftlint -p swiftlint.tests`
Commit: [`674f470970add1b2c21c3fd939c64cebbc3e1621`](https://github.com/NixOS/nixpkgs/commit/674f470970add1b2c21c3fd939c64cebbc3e1621) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/674f470970add1b2c21c3fd939c64cebbc3e1621..pull/536463/head))
Merge: [`d529edb5e51c22090e3019753e28a3182e5a5e37`](https://github.com/NixOS/nixpkgs/commit/d529edb5e51c22090e3019753e28a3182e5a5e37)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/28374930939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/3cxl29z4wvadvgrlb01j9giys991nm4w-swiftlint-test-lint \
  /nix/store/7jqxqksr3wcz2di1k78xw60fgj0l8h6g-swiftlint-0.65.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/g4wskfl88x650wl8vwy4fw3faq68a472-swiftlint-0.65.0 \
  /nix/store/2zwmxqvjlqll2lhrb1dki9xsb3cw3apj-swiftlint-test-lint
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/034hflslwil0l36nv0603vhc950y52cc-swiftlint-0.65.0 \
  /nix/store/xngv31g1z5lxac358mk4k5sb1xx0jmkq-swiftlint-test-lint
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/6j0szbnand91lr7s2kmb5xmijkm57brg-swiftlint-test-lint \
  /nix/store/fycaqwif8pc6qm0f9l6l20nq7fah41cz-swiftlint-0.65.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- swiftlint
- swiftlint.tests.lint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- swiftlint
- swiftlint.tests.lint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- swiftlint
- swiftlint.tests.lint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- swiftlint
- swiftlint.tests.lint
