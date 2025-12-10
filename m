From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.osrf-pycommon: init at 2.1.7
Date: Wed, 10 Dec 2025 09:15:02 +0000
Message-ID: <432464.c3636100062@nixpkgs.nixlore.dev>
In-Reply-To: <432464@nixpkgs.nixlore.dev>
References: <432464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432464#issuecomment-3636100062
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432464`
Commit: [`2810879026e25dbbce0bd1206de27ec103831986`](https://github.com/NixOS/nixpkgs/commit/2810879026e25dbbce0bd1206de27ec103831986) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2810879026e25dbbce0bd1206de27ec103831986..pull/432464/head))
Merge: [`6fcbcbfa47454f039c647e53d19ed3608f37a3e8`](https://github.com/NixOS/nixpkgs/commit/6fcbcbfa47454f039c647e53d19ed3608f37a3e8)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20093153327

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432464-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/98xf5ifm4d1sfhd3dldzw1nk669924gv-python3.12-osrf-pycommon-2.1.7 \
  /nix/store/vzbqd416lwmbgdzm9p1yl2wv5j2qid3j-python3.12-osrf-pycommon-2.1.7-dist \
  /nix/store/m9mmf9fz0qcf7vsrwssxn9hdbf8ilbv8-python3.13-osrf-pycommon-2.1.7 \
  /nix/store/27sgszz9ihahqx5q69h3yar368hsgv61-python3.13-osrf-pycommon-2.1.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432464-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/y7n5mdazfsdwrlvbdcjlwkibks2a2xy9-python3.12-osrf-pycommon-2.1.7 \
  /nix/store/nxqjyf97x5fpn6v8rcxi7nkqr9pg9zy0-python3.12-osrf-pycommon-2.1.7-dist \
  /nix/store/5iw5mv0phnnz25ywrmwrb2a0p969jpvs-python3.13-osrf-pycommon-2.1.7 \
  /nix/store/m7bxp4wk2ykdv31b4ryf096z4r4mzwjh-python3.13-osrf-pycommon-2.1.7-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432464-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/jjrf298m67d6mgfa8zz5f6zidn3y9c4w-python3.12-osrf-pycommon-2.1.7 \
  /nix/store/8hbr1vzgybs8z027gfg5xmjg0zz262n5-python3.12-osrf-pycommon-2.1.7-dist \
  /nix/store/4bj7sbw9jc1fpqm1hmnxg1c8c4v5h26w-python3.13-osrf-pycommon-2.1.7 \
  /nix/store/zy6rcs4cnsk0w8v68crdqgy0q2r1bnhc-python3.13-osrf-pycommon-2.1.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432464-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/7mibb44vd23z275hzymis861f6wn2xk1-python3.12-osrf-pycommon-2.1.7 \
  /nix/store/g669nlj4j2lndjng4lq7mwnh0dx34v99-python3.12-osrf-pycommon-2.1.7-dist \
  /nix/store/4hx8zx2b0wf5kdl7ac5a11l3p7xyclck-python3.13-osrf-pycommon-2.1.7 \
  /nix/store/w3snmk2qy6br5dms5b6bky5aamkpy8bb-python3.13-osrf-pycommon-2.1.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.osrf-pycommon
- python312Packages.osrf-pycommon.dist
- python313Packages.osrf-pycommon
- python313Packages.osrf-pycommon.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.osrf-pycommon
- python312Packages.osrf-pycommon.dist
- python313Packages.osrf-pycommon
- python313Packages.osrf-pycommon.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.osrf-pycommon
- python312Packages.osrf-pycommon.dist
- python313Packages.osrf-pycommon
- python313Packages.osrf-pycommon.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.osrf-pycommon
- python312Packages.osrf-pycommon.dist
- python313Packages.osrf-pycommon
- python313Packages.osrf-pycommon.dist
