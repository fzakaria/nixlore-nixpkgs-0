From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: 1.95 -> 1.97
Date: Thu, 22 Oct 2026 06:29:59 +0000
Message-ID: <569230.c6334347012@nixpkgs.nixlore.dev>
In-Reply-To: <569230@nixpkgs.nixlore.dev>
References: <569230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569230#issuecomment-6334347012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569230`
Commit: [`15079bf25d8e61687ec5a412c56f4b8046f5150c`](https://github.com/NixOS/nixpkgs/commit/15079bf25d8e61687ec5a412c56f4b8046f5150c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15079bf25d8e61687ec5a412c56f4b8046f5150c..pull/569230/head))
Merge: [`36b9eb3d6181d9b8b0f9a3cafadbe65607863e45`](https://github.com/NixOS/nixpkgs/commit/36b9eb3d6181d9b8b0f9a3cafadbe65607863e45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39618461399/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r70bmd48l7pprnixbwrm83dxy5hs8dhf-gyb-1.97
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zapx4c892a5djy1ali26x1wj19l9624a-gyb-1.97
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnng7wq0pgg2wlv80l9z4rk98nssaq6j-gyb-1.97
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gyb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gyb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gyb
