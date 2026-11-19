From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.64.6 -> 0.64.7
Date: Thu, 19 Nov 2026 18:46:51 +0000
Message-ID: <590544.c7018653963@nixpkgs.nixlore.dev>
In-Reply-To: <590544@nixpkgs.nixlore.dev>
References: <590544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590544#issuecomment-7018653963
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590544 -p swiftformat -p swiftformat.tests`
Commit: [`132706d7ab3663de73a217a5877fe3ec4ccf9eac`](https://github.com/NixOS/nixpkgs/commit/132706d7ab3663de73a217a5877fe3ec4ccf9eac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/132706d7ab3663de73a217a5877fe3ec4ccf9eac..pull/590544/head))
Merge: [`056aed6c1eb62848a89b48e930012fc72847e23d`](https://github.com/NixOS/nixpkgs/commit/056aed6c1eb62848a89b48e930012fc72847e23d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/44589365923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/l6mwris13080v3v13542miilwb6yl29x-swiftformat-test-format \
  /nix/store/4a534qq7dy9shpxgcv7dajywrlr4brrs-swiftformat-0.64.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/h4ghiqsv12jiim7wv1a4b56iys2awbj1-swiftformat-test-format \
  /nix/store/dvamfya3ncfszda3qb1j4yfl4kha4406-swiftformat-0.64.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/pdci7ar3ynppkln8yl5qf49m1sp87kpj-swiftformat-test-format \
  /nix/store/4fxfnxhg67x7qg404gpd35b5asa8h2xl-swiftformat-0.64.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat
