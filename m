From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: 0.35.4 -> 0.35.6
Date: Sat, 10 Oct 2026 12:55:14 +0000
Message-ID: <572469.c6097720065@nixpkgs.nixlore.dev>
In-Reply-To: <572469@nixpkgs.nixlore.dev>
References: <572469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572469#issuecomment-6097720065
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6329a68`](https://github.com/Defelo/nixpkgs-review-gha/commit/6329a68ddf674cb91eb7025970c78a36d6b10399))

Command: `nixpkgs-review pr 572469 -p task-keeper -p task-keeper.tests`
Commit: [`a501d100f993982b04d88bc34475eb59181d59fd`](https://github.com/NixOS/nixpkgs/commit/a501d100f993982b04d88bc34475eb59181d59fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a501d100f993982b04d88bc34475eb59181d59fd..pull/572469/head))
Merge: [`7aeb2ef1c808ca9cd476b3351bd2dc144b2f600b`](https://github.com/NixOS/nixpkgs/commit/7aeb2ef1c808ca9cd476b3351bd2dc144b2f600b)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/38053298235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/mbxys31cc54mm3xjn005anxi5ayll6qh-task-keeper-0.35.6 \
  /nix/store/cv0pnzrx2qgfp3w6hkwwcdqv8bww1l7f-task-keeper-justfile-test \
  /nix/store/84ivvvlq7n9nsq8vjsifycyd51ki5n0l-task-keeper-makefile-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m57l2v058wnz9h31kz4ni8kf1pdcv5hm-task-keeper-makefile-test \
  /nix/store/k9yzr556x8x8lq8ikjvssc6kl2xdcy7n-task-keeper-0.35.6 \
  /nix/store/6s3dgbdq8492k5z54bspdb882s64afls-task-keeper-justfile-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/x525f3psgi0b9vw0553w9378rl8sm773-task-keeper-makefile-test \
  /nix/store/53ink93m0ddx630yjd7mjhdv7rry2vrg-task-keeper-0.35.6 \
  /nix/store/z423n6baxqd3n2c90zzp3cm86gw35mqj-task-keeper-justfile-test
```
---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- task-keeper.tests.makefile
- task-keeper.tests.justfile

  :white_check_mark: 1 package built:

- task-keeper

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- task-keeper.tests.makefile
- task-keeper.tests.justfile

  :white_check_mark: 1 package built:

- task-keeper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 tests built:

- task-keeper.tests.justfile
- task-keeper.tests.makefile

  :white_check_mark: 1 package built:

- task-keeper
