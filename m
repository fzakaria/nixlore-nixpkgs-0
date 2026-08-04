From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: 0.33.0 -> 0.35.3
Date: Tue, 04 Aug 2026 11:10:58 +0000
Message-ID: <549050.c5178187470@nixpkgs.nixlore.dev>
In-Reply-To: <549050@nixpkgs.nixlore.dev>
References: <549050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549050#issuecomment-5178187470
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549050 -p task-keeper -p task-keeper.tests`
Commit: [`2a134f4ada115e417f8cf3cc6f1c1ebde056fbf7`](https://github.com/NixOS/nixpkgs/commit/2a134f4ada115e417f8cf3cc6f1c1ebde056fbf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a134f4ada115e417f8cf3cc6f1c1ebde056fbf7..pull/549050/head))
Merge: [`037fd12d0090c9b2c9c9f0f3efb16c69f55aa990`](https://github.com/NixOS/nixpkgs/commit/037fd12d0090c9b2c9c9f0f3efb16c69f55aa990)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/30903009319/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qwrh62qsi3wbqcawkbiczckwgffy8dql-task-keeper-makefile-test \
  /nix/store/k0xc1pc49xw88lky6nac12aphfq7i70q-task-keeper-justfile-test \
  /nix/store/9g0bfhvwpcn46v6r388y37ki363mzlcb-task-keeper-0.35.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hyn1a880z0gmxpfvfxzhwwvs4fjmibqs-task-keeper-0.35.3 \
  /nix/store/rj137cyyj3dsbrqak1lxqlkjg96f28z2-task-keeper-makefile-test \
  /nix/store/i7g9yqz69y4fxs08f0xxpyhp2rc7jbjs-task-keeper-justfile-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/gh3swymg3f33ysqh59kh3w4w8s7fvj00-task-keeper-makefile-test \
  /nix/store/gssnxpj02dfydv4621mkmwr2b1rnnsnf-task-keeper-0.35.3 \
  /nix/store/vb0kayi5pnl8jp2dy1f83l2hdpbkw9z2-task-keeper-justfile-test
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- task-keeper
- task-keeper.tests.justfile
- task-keeper.tests.makefile

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- task-keeper
- task-keeper.tests.justfile
- task-keeper.tests.makefile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- task-keeper
- task-keeper.tests.justfile
- task-keeper.tests.makefile
