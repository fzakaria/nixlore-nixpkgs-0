From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bolero: 0.13.4 -> 0.13.5
Date: Wed, 21 Oct 2026 08:52:11 +0000
Message-ID: <570351.c6311991202@nixpkgs.nixlore.dev>
In-Reply-To: <570351@nixpkgs.nixlore.dev>
References: <570351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570351#issuecomment-6311991202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570351`
Commit: [`70f9fa1cc2684b847f45e6918e42ca8cd402e6aa`](https://github.com/NixOS/nixpkgs/commit/70f9fa1cc2684b847f45e6918e42ca8cd402e6aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70f9fa1cc2684b847f45e6918e42ca8cd402e6aa..pull/570351/head))
Merge: [`49ec7b561fb57d0075c0cd9817d32170511dcc5b`](https://github.com/NixOS/nixpkgs/commit/49ec7b561fb57d0075c0cd9817d32170511dcc5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39571939544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00n2mhj87kkrr6h0h0qvhgslzl2j9wrd-cargo-bolero-0.13.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dhx87jz1w6bmz3y3wvq2m6jyqv1xbpj1-cargo-bolero-0.13.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36xrnns2ndka1qn6f4c37cvp3z5xhpbb-cargo-bolero-0.13.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-bolero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-bolero

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-bolero
