From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conda-package-streaming: 0.12.0 -> 0.13.0
Date: Sat, 24 Oct 2026 22:01:26 +0000
Message-ID: <539685.c6390071964@nixpkgs.nixlore.dev>
In-Reply-To: <539685@nixpkgs.nixlore.dev>
References: <539685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539685#issuecomment-6390071964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539685 --eval local`
Commit: [`31ffba0bf902ee04738ebf8a521e2b95d9ddb890`](https://github.com/NixOS/nixpkgs/commit/31ffba0bf902ee04738ebf8a521e2b95d9ddb890) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31ffba0bf902ee04738ebf8a521e2b95d9ddb890..pull/539685/head))
Merge: [`058152beacdde309d873829a1120511af7740cb6`](https://github.com/NixOS/nixpkgs/commit/058152beacdde309d873829a1120511af7740cb6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40135071288/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fyplkgnm1ghihdjjg97ai58w5l5n255-python3.14-conda-package-handling-2.4.0-dist \
  /nix/store/5mv8qahbplssbydy7y813zy227hmrcsq-python3.14-conda-26.5.2 \
  /nix/store/zd93a9dg8djbm83ay7q4ncxvizxc78mm-python3.14-conda-package-streaming-0.13.0-dist \
  /nix/store/72pgpz4rv0ns72pri8imq0yzk0mzxnw7-python3.14-conda-26.5.2-dist \
  /nix/store/xlylg3f5mc1kd8i79q3n0rif8g9nz3mc-python3.14-conda-package-handling-2.4.0 \
  /nix/store/15y943qislhngsjl6qqzyim2ga5d2fdh-python3.14-conda-package-streaming-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33mq56gyzdzm4r3ydl3crazx9mvzq5pp-python3.14-conda-package-handling-2.4.0 \
  /nix/store/ggyamx5y6liadplc1dabszzwjsyslfzq-python3.14-conda-package-handling-2.4.0-dist \
  /nix/store/yr7yw8madf87zg7sig39y288dnj5gdpc-python3.14-conda-package-streaming-0.13.0-dist \
  /nix/store/4llw9p3z33lqligvh0m1vxa3xhz0750z-python3.14-conda-26.5.2-dist \
  /nix/store/h9hgn8h02gip9ds1drrlf4z7rw25fsd6-python3.14-conda-26.5.2 \
  /nix/store/9n4ywm0dvvj6rrd3ihr75yzypg3yq84b-python3.14-conda-package-streaming-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ralqpgzjiwnw7x7y6b8srz81nq85af2m-python3.14-conda-26.5.2 \
  /nix/store/5x6pjnjwpmsgwhprmlbh34ikj93qvlay-python3.14-conda-package-streaming-0.13.0-dist \
  /nix/store/aqr6j4f57kgialx8rhz3p6v0lidmv1vm-python3.14-conda-26.5.2-dist \
  /nix/store/qcmh3x8fbh1y4a0h794f87ibn3dbwnn7-python3.14-conda-package-handling-2.4.0 \
  /nix/store/4xkhsmkm3pil44707i4jscz0a2ci9lqx-python3.14-conda-package-handling-2.4.0-dist \
  /nix/store/sa93wkgzpdh0vyy7b4z0c0wimnbh95y5-python3.14-conda-package-streaming-0.13.0
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.conda-package-streaming
- python313Packages.conda-package-handling
- python313Packages.conda

  :white_check_mark: 3 packages built:

- python314Packages.conda-package-handling
- python314Packages.conda-package-streaming
- python314Packages.conda

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.conda-package-streaming
- python313Packages.conda-package-handling
- python313Packages.conda

  :white_check_mark: 3 packages built:

- python314Packages.conda-package-handling
- python314Packages.conda-package-streaming
- python314Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.conda
- python313Packages.conda-package-handling
- python313Packages.conda-package-streaming

  :white_check_mark: 3 packages built:

- python314Packages.conda
- python314Packages.conda-package-handling
- python314Packages.conda-package-streaming
