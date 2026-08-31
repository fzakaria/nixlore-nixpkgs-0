From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.65.0 -> 0.65.1
Date: Mon, 31 Aug 2026 17:27:16 +0000
Message-ID: <558451.c5481993966@nixpkgs.nixlore.dev>
In-Reply-To: <558451@nixpkgs.nixlore.dev>
References: <558451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558451#issuecomment-5481993966
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558451  -p swiftlint -p swiftlint.tests`
Commit: [`5ad0bbe0c797665bd2f27451aa2b204bc87e9354`](https://github.com/NixOS/nixpkgs/commit/5ad0bbe0c797665bd2f27451aa2b204bc87e9354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad0bbe0c797665bd2f27451aa2b204bc87e9354..pull/558451/head))
Merge: [`d42e703f6d1d5a8467003afda89a6f2d1631576f`](https://github.com/NixOS/nixpkgs/commit/d42e703f6d1d5a8467003afda89a6f2d1631576f)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33419293097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zm860c3w2slmbr5hiy2qr2j6vdws3fgy-swiftlint-0.65.1 \
  /nix/store/20jzv8vvwkligngv9cr7pyynbhkpm76f-swiftlint-test-lint
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jzraw4iqdh3mra9qi90z3mzkpgx96x16-swiftlint-0.65.1 \
  /nix/store/24mpn8qwf2wn57rd53ddw8i86x22hvvy-swiftlint-test-lint
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7c1g8g614pn8zxv2fw66dx9qzcv5ynvw-swiftlint-test-lint \
  /nix/store/w4mx3g1zq2zjaqhxv0h320zi3nj754s2-swiftlint-0.65.1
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
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- swiftlint
- swiftlint.tests.lint
