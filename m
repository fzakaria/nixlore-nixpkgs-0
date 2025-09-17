From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix pkgsStatic build
Date: Wed, 17 Sep 2025 18:38:09 +0000
Message-ID: <443365.c3304147773@nixpkgs.nixlore.dev>
In-Reply-To: <443365@nixpkgs.nixlore.dev>
References: <443365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443365#issuecomment-3304147773
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443365 -p wasmtime -p pkgsStatic.wasmtime`
Commit: [`08ff59ae8495c9b9a9fbd183ed47212db3d5a514`](https://github.com/NixOS/nixpkgs/commit/08ff59ae8495c9b9a9fbd183ed47212db3d5a514) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08ff59ae8495c9b9a9fbd183ed47212db3d5a514..pull/443365/head))
Merge: [`6d1556fbbc3f6b92de56484a0c3c020d74d424a3`](https://github.com/NixOS/nixpkgs/commit/6d1556fbbc3f6b92de56484a0c3c020d74d424a3)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/17805358953

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443365-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/pk1p5q6aaz8k4l638jnxmglvs5xsvldn-wasmtime-static-x86_64-unknown-linux-musl-36.0.2 \
  /nix/store/8laid0iahml5p7fj6fvh50p5rn5w5vga-wasmtime-static-x86_64-unknown-linux-musl-36.0.2-dev \
  /nix/store/1qzhz7v9hy1208yvcqnpf086hjp43040-wasmtime-36.0.2 \
  /nix/store/r3npx1zs18dl177nm1fkzazpbnnm5z74-wasmtime-36.0.2-dev
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443365-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/7sbs62834sidqn4xda7x31ixgzngs2y9-wasmtime-static-aarch64-unknown-linux-musl-36.0.2 \
  /nix/store/rarsqa8agpyr8ih9rk0xw5a8hc0sh6mb-wasmtime-static-aarch64-unknown-linux-musl-36.0.2-dev \
  /nix/store/69m34ymbl1fc69n4pjr3j3xziq48w4j3-wasmtime-36.0.2 \
  /nix/store/mwc7k0hgzira9p8s9biaiw9x7wmlfc8b-wasmtime-36.0.2-dev
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443365-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/1aar8dr2dspf4vwdkqnhnkkiii6llshf-wasmtime-static-x86_64-apple-darwin-36.0.2 \
  /nix/store/qmk3f0jk03b0nqa7n646l89dkfi3ly0n-wasmtime-static-x86_64-apple-darwin-36.0.2-dev \
  /nix/store/bwhwla5d6783ik7msmlfb1m8sdf2gxfj-wasmtime-36.0.2 \
  /nix/store/2hvkqn68y733byb5awa63zjc9wz76kdx-wasmtime-36.0.2-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443365-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/zk6vl5ib4r1wy7ps92xp3mb76ij1asim-wasmtime-static-arm64-apple-darwin-36.0.2 \
  /nix/store/syszjb9wnw9y59m6j4rx632jvsial11w-wasmtime-static-arm64-apple-darwin-36.0.2-dev \
  /nix/store/mndiw81jrf3ks07v34lask24y7zgnq72-wasmtime-36.0.2 \
  /nix/store/n1rrkd23s96l1w3h4xyfz3frpc0334kq-wasmtime-36.0.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pkgsStatic.wasmtime
- pkgsStatic.wasmtime.dev (pkgsStatic.wasmtime.dev.dev)
- wasmtime
- wasmtime.dev (wasmtime.dev.dev)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- pkgsStatic.wasmtime
- pkgsStatic.wasmtime.dev (pkgsStatic.wasmtime.dev.dev)
- wasmtime
- wasmtime.dev (wasmtime.dev.dev)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- pkgsStatic.wasmtime
- pkgsStatic.wasmtime.dev (pkgsStatic.wasmtime.dev.dev)
- wasmtime
- wasmtime.dev (wasmtime.dev.dev)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- pkgsStatic.wasmtime
- pkgsStatic.wasmtime.dev (pkgsStatic.wasmtime.dev.dev)
- wasmtime
- wasmtime.dev (wasmtime.dev.dev)
