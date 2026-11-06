From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ouman-eh-800-api: 1.1.0 -> 2.0.0
Date: Fri, 06 Nov 2026 03:36:52 +0000
Message-ID: <582867.c6676193691@nixpkgs.nixlore.dev>
In-Reply-To: <582867@nixpkgs.nixlore.dev>
References: <582867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582867#issuecomment-6676193691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582867`
Commit: [`418ac3023b5ac05c35c7ced6c478924fe9c688c6`](https://github.com/NixOS/nixpkgs/commit/418ac3023b5ac05c35c7ced6c478924fe9c688c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/418ac3023b5ac05c35c7ced6c478924fe9c688c6..pull/582867/head))
Merge: [`dad12776f58d84f683967b8eda894d68bed26e9b`](https://github.com/NixOS/nixpkgs/commit/dad12776f58d84f683967b8eda894d68bed26e9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42157327245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfajvnwmxb5i7jik4jw7hjjzi6m88mbs-python3.14-ouman-eh-800-api-2.0.0-dist \
  /nix/store/7ms9jkg971af29b5bg0z5pcfxx2g23mr-python3.14-ouman-eh-800-api-2.0.0 \
  /nix/store/fhm87fdvprnf46iacdpsijf7flb9f8b9-python3.13-ouman-eh-800-api-2.0.0-dist \
  /nix/store/ln2186ywcgjzdncj2qyf7v00ckzhkpbq-python3.13-ouman-eh-800-api-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vrj7fafb21p7jx122axn3dwz156wf8v-python3.14-ouman-eh-800-api-2.0.0 \
  /nix/store/c1k5ws6z7y42yvjqjry6jqc2dffm8dqf-python3.13-ouman-eh-800-api-2.0.0-dist \
  /nix/store/yf9i9al4adkfcnrfqms7yjab7cgjjd21-python3.14-ouman-eh-800-api-2.0.0-dist \
  /nix/store/gj251qb6fjkpi6hcs0y2lk6i2zz5bbdj-python3.13-ouman-eh-800-api-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8v49k3jhwy0hyjp2rncanlf8n9wzfl57-python3.14-ouman-eh-800-api-2.0.0-dist \
  /nix/store/dnwysnvvba38nhqkvi6r6q31qz070qb3-python3.14-ouman-eh-800-api-2.0.0 \
  /nix/store/jdix5s2qdcsl2wv9r0myn1f0kzsf2mx8-python3.13-ouman-eh-800-api-2.0.0-dist \
  /nix/store/d2ag3i6rz1dswj8vcbqldc8b5z0xlwpa-python3.13-ouman-eh-800-api-2.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.ouman_eh_800

  :white_check_mark: 2 packages built:

- python314Packages.ouman-eh-800-api
- python313Packages.ouman-eh-800-api

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.ouman_eh_800

  :white_check_mark: 2 packages built:

- python314Packages.ouman-eh-800-api
- python313Packages.ouman-eh-800-api

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.ouman-eh-800-api
- python314Packages.ouman-eh-800-api
