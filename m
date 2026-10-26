From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 26 Oct 2026 21:40:58 +0000
Message-ID: <576986.c6428006335@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6428006335
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576986`
Commit: [`620c138020d703af7b96a36de2fba71234ce30d7`](https://github.com/NixOS/nixpkgs/commit/620c138020d703af7b96a36de2fba71234ce30d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/620c138020d703af7b96a36de2fba71234ce30d7..pull/576986/head))
Merge: [`3441d7e056a20dcb87e3c95785319e369a308254`](https://github.com/NixOS/nixpkgs/commit/3441d7e056a20dcb87e3c95785319e369a308254)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40405535105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mswrfvyp2h5dih5z3fvnscsri390qp9z-z-library-desktop-3.2.1 \
  /nix/store/axn4bb2fvalxikrsykb16lr32ym4gzf3-xray-26.10.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhfrn0p1nq609shkjwk9qrmdkr6266i8-z-library-desktop-3.2.1 \
  /nix/store/lry7knhd2dalvzcr01vaxac4w90g1wpb-xray-26.10.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zd0yrx9wxn76v8s7a923wfq68v8qcmxk-xray-26.10.21
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- xray
- z-library-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- xray
- z-library-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xray
