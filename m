From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery-batches: 0.12 -> 0.12.1
Date: Mon, 30 Nov 2026 08:57:48 +0000
Message-ID: <595422.c7273561385@nixpkgs.nixlore.dev>
In-Reply-To: <595422@nixpkgs.nixlore.dev>
References: <595422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595422#issuecomment-7273561385
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595422`
Commit: [`2292e5509dba2e716798709cdd3044223908084b`](https://github.com/NixOS/nixpkgs/commit/2292e5509dba2e716798709cdd3044223908084b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2292e5509dba2e716798709cdd3044223908084b..pull/595422/head))
Merge: [`96a8e2f4c6e75dd1ce9b5103a873d0900df87d19`](https://github.com/NixOS/nixpkgs/commit/96a8e2f4c6e75dd1ce9b5103a873d0900df87d19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384811967/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kwiny3jwylazbdihid89hisi0g65y0m-python3.14-celery-batches-0.12.1-dist \
  /nix/store/x438ahdnm39nzbi9sx63p3rfdzlcz22c-python3.14-celery-batches-0.12.1 \
  /nix/store/jna413nnbqampz9a89b07k3d75wzvvha-python3.13-celery-batches-0.12.1-dist \
  /nix/store/wns888qfw20snpwngiyfb2dnyakdcy4l-python3.13-celery-batches-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hk5l4bmcrdwx7r8wwxfsdp8ln6hrxi0x-python3.14-celery-batches-0.12.1 \
  /nix/store/8qjqjrav91g0lsbrzgcvc892x31bimja-python3.13-celery-batches-0.12.1 \
  /nix/store/cc4c27x48jzzd0b8sfxvnq55gvdkhry5-python3.13-celery-batches-0.12.1-dist \
  /nix/store/rawi2qq7imaj8wm9v47x9r12g4wnrw6k-python3.14-celery-batches-0.12.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw2vxap2nkqlll5bplmsrfr94hlggin4-python3.14-celery-batches-0.12.1-dist \
  /nix/store/rb9skmkypf8203dr52af2a6bvjzp127g-python3.13-celery-batches-0.12.1-dist \
  /nix/store/l8w26f530979kw2xg71iciypk2bibxw1-python3.14-celery-batches-0.12.1 \
  /nix/store/b2ib59qxg688rlik87cbs220vbkz6m92-python3.13-celery-batches-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.celery-batches
- python313Packages.celery-batches

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.celery-batches
- python314Packages.celery-batches

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.celery-batches
- python314Packages.celery-batches
