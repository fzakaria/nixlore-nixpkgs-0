From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: 1.4.1 -> 1.5.0
Date: Fri, 27 Nov 2026 04:22:30 +0000
Message-ID: <593822.c7209746477@nixpkgs.nixlore.dev>
In-Reply-To: <593822@nixpkgs.nixlore.dev>
References: <593822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593822#issuecomment-7209746477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593822`
Commit: [`5c64aa17a4c296c342998b9a19558b110a1f4d4c`](https://github.com/NixOS/nixpkgs/commit/5c64aa17a4c296c342998b9a19558b110a1f4d4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c64aa17a4c296c342998b9a19558b110a1f4d4c..pull/593822/head))
Merge: [`66f8c13e92921ce9556f717138429f3670f57453`](https://github.com/NixOS/nixpkgs/commit/66f8c13e92921ce9556f717138429f3670f57453)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938478898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x5wsn6kxn8xdhg3n1nk4jl49r09jyhn-matcha-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ixkslrvxpinzrvbccvzl995045rq0wm-matcha-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0h0cccvdsh8fa4gq15iz2w4nnfa4ip6-matcha-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matcha

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matcha

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matcha
