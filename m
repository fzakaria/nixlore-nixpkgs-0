From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 38.0.3 -> 39.0.1, adjust update script
Date: Thu, 20 Nov 2025 17:25:14 +0000
Message-ID: <461785.c3559221312@nixpkgs.nixlore.dev>
In-Reply-To: <461785@nixpkgs.nixlore.dev>
References: <461785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461785#issuecomment-3559221312
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461785`
Commit: [`b75a8880d90f1fb36cc0b67faa6e3efa84098fb3`](https://github.com/NixOS/nixpkgs/commit/b75a8880d90f1fb36cc0b67faa6e3efa84098fb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b75a8880d90f1fb36cc0b67faa6e3efa84098fb3..pull/461785/head))
Merge: [`1441e71be33c3133e8df4b03236e764cca052b5c`](https://github.com/NixOS/nixpkgs/commit/1441e71be33c3133e8df4b03236e764cca052b5c)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/19544891212

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461785-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/1rcy04hp2gqz7mr2xfjyl8jwx47gwqn6-wasmtime-39.0.0 \
  /nix/store/z0w85j4q01l8a7m6s3b3zj0fi7akqa3i-wasmtime-39.0.0-dev \
  /nix/store/wdhdz700yqljqy23wqqz2q38yhqixrj5-wasmtime-39.0.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461785-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/d75aprm2ph7k0asdy1z0bn89pkgi5m5q-wasmtime-39.0.0 \
  /nix/store/2kwv701xlkpzxrs2xjknk84apjd138v3-wasmtime-39.0.0-dev \
  /nix/store/3dm754k8qv5kx69zcyqb2mmw970lrm9h-wasmtime-39.0.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461785-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/nwwd7g1806lnq24vrj05vn3x3vy0w6m0-wasmtime-39.0.0 \
  /nix/store/zph09njg6lw02f40521nng60z81zc2iw-wasmtime-39.0.0-dev \
  /nix/store/m576jgkdvw4mgcnqwmc4061wqhm5pqsz-wasmtime-39.0.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461785-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/4k9gkzz9dfimm8xxz6rnvvx9cg86mi77-wasmtime-39.0.0 \
  /nix/store/h6sh379a5ag6xs2z2b9a4cmsbr37cwhw-wasmtime-39.0.0-dev \
  /nix/store/mkd2vxh237f0gssbrv348nfzzak6fw8d-wasmtime-39.0.0-lib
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib
