From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: 0.55.1 -> 0.56.2
Date: Fri, 06 Nov 2026 09:07:56 +0000
Message-ID: <554968.c6681297450@nixpkgs.nixlore.dev>
In-Reply-To: <554968@nixpkgs.nixlore.dev>
References: <554968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554968#issuecomment-6681297450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 554968`
Commit: [`41ed5602c4435e641bf8ad4453e1165036955d8d`](https://github.com/NixOS/nixpkgs/commit/41ed5602c4435e641bf8ad4453e1165036955d8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41ed5602c4435e641bf8ad4453e1165036955d8d..pull/554968/head))
Merge: [`61eba90bbf938bfd06140443c13e6b7764a4ed55`](https://github.com/NixOS/nixpkgs/commit/61eba90bbf938bfd06140443c13e6b7764a4ed55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42180984639/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kcph36v7nnx7ra8h8sxg75r5v90ip75k-govc-0.56.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wjfgdq2lwvxfm3sxkpzh06w8jalw2xm-govc-0.56.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2mngrl9lj94fvdvb7k4wag0gyq1xphx-govc-0.56.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- govc
