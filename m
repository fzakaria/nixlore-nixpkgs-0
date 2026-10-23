From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protobuf-py-ext: 0.3.0 -> 0.7.0
Date: Fri, 23 Oct 2026 09:58:29 +0000
Message-ID: <554131.c6362325664@nixpkgs.nixlore.dev>
In-Reply-To: <554131@nixpkgs.nixlore.dev>
References: <554131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554131#issuecomment-6362325664
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554131`
Commit: [`e84cac0923e950e372c8a6202c238a4c5c0a3d1b`](https://github.com/NixOS/nixpkgs/commit/e84cac0923e950e372c8a6202c238a4c5c0a3d1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e84cac0923e950e372c8a6202c238a4c5c0a3d1b..pull/554131/head))
Merge: [`c70d0c15832206927dd0fc51fc8215af9fc6e297`](https://github.com/NixOS/nixpkgs/commit/c70d0c15832206927dd0fc51fc8215af9fc6e297)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39934035735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8v5plg9khbsiw57qvpyqbbq2fk0580di-python3.14-protobuf-py-ext-0.6.0-dist \
  /nix/store/1il1h7939g1s6q6zbq01r3n88bd17wcb-python3.14-protobuf-py-ext-0.6.0 \
  /nix/store/izzzfchrhvawbp65b583z8max9b55c68-python3.13-protobuf-py-ext-0.6.0 \
  /nix/store/ln4whnb6i33nkji859d8z13a8r6mgzfj-python3.13-protobuf-py-ext-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xav6i8g1n0p45410h6953y82zx7j38ll-python3.14-protobuf-py-ext-0.6.0 \
  /nix/store/wm51zwxbphw1sqryl2p210bjalgrmfsx-python3.13-protobuf-py-ext-0.6.0 \
  /nix/store/v7b7hwmldzax3f2zs3py4pmpdlag9bma-python3.13-protobuf-py-ext-0.6.0-dist \
  /nix/store/dnazj3mzd735f42xlqig8dnk2k4h93qv-python3.14-protobuf-py-ext-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnyvj2kyv9768k5hslg6b13kwxyrs112-python3.13-protobuf-py-ext-0.6.0-dist \
  /nix/store/nfdsv2mkvs5nh8mz4rm1xflqdck27jyh-python3.14-protobuf-py-ext-0.6.0 \
  /nix/store/fixyxzzh3wd9fybfrxy4psbm1r0sds5k-python3.13-protobuf-py-ext-0.6.0 \
  /nix/store/7xyiknxr22kkhpgqn38frb48542y82wp-python3.14-protobuf-py-ext-0.6.0-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext
