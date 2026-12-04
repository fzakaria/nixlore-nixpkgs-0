From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: 6.0.0-rc.23 -> 6.0.0-rc.24
Date: Fri, 04 Dec 2026 22:51:13 +0000
Message-ID: <597000.c7426412459@nixpkgs.nixlore.dev>
In-Reply-To: <597000@nixpkgs.nixlore.dev>
References: <597000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597000#issuecomment-7426412459
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597000 --tests`
Commit: [`b277dffdd15001fb5fea6fa6300b46439542937c`](https://github.com/NixOS/nixpkgs/commit/b277dffdd15001fb5fea6fa6300b46439542937c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b277dffdd15001fb5fea6fa6300b46439542937c..pull/597000/head))
Merge: [`8773461c673bf112c554801e3e7ea6a910224c38`](https://github.com/NixOS/nixpkgs/commit/8773461c673bf112c554801e3e7ea6a910224c38)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/47420572458/attempts/4

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/9r0fbsn0fqzid6icwgglmyi55iad6wz6-yarn-zpm-6.0.0-rc.24 \
  /nix/store/dq1a5gy044p6yii2gjfkkd0pfg6zyn3l-yarn-zpm-simple-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/5s5qflr917ylwybcr74x4b88javrdyly-yarn-zpm-simple-test \
  /nix/store/0f00nizf0fb1x835nm2ichrqskp045xq-yarn-zpm-6.0.0-rc.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/99c7i6d5899wzzs8i63cfq91ci28mq1z-yarn-zpm-simple-test \
  /nix/store/123d3w7jckn3hjhsjrj4nf1wvgvp5mjz-yarn-zpm-6.0.0-rc.24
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
