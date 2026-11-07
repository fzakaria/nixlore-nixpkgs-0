From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.143.1 -> 4.145.2
Date: Sat, 07 Nov 2026 07:33:04 +0000
Message-ID: <584254.c6703961446@nixpkgs.nixlore.dev>
In-Reply-To: <584254@nixpkgs.nixlore.dev>
References: <584254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584254#issuecomment-6703961446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584254`
Commit: [`685c30b07d7d362159820934fc6f4ba06a3b5090`](https://github.com/NixOS/nixpkgs/commit/685c30b07d7d362159820934fc6f4ba06a3b5090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/685c30b07d7d362159820934fc6f4ba06a3b5090..pull/584254/head))
Merge: [`d181520753c847cd3cb052cfa7d2101a59fc7a49`](https://github.com/NixOS/nixpkgs/commit/d181520753c847cd3cb052cfa7d2101a59fc7a49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349385901/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0404ifrnh2r4359nm8av8xvvbjk8y8fi-code-server-4.145.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lnfzh9jxhz6jzpnl9m3hfazxmsz3a45-code-server-4.145.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n1s5f24vzlbzwmh8y3xqr8q7gy6m4hn-code-server-4.145.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- code-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- code-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- code-server
