From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 0-unstable-2026-08-07 -> 0-unstable-2026-11-26
Date: Fri, 27 Nov 2026 10:28:30 +0000
Message-ID: <593995.c7215927226@nixpkgs.nixlore.dev>
In-Reply-To: <593995@nixpkgs.nixlore.dev>
References: <593995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593995#issuecomment-7215927226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593995`
Commit: [`fea9ae457f95307cec48717b049a2b1d38195ab4`](https://github.com/NixOS/nixpkgs/commit/fea9ae457f95307cec48717b049a2b1d38195ab4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fea9ae457f95307cec48717b049a2b1d38195ab4..pull/593995/head))
Merge: [`1926264c4006d67adf47ff58ea8ccf032cd022b9`](https://github.com/NixOS/nixpkgs/commit/1926264c4006d67adf47ff58ea8ccf032cd022b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980684608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwjpprg40wpzcdwp5rq5x063wbr6m0sc-eduke32-0-unstable-2026-11-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkcrzyzhxdjm59g9syc6l0sv720y5kk1-eduke32-0-unstable-2026-11-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6a43h35rksdh9fkfxnmai3jbgskr96pv-eduke32-0-unstable-2026-11-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eduke32

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eduke32

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eduke32
