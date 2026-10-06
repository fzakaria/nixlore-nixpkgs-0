From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.18.0 -> 4.18.1
Date: Tue, 06 Oct 2026 05:22:34 +0000
Message-ID: <570590.c6009922112@nixpkgs.nixlore.dev>
In-Reply-To: <570590@nixpkgs.nixlore.dev>
References: <570590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570590#issuecomment-6009922112
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570590 -p yarn-berry_4 -p yarn-berry_4.tests`
Commit: [`6cefa6173e4d0f760288ba5e4e0f0c44e8697cf3`](https://github.com/NixOS/nixpkgs/commit/6cefa6173e4d0f760288ba5e4e0f0c44e8697cf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cefa6173e4d0f760288ba5e4e0f0c44e8697cf3..pull/570590/head))
Merge: [`1d3a8efd45ad8aac4b81713dcaeda8845d2270bb`](https://github.com/NixOS/nixpkgs/commit/1d3a8efd45ad8aac4b81713dcaeda8845d2270bb)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/37417781507/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7qi9nlyqqgr84g58h6vhjycyq3r4pnxb-prettier-3.9.6 \
  /nix/store/aj48xvh56d7v5pr87dh9ccjkhqx42qfv-yarn-berry-4.18.1-test-version \
  /nix/store/657dp62vvcvf3hqzjxjxmqb5jcag67q8-yarn-berry-4.18.1 \
  /nix/store/p9813xgax416v0dbsc70j02jh3k8xha8-corepack-0.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/flb9jxb06wvy30xmc34kmxd0jhiwsb81-prettier-3.9.6 \
  /nix/store/vcpiaclmni9hvwzrcqwzgpfpiaavf6qd-yarn-berry-4.18.1 \
  /nix/store/i13f2f867f9cqnbd1bhp8i61c1k7czqx-yarn-berry-4.18.1-test-version \
  /nix/store/r4c1h1rnl7j0d3jds07871sly5qzg1jx-corepack-0.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ny3g0gvkgg6x8bl0hrd8vy4nc71h3jvs-corepack-0.36.0 \
  /nix/store/bwzkdfi9habbac9z7qm4y2mbicgjf84a-prettier-3.9.6 \
  /nix/store/8vapri9m0cz9aim82g9ndgnnhkyp5rkx-yarn-berry-4.18.1-test-version \
  /nix/store/h0avsyvrn4dvs9w6jl5rm30k9yhpw7qw-yarn-berry-4.18.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.version
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.prettier

  :white_check_mark: 1 package built:

- yarn-berry_4

---
### `aarch64-linux`

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.version
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.corepack

  :white_check_mark: 1 package built:

- yarn-berry_4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version

  :white_check_mark: 1 package built:

- yarn-berry_4
