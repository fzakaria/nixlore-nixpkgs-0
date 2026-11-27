From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaookctl: 0-unstable-2026-10-08 -> 0-unstable-2026-11-26
Date: Fri, 27 Nov 2026 04:26:39 +0000
Message-ID: <593791.c7209802456@nixpkgs.nixlore.dev>
In-Reply-To: <593791@nixpkgs.nixlore.dev>
References: <593791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593791#issuecomment-7209802456
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593791`
Commit: [`d69e355d28f3f82b43f7d73ec19dfd37cd2cebdd`](https://github.com/NixOS/nixpkgs/commit/d69e355d28f3f82b43f7d73ec19dfd37cd2cebdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d69e355d28f3f82b43f7d73ec19dfd37cd2cebdd..pull/593791/head))
Merge: [`7ac138e20696b425ec8b0df54e2c8c38d1075ac6`](https://github.com/NixOS/nixpkgs/commit/7ac138e20696b425ec8b0df54e2c8c38d1075ac6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939517146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0dp9xj8f2ryyzykhv2fvgv1w9rkpp41-yaookctl-0-unstable-2026-11-26-dist \
  /nix/store/9vlr1cq64q1dm7dxw2ic6j99ayzi2zm9-yaookctl-0-unstable-2026-11-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxslqwkdfl9pv0j8g526qdsv0rnx3li1-yaookctl-0-unstable-2026-11-26-dist \
  /nix/store/hbbz9m0fisbnnqgaqwy75ib6n3rpbw8g-yaookctl-0-unstable-2026-11-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgq94m15xzigsi430maqw41kswm9hpjw-yaookctl-0-unstable-2026-11-26-dist \
  /nix/store/1691rdrih4qs53bywvq3w4xfpjs2qvf0-yaookctl-0-unstable-2026-11-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaookctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaookctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yaookctl
