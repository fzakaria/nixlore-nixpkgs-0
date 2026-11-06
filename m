From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: 2.36.7 -> 2.38.6
Date: Fri, 06 Nov 2026 02:30:03 +0000
Message-ID: <583518.c6675245069@nixpkgs.nixlore.dev>
In-Reply-To: <583518@nixpkgs.nixlore.dev>
References: <583518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583518#issuecomment-6675245069
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583518`
Commit: [`c0ad9ad5627c7be4c190d29a2ee279a6a215b9c9`](https://github.com/NixOS/nixpkgs/commit/c0ad9ad5627c7be4c190d29a2ee279a6a215b9c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0ad9ad5627c7be4c190d29a2ee279a6a215b9c9..pull/583518/head))
Merge: [`db3c147ac72640a96678890c0988c5c83228d6f5`](https://github.com/NixOS/nixpkgs/commit/db3c147ac72640a96678890c0988c5c83228d6f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42149169306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scvjw31fpljfv6ny3ka66sfxlcxgglkm-coder-2.38.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9cgv94maswk9wklyd8z7incfs5snzf1i-coder-2.38.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vifbivnsy8ab2hrp2nplnm8jm0ad3gi8-coder-2.38.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- coder
