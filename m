From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmail: 6.6.7 -> 6.6.10
Date: Thu, 22 Oct 2026 03:53:30 +0000
Message-ID: <566181.c6332267311@nixpkgs.nixlore.dev>
In-Reply-To: <566181@nixpkgs.nixlore.dev>
References: <566181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566181#issuecomment-6332267311
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566181`
Commit: [`d0c4102e39cf2d78db4722cce0a77c61cff9571d`](https://github.com/NixOS/nixpkgs/commit/d0c4102e39cf2d78db4722cce0a77c61cff9571d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0c4102e39cf2d78db4722cce0a77c61cff9571d..pull/566181/head))
Merge: [`c924559e2fc4896ee9f14f8385a19513ef7eb2f8`](https://github.com/NixOS/nixpkgs/commit/c924559e2fc4896ee9f14f8385a19513ef7eb2f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39718879635/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdzrr2xbj9331lzjkr88ng84dl8zgms1-fetchmail-6.6.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjl4p622z1jlfsdmp4bmfnnqxwphphjx-fetchmail-6.6.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xz06q7rlsmg09r0pxkzxlc0x21b6rg4a-fetchmail-6.6.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fetchmail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fetchmail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fetchmail
