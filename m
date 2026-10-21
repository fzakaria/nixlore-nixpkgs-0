From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freescout: 1.8.241 -> 1.8.250
Date: Wed, 21 Oct 2026 07:10:37 +0000
Message-ID: <570581.c6310251341@nixpkgs.nixlore.dev>
In-Reply-To: <570581@nixpkgs.nixlore.dev>
References: <570581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570581#issuecomment-6310251341
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570581`
Commit: [`2c2b659173e2517b617fbd049d08cce5b5ec1624`](https://github.com/NixOS/nixpkgs/commit/2c2b659173e2517b617fbd049d08cce5b5ec1624) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c2b659173e2517b617fbd049d08cce5b5ec1624..pull/570581/head))
Merge: [`2de849c576abfdcd352f44ca7b383d6535b124b5`](https://github.com/NixOS/nixpkgs/commit/2de849c576abfdcd352f44ca7b383d6535b124b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39559716101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bcbhi0swi372qcx2q5wsjid1y08i1war-freescout-1.8.247
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14klfljq5l4qrx42cpqm4mi9qq219k0l-freescout-1.8.247
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lagm4knwl6q8vl29x3xpkn69pwz6z2ds-freescout-1.8.247
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freescout
