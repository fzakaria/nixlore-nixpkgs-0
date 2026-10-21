From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: 0.8.5 -> 0.8.9
Date: Wed, 21 Oct 2026 09:38:27 +0000
Message-ID: <570074.c6312838308@nixpkgs.nixlore.dev>
In-Reply-To: <570074@nixpkgs.nixlore.dev>
References: <570074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570074#issuecomment-6312838308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021093827.DzMiyO3Qb-WJj_hmaYkg5zW6vE9t2uUlzdYwf7id-xI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570074`
Commit: [`435cded83aa8957e35eb5e1952e1ecf102858830`](https://github.com/NixOS/nixpkgs/commit/435cded83aa8957e35eb5e1952e1ecf102858830) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/435cded83aa8957e35eb5e1952e1ecf102858830..pull/570074/head))
Merge: [`5c82256b4cc5f678012a4b50f988ffdd6fbc0cee`](https://github.com/NixOS/nixpkgs/commit/5c82256b4cc5f678012a4b50f988ffdd6fbc0cee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39577938009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/015n9jzfjjlhcrfsmrij9fp0qfy7fdbl-myanon-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6rra1j0ni89f536nyxkq8xh2vlinziv-myanon-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ldnjgavjqqcai0gzgpjfnpwm0kng66a-myanon-0.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- myanon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- myanon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- myanon
