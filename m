From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snac2: 2.96 -> 2.97
Date: Sat, 07 Nov 2026 06:53:39 +0000
Message-ID: <584274.c6703599531@nixpkgs.nixlore.dev>
In-Reply-To: <584274@nixpkgs.nixlore.dev>
References: <584274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584274#issuecomment-6703599531
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584274`
Commit: [`5e5c0e7835fe99441153add9573c1e8ed9fa6d86`](https://github.com/NixOS/nixpkgs/commit/5e5c0e7835fe99441153add9573c1e8ed9fa6d86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e5c0e7835fe99441153add9573c1e8ed9fa6d86..pull/584274/head))
Merge: [`f400b51ddd53b577fe7609a3d96bb7e43aa0952b`](https://github.com/NixOS/nixpkgs/commit/f400b51ddd53b577fe7609a3d96bb7e43aa0952b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348553024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k61vizdiz5al27dp6fx9ali0pxsk5p7-snac2-2.97
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilsy7nkqxlr6zshjaxg080r6czf767j1-snac2-2.97
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2hnpysb5pjhlnb9fa03awihxgkwps1f-snac2-2.97
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snac2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snac2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snac2
