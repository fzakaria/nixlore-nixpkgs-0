From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: 1.8.1 -> 1.9.1
Date: Tue, 03 Nov 2026 06:54:23 +0000
Message-ID: <582080.c6597412044@nixpkgs.nixlore.dev>
In-Reply-To: <582080@nixpkgs.nixlore.dev>
References: <582080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582080#issuecomment-6597412044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582080`
Commit: [`0e14fb8d8aba97fabb32eba174241a7322dcc954`](https://github.com/NixOS/nixpkgs/commit/0e14fb8d8aba97fabb32eba174241a7322dcc954) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e14fb8d8aba97fabb32eba174241a7322dcc954..pull/582080/head))
Merge: [`b3c4b5bc873d4176c9931bbd9fc8f34aeacce53d`](https://github.com/NixOS/nixpkgs/commit/b3c4b5bc873d4176c9931bbd9fc8f34aeacce53d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590900603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w36v7f5k5f4ax7nwy6zg94jd6mrwzln9-castor-1.9.1 \
  /nix/store/6piyvc7p71vl2cs78w8w8sj7l3mazydm-castor-1.9.1 \
  /nix/store/8bwihb3mfyyazjqil0xsb308cczsdi5d-castor-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rrbp17h1c37mzlayp6nx6qb4i4j86px-castor-1.9.1 \
  /nix/store/1j4kyc1gvrh3kk19plpmqfinjrlh3fg3-castor-1.9.1 \
  /nix/store/9698srs268qn1il33day3gmnfk6c24kj-castor-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ql4d3djy55lzyx2kh6k2j7mibqr87154-castor-1.9.1 \
  /nix/store/ls3qv4cgsz3nvswzq5yhai3axm62qawq-castor-1.9.1 \
  /nix/store/jgljs6l5kqmhxbba0ayvlzkli0mk7r6n-castor-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- phpPackages.castor (php85Packages.castor)
- php86Packages.castor
- php84Packages.castor

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- phpPackages.castor (php85Packages.castor)
- php86Packages.castor
- php84Packages.castor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php84Packages.castor
- phpPackages.castor (php85Packages.castor)
- php86Packages.castor
