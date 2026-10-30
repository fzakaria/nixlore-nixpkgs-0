From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vdom: 0.3 -> 0.4
Date: Fri, 30 Oct 2026 09:06:32 +0000
Message-ID: <579581.c6519103905@nixpkgs.nixlore.dev>
In-Reply-To: <579581@nixpkgs.nixlore.dev>
References: <579581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579581#issuecomment-6519103905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579581`
Commit: [`ca67eee67f92fecadfb853122a9037443015339d`](https://github.com/NixOS/nixpkgs/commit/ca67eee67f92fecadfb853122a9037443015339d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca67eee67f92fecadfb853122a9037443015339d..pull/579581/head))
Merge: [`6faaf4e86bdc893dfc6711ce3d02206b09545ffc`](https://github.com/NixOS/nixpkgs/commit/6faaf4e86bdc893dfc6711ce3d02206b09545ffc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41029428165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gdm4gpn765zp70rsa2kaw1611vy38vzg-ocaml5.5.1-vdom-0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7anc3raw5szm1vw4w35z5j2m53yn8l8-ocaml5.5.1-vdom-0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kdfzw4vqwllcfrhnn2sajw0h0848yp08-ocaml5.5.1-vdom-0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.vdom (ocamlPackages_latest.vdom)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.vdom (ocamlPackages_latest.vdom)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ocamlPackages.vdom (ocamlPackages_latest.vdom)
