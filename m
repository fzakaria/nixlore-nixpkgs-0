From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbeaker-cli: 43.8.0 -> 44.0.2
Date: Wed, 11 Nov 2026 15:37:42 +0000
Message-ID: <556694.c6800132369@nixpkgs.nixlore.dev>
In-Reply-To: <556694@nixpkgs.nixlore.dev>
References: <556694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556694#issuecomment-6800132369
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 556694`
Commit: [`f74548d81d78732fb9cf47ac768a4a5c1673434e`](https://github.com/NixOS/nixpkgs/commit/f74548d81d78732fb9cf47ac768a4a5c1673434e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f74548d81d78732fb9cf47ac768a4a5c1673434e..pull/556694/head))
Merge: [`0af37781b0624f0cc2f5531c7b41cb68752cabe1`](https://github.com/NixOS/nixpkgs/commit/0af37781b0624f0cc2f5531c7b41cb68752cabe1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/43048694023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qcrx76izrl96vm92n4hz9765hd1xxmvg-gitbeaker-cli-44.0.2 \
  /nix/store/x7938775x4xxnkyyksjnhipfnm806c2z-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/91xj28x4cwpnnn28ar13yrxfq07rchj8-gitbeaker-cli-44.0.2 \
  /nix/store/b3p0zjp5azv3c31ix0flhgnpz5gm3vpz-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/xk57dqv77jpy7wbgk02nmpaqsyhgjsfs-gitbeaker-cli-44.0.2 \
  /nix/store/vwvaq3gmw18widq3ca4c40ikf23h61nm-nixpkgs-manual-26.11
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- gitbeaker-cli
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- gitbeaker-cli
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gitbeaker-cli
- nixpkgs-manual
