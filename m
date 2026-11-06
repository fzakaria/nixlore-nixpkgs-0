From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.30.0 -> 0.30.4
Date: Fri, 06 Nov 2026 03:05:17 +0000
Message-ID: <583573.c6675734192@nixpkgs.nixlore.dev>
In-Reply-To: <583573@nixpkgs.nixlore.dev>
References: <583573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583573#issuecomment-6675734192
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583573`
Commit: [`e116774339c85b3e95e7d14cb8ab7ee58246a2c8`](https://github.com/NixOS/nixpkgs/commit/e116774339c85b3e95e7d14cb8ab7ee58246a2c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e116774339c85b3e95e7d14cb8ab7ee58246a2c8..pull/583573/head))
Merge: [`dc10f25ac919f275f4507e971312e714f92d2651`](https://github.com/NixOS/nixpkgs/commit/dc10f25ac919f275f4507e971312e714f92d2651)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145772407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hc12xlwhaq5hjv6vs0x9ri4aw89bsmj-warpgate-0.30.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11yyrwihfv1xn9hsjz52krg0j5nxqcnc-warpgate-0.30.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5izhcb3xjq01w07j4gwc2pragy83w15-warpgate-0.30.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warpgate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warpgate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- warpgate
