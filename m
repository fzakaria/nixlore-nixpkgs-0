From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.63.2 -> 0.63.3
Date: Wed, 03 Jun 2026 07:39:52 +0000
Message-ID: <527045.c4610127490@nixpkgs.nixlore.dev>
In-Reply-To: <527045@nixpkgs.nixlore.dev>
References: <527045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527045#issuecomment-4610127490
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527045 -p swiftlint -p swiftlint.tests`
Commit: [`7e54a3685254b8722bf17b3768320a77beb75dc1`](https://github.com/NixOS/nixpkgs/commit/7e54a3685254b8722bf17b3768320a77beb75dc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e54a3685254b8722bf17b3768320a77beb75dc1..pull/527045/head))
Merge: [`b4b5ef6dcbda913c84bbdd973f6add3458c87b36`](https://github.com/NixOS/nixpkgs/commit/b4b5ef6dcbda913c84bbdd973f6add3458c87b36)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/26870541275

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527045-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/10n43nydp0qhq8ph72lh502ja7jnanbd-swiftlint-0.63.3 \
  /nix/store/10aba16g78nq5rgs11yqr8lzafxzwncd-swiftlint-test-lint
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527045-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0r9gmgwlp4vd4z39cpa3zc3wh7zixp94-swiftlint-0.63.3 \
  /nix/store/vd4gvlh95sr58szw878790p8a15hp254-swiftlint-test-lint
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527045-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/j4h6np3azvfs8pci9zlrd2aa0v2k0kyf-swiftlint-0.63.3 \
  /nix/store/p8vy726wgcqkdsdps94l2hvl9dcka1jd-swiftlint-test-lint
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527045-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/y4hlpv11lf7w6rrnkh20sai6q9g17l4q-swiftlint-0.63.3 \
  /nix/store/9nq7zw3sciixmhd09vmly0vdw2acifbr-swiftlint-test-lint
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
