From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.62.1 -> 0.63.0
Date: Wed, 02 Sep 2026 07:35:34 +0000
Message-ID: <558989.c5506133276@nixpkgs.nixlore.dev>
In-Reply-To: <558989@nixpkgs.nixlore.dev>
References: <558989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558989#issuecomment-5506133276
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558989 -p swiftformat -p swiftformat.tests`
Commit: [`1e0f7f4fff08b62f90573906f98fb9338f4c2b00`](https://github.com/NixOS/nixpkgs/commit/1e0f7f4fff08b62f90573906f98fb9338f4c2b00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e0f7f4fff08b62f90573906f98fb9338f4c2b00..pull/558989/head))
Merge: [`001a1790e95fd712bae3e42f7a4638fbea3e4ee9`](https://github.com/NixOS/nixpkgs/commit/001a1790e95fd712bae3e42f7a4638fbea3e4ee9)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33603782473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/d2hhv62g60lsxvx03shd2s4m6knq08qg-swiftformat-test-format \
  /nix/store/kx9fh1kq1hw9dp173qixw4g7j2dwvyvv-swiftformat-0.63.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0iim8r03idn4yplinwg923pc0yydz99l-swiftformat-test-format \
  /nix/store/zvzy9ymsb2fna5fm1hz4bq8jagb6gszy-swiftformat-0.63.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/mnzi3cn6wlj05np2cl0hwwigiiy3n0fp-swiftformat-test-format \
  /nix/store/rfahkfv8i81j1yd2j982zn6ahq84krhw-swiftformat-0.63.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- swiftformat
- swiftformat.tests.format

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- swiftformat
- swiftformat.tests.format

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- swiftformat
- swiftformat.tests.format
