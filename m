From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defuddle: 0.19.6 -> untagged-a48a23dbc4e902c144b3
Date: Tue, 24 Nov 2026 05:11:34 +0000
Message-ID: <592328.c7122711604@nixpkgs.nixlore.dev>
In-Reply-To: <592328@nixpkgs.nixlore.dev>
References: <592328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592328#issuecomment-7122711604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592328`
Commit: [`6b0d7c0660ad01d59dd9f55e9085ca0f7ff5d317`](https://github.com/NixOS/nixpkgs/commit/6b0d7c0660ad01d59dd9f55e9085ca0f7ff5d317) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b0d7c0660ad01d59dd9f55e9085ca0f7ff5d317..pull/592328/head))
Merge: [`0b7fd270e6983a9f64c7ab1ecc510eb821b99c82`](https://github.com/NixOS/nixpkgs/commit/0b7fd270e6983a9f64c7ab1ecc510eb821b99c82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45329923861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fz2bq6wqih1ngj6017ysciz3y3f3062-defuddle-untagged-a48a23dbc4e902c144b3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sr7i7bpiricmv5aksavvjc70i6ddgh0p-defuddle-untagged-a48a23dbc4e902c144b3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j36kjaxx2z62d4y5widdvdx289yp7bv8-defuddle-untagged-a48a23dbc4e902c144b3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- defuddle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- defuddle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- defuddle
