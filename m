From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeprecate: 0.9.0 -> 0.14.0
Date: Sun, 25 Oct 2026 13:17:51 +0000
Message-ID: <536542.c6398135299@nixpkgs.nixlore.dev>
In-Reply-To: <536542@nixpkgs.nixlore.dev>
References: <536542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536542#issuecomment-6398135299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536542`
Commit: [`4b1f95f6f99dd8b1e367eee7c33d38cd36659d98`](https://github.com/NixOS/nixpkgs/commit/4b1f95f6f99dd8b1e367eee7c33d38cd36659d98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b1f95f6f99dd8b1e367eee7c33d38cd36659d98..pull/536542/head))
Merge: [`67b832bd816f774b782e0837dc5b0a7bd7b390d6`](https://github.com/NixOS/nixpkgs/commit/67b832bd816f774b782e0837dc5b0a7bd7b390d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40191030965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpk5j95yqs5yyi21pf77yrv11h17f5s9-python3.13-pyDeprecate-0.14.0-dist \
  /nix/store/sxj66g3qac4nr4zzzlzqzz5x9xxhhn3v-python3.14-pyDeprecate-0.14.0-dist \
  /nix/store/l2pb6gxir6rm7371wcv5dzzys0scrya0-python3.13-pyDeprecate-0.14.0 \
  /nix/store/hy11zgj3x07kcax1vnax29dmn78fm53z-python3.14-pyDeprecate-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6jj2fk3b3zj73ji5dm8i3v615m3fxpf-python3.14-pyDeprecate-0.14.0 \
  /nix/store/f7yqbvvp5nmgm1ja8y97afxw3l5waw7h-python3.13-pyDeprecate-0.14.0-dist \
  /nix/store/acp8y06cbsr1ybdmkca432za1skxqcg2-python3.13-pyDeprecate-0.14.0 \
  /nix/store/vc4jrpj0917brx5b9m5vindr6332zqm3-python3.14-pyDeprecate-0.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n86h8sjmpaigz9pfvjlvq0i2ly00mgy5-python3.13-pyDeprecate-0.14.0 \
  /nix/store/gcnlzqj69b5cz1b3dmxhxw71qwg9a0dm-python3.14-pyDeprecate-0.14.0-dist \
  /nix/store/cz7mw70s51xydh2wz4rizmsszp9kyg5n-python3.13-pyDeprecate-0.14.0-dist \
  /nix/store/9n470xy14fmr7an0v86dk01xzbc87h5w-python3.14-pyDeprecate-0.14.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.supervision
- python313Packages.trackers
- python314Packages.supervision
- python314Packages.trackers

  :white_check_mark: 2 packages built:

- python313Packages.pydeprecate
- python314Packages.pydeprecate

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.supervision
- python313Packages.trackers
- python314Packages.supervision
- python314Packages.trackers

  :white_check_mark: 2 packages built:

- python313Packages.pydeprecate
- python314Packages.pydeprecate

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.supervision
- python313Packages.trackers
- python314Packages.supervision
- python314Packages.trackers

  :white_check_mark: 2 packages built:

- python313Packages.pydeprecate
- python314Packages.pydeprecate
