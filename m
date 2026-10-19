From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.33.2 -> 0.34.0
Date: Mon, 19 Oct 2026 10:48:18 +0000
Message-ID: <575794.c6265453747@nixpkgs.nixlore.dev>
In-Reply-To: <575794@nixpkgs.nixlore.dev>
References: <575794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575794#issuecomment-6265453747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575794`
Commit: [`7362c2c652aa6623856a8fe7f26d8d36a36c2218`](https://github.com/NixOS/nixpkgs/commit/7362c2c652aa6623856a8fe7f26d8d36a36c2218) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7362c2c652aa6623856a8fe7f26d8d36a36c2218..pull/575794/head))
Merge: [`da547d65af839fa9e7be8b3a667a49a90f7740d8`](https://github.com/NixOS/nixpkgs/commit/da547d65af839fa9e7be8b3a667a49a90f7740d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39238860948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gy1cxvjx4b3a7mrny36z45baf4q0b30l-karakeep-0.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cc0f4z7dhmjp7n4mqygv9hbs98m7mf43-karakeep-0.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- karakeep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- karakeep

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
