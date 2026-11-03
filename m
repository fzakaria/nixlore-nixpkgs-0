From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunnel: 0.65.1 -> 0.66.0
Date: Tue, 03 Nov 2026 04:16:21 +0000
Message-ID: <582446.c6595308377@nixpkgs.nixlore.dev>
In-Reply-To: <582446@nixpkgs.nixlore.dev>
References: <582446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582446#issuecomment-6595308377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582446`
Commit: [`0f0cdb5dfd0bf3fb3bbf5f940f3c347541cf9ab5`](https://github.com/NixOS/nixpkgs/commit/0f0cdb5dfd0bf3fb3bbf5f940f3c347541cf9ab5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f0cdb5dfd0bf3fb3bbf5f940f3c347541cf9ab5..pull/582446/head))
Merge: [`ad1fee1513ca230b4022744a7c3171ccd1c6f2f3`](https://github.com/NixOS/nixpkgs/commit/ad1fee1513ca230b4022744a7c3171ccd1c6f2f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576706451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyn9l0rv1g0dwa1ncrnhjn7cijndaj01-vunnel-0.66.0 \
  /nix/store/rl0480kx127wx6ms7gyslrs7xd24da9v-vunnel-0.66.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sn264qfyxp82h11w29g3d3hyhy42691g-vunnel-0.66.0-dist \
  /nix/store/wkrn70hcybawywyq6lngpz9r06wzqcd2-vunnel-0.66.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68x96n4i6ciky9v7j7qp8dhrlk71dgyv-vunnel-0.66.0 \
  /nix/store/z57rr7qiaa2m1mgsjc547i5ny8al3fxm-vunnel-0.66.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vunnel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vunnel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vunnel
