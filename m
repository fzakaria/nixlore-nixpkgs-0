From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: 6.0.0-rc.19 -> 6.0.0-rc.22
Date: Wed, 30 Sep 2026 18:53:42 +0000
Message-ID: <568681.c5917653450@nixpkgs.nixlore.dev>
In-Reply-To: <568681@nixpkgs.nixlore.dev>
References: <568681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568681#issuecomment-5917653450
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568681 -p yarn-zpm -p yarn-zpm.tests`
Commit: [`da0529917e54805d068f6813632a74a381fee1f0`](https://github.com/NixOS/nixpkgs/commit/da0529917e54805d068f6813632a74a381fee1f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da0529917e54805d068f6813632a74a381fee1f0..pull/568681/head))
Merge: [`654ebc1eb727dfc8c97885c80c1ac9645ea8ad4d`](https://github.com/NixOS/nixpkgs/commit/654ebc1eb727dfc8c97885c80c1ac9645ea8ad4d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/36758767908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/9s6gkjhdx2hjfm58hzynz2akxk52vy4h-yarn-zpm-simple-test \
  /nix/store/rd718r2ha68yymvbxnw678v14rc18h0v-yarn-zpm-6.0.0-rc.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/v8jpsz9q5iz9lsndpkmmxkj88jy70k4j-yarn-zpm-6.0.0-rc.22 \
  /nix/store/8cq6pqa08icn8jn357a1m52n5dppb07h-yarn-zpm-simple-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jvyibpj6rh6q2a6nfy63ngj4c0ldiwp5-yarn-zpm-simple-test \
  /nix/store/a3kvgng0543gjs4w18hr4ga9d1qi3vcw-yarn-zpm-6.0.0-rc.22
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
