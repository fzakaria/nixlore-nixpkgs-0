From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: 6.0.0-rc.22 -> 6.0.0-rc.23
Date: Thu, 15 Oct 2026 11:10:03 +0000
Message-ID: <574313.c6190655199@nixpkgs.nixlore.dev>
In-Reply-To: <574313@nixpkgs.nixlore.dev>
References: <574313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574313#issuecomment-6190655199
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 574313 -p yarn-zpm -p yarn-zpm.tests`
Commit: [`f028cff7568f3ea2e5d1afff5cf4eb329bac1907`](https://github.com/NixOS/nixpkgs/commit/f028cff7568f3ea2e5d1afff5cf4eb329bac1907) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f028cff7568f3ea2e5d1afff5cf4eb329bac1907..pull/574313/head))
Merge: [`fccf2cc1e4d019563dd3859e681a598fa46f24c5`](https://github.com/NixOS/nixpkgs/commit/fccf2cc1e4d019563dd3859e681a598fa46f24c5)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/38722171040/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ii74mxhdnqxgzwnr0ry9n21vj1ql2sq1-yarn-zpm-simple-test \
  /nix/store/91c445jl9awhq5qwwi7b2ax7c4436na8-yarn-zpm-6.0.0-rc.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/isgkbghxrcjzw5yfnf00abbznsjmapf4-yarn-zpm-6.0.0-rc.23 \
  /nix/store/h6r00say51wsb4jav7ipkw9frfrkmb0s-yarn-zpm-simple-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/cjcfp50lv5rv6nh844kya258v0fyrnxf-yarn-zpm-simple-test \
  /nix/store/cxi0kspv2m79q990kvkclsp3r133vx96-yarn-zpm-6.0.0-rc.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- yarn-zpm.tests.simple-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- yarn-zpm.tests.simple-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- yarn-zpm.tests.simple-test

  :white_check_mark: 1 package built:

- yarn-zpm
