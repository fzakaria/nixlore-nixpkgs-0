From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.63.0 -> 0.63.1
Date: Sat, 03 Oct 2026 18:50:30 +0000
Message-ID: <569923.c5972371184@nixpkgs.nixlore.dev>
In-Reply-To: <569923@nixpkgs.nixlore.dev>
References: <569923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569923#issuecomment-5972371184
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569923 -p swiftformat -p swiftformat.tests`
Commit: [`8d5577e60aa3015f1f01c0d4e143ba2b36ae04d1`](https://github.com/NixOS/nixpkgs/commit/8d5577e60aa3015f1f01c0d4e143ba2b36ae04d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d5577e60aa3015f1f01c0d4e143ba2b36ae04d1..pull/569923/head))
Merge: [`674a1eb0d1a98bd560cc90c240298ca722eb0c66`](https://github.com/NixOS/nixpkgs/commit/674a1eb0d1a98bd560cc90c240298ca722eb0c66)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/37145249017/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/kjnn7ca6dwnmi8prdswj3bnanrrnfw22-swiftformat-test-format \
  /nix/store/9ly323gjkvid1igygs6c4b4dr7jbyq9n-swiftformat-0.63.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/35156s38pmrpdqq7a96zghg46a2q3mx1-swiftformat-0.63.1 \
  /nix/store/swl76x1mrqqk07a7881vccalcs9ps209-swiftformat-test-format
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/4krrsi9p74q9warq9igw9yj5n14q6fbf-swiftformat-test-format \
  /nix/store/961s1n5y5aijnhfnkvhn57cp3mf0qbfk-swiftformat-0.63.1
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
