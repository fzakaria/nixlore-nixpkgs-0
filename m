From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-zpm: 6.0.0-rc.18 -> 6.0.0-rc.19, add simple package test
Date: Sun, 02 Aug 2026 13:56:50 +0000
Message-ID: <548398.c5158358562@nixpkgs.nixlore.dev>
In-Reply-To: <548398@nixpkgs.nixlore.dev>
References: <548398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548398#issuecomment-5158358562
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548398 -p yarn-zpm -p yarn-zpm.tests`
Commit: [`b7ff0686542079b336cc1d60ab6f0d423131bdba`](https://github.com/NixOS/nixpkgs/commit/b7ff0686542079b336cc1d60ab6f0d423131bdba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ff0686542079b336cc1d60ab6f0d423131bdba..pull/548398/head))
Merge: [`5567db6a30a12b897af4c46a553a160bfc27d6b8`](https://github.com/NixOS/nixpkgs/commit/5567db6a30a12b897af4c46a553a160bfc27d6b8)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/30750204396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/siln78a2s1z8djkcpr4w79zxdp0nc49l-yarn-zpm-6.0.0-rc.19 \
  /nix/store/04qhh308cl10l5x77a3a25a502lvhlcw-yarn-zpm-simple-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/4kqv6qf8rrwfcmkss6m2dz5xf5r9fjcd-yarn-zpm-6.0.0-rc.19 \
  /nix/store/i84xc9j9276rzg1yf74s868mr9g5xsv4-yarn-zpm-simple-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qdvyfkrpkw5ja9v0b7cn9xyjyq4kmd63-yarn-zpm-simple-test \
  /nix/store/spng0rv66chyaffgi8l736vkzhamq7va-yarn-zpm-6.0.0-rc.19
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yarn-zpm
- yarn-zpm.tests.simple-test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yarn-zpm
- yarn-zpm.tests.simple-test

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- yarn-zpm
- yarn-zpm.tests.simple-test
