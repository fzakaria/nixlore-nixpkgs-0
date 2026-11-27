From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsure: 0.5.0-unstable-2026-11-12 -> 0-unstable-2026-11-14
Date: Fri, 27 Nov 2026 07:21:18 +0000
Message-ID: <593670.c7212389996@nixpkgs.nixlore.dev>
In-Reply-To: <593670@nixpkgs.nixlore.dev>
References: <593670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593670#issuecomment-7212389996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593670`
Commit: [`fec04bea16b2324ab681fd200a0bd028509ed29b`](https://github.com/NixOS/nixpkgs/commit/fec04bea16b2324ab681fd200a0bd028509ed29b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fec04bea16b2324ab681fd200a0bd028509ed29b..pull/593670/head))
Merge: [`9de0533e40465662e69a42f8cfd694f7403a1a94`](https://github.com/NixOS/nixpkgs/commit/9de0533e40465662e69a42f8cfd694f7403a1a94)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942802232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9skn4n9hn0r71j7mafkq9lzlp2dpg8s-unsure-0-unstable-2026-11-14 \
  /nix/store/2hbc5qwmg08w0l3x8xv8gjnrmqph83bp-unsure-0-unstable-2026-11-14-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wb8sgjbjl2mhh89s04bwcwwr90rfnlh-unsure-0-unstable-2026-11-14-pubcache \
  /nix/store/29mzkhykxrd2y7c8q0q881l6cjk116g9-unsure-0-unstable-2026-11-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ygwx1wail3i35a1rysg4h1vm859vmps-unsure-0-unstable-2026-11-14-pubcache \
  /nix/store/mhrm05lnl1yj532xsd9mwicsc6pjccd3-unsure-0-unstable-2026-11-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unsure

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unsure

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unsure
