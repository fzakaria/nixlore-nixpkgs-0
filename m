From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 37.0.2 -> 38.0.1
Date: Mon, 20 Oct 2025 17:33:52 +0000
Message-ID: <453909.c3423085064@nixpkgs.nixlore.dev>
In-Reply-To: <453909@nixpkgs.nixlore.dev>
References: <453909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453909#issuecomment-3423085064
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453909`
Commit: [`7246a08cd73a8285d6fa8c65a15e1c5c1db7d982`](https://github.com/NixOS/nixpkgs/commit/7246a08cd73a8285d6fa8c65a15e1c5c1db7d982) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7246a08cd73a8285d6fa8c65a15e1c5c1db7d982..pull/453909/head))
Merge: [`9297223f626de4aa27cf7fe1f88860f8b73eef58`](https://github.com/NixOS/nixpkgs/commit/9297223f626de4aa27cf7fe1f88860f8b73eef58)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18659418492

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/iak96vxnyzdx4cm6fc3fxm9i1frq0kb7-wasmtime-38.0.1 \
  /nix/store/r1k06lsqjhz2xskllvfpms26v2lcz604-wasmtime-38.0.1-dev \
  /nix/store/dii43qxgkxraal75jgc3dmm89mfac5qh-wasmtime-38.0.1-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453909-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/77mzjjbpcxs70vd0rl1p1677siz0hd20-wasmtime-38.0.1 \
  /nix/store/0bmqjwd3nkgzqi1vhzx4ygzsy8ikhf9w-wasmtime-38.0.1-dev \
  /nix/store/j8wi64dlr3i9v63jxzbnfwalnjrrajh8-wasmtime-38.0.1-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/ik62j1sazh7sgpasdmg9fbzw5rrcpjb6-wasmtime-38.0.1 \
  /nix/store/y39clqkx853azdaf1d5604qhpxlvy2wa-wasmtime-38.0.1-dev \
  /nix/store/l9zpjccq6bq77mr7ck9929hgxxvfh4ds-wasmtime-38.0.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/cwfrcpm2kmv7riwf65008v7m0gkm7rv2-wasmtime-38.0.1 \
  /nix/store/75sajyrqrqyn0i4swnizsm8z12ri3lak-wasmtime-38.0.1-dev \
  /nix/store/r294lmn1b84kxvbyhhp7rai1d8cw8i0x-wasmtime-38.0.1-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib
