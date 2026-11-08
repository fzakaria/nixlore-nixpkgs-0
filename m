From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.64.3 -> 0.64.6
Date: Sun, 08 Nov 2026 20:10:38 +0000
Message-ID: <584386.c6726504496@nixpkgs.nixlore.dev>
In-Reply-To: <584386@nixpkgs.nixlore.dev>
References: <584386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584386#issuecomment-6726504496
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584386 -p swiftformat -p swiftformat.tests`
Commit: [`56785616157cb078c864b5a5dc5a721783aae9d7`](https://github.com/NixOS/nixpkgs/commit/56785616157cb078c864b5a5dc5a721783aae9d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56785616157cb078c864b5a5dc5a721783aae9d7..pull/584386/head))
Merge: [`2d63066fb4911cb13ba3e64fd739eff766d0bfb2`](https://github.com/NixOS/nixpkgs/commit/2d63066fb4911cb13ba3e64fd739eff766d0bfb2)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/42514959836/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/29ix4vwqc1v9b2spqb5j8zlhr07zx4dn-swiftformat-test-format \
  /nix/store/mqxlvfcfqdhw5gsn0al954hl95qrxds7-swiftformat-0.64.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/rj43az3kahib2l6nrmpv96zldvnkjp3l-swiftformat-0.64.6 \
  /nix/store/lhj7529hbrv977r5i2nn2xdqg2c285pa-swiftformat-test-format
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0wjdsnq6wjgczmw7f38fm58vypysch9l-swiftformat-test-format \
  /nix/store/pw8sdnzp8grihq7fc6dxg662pysrga2r-swiftformat-0.64.6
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
