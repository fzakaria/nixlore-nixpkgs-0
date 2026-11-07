From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] officecli: 1.0.146 -> 1.0.160
Date: Sat, 07 Nov 2026 11:36:52 +0000
Message-ID: <562539.c6706370626@nixpkgs.nixlore.dev>
In-Reply-To: <562539@nixpkgs.nixlore.dev>
References: <562539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562539#issuecomment-6706370626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 562539`
Commit: [`bbc665550e707896717a569edfc93baebcc39b7d`](https://github.com/NixOS/nixpkgs/commit/bbc665550e707896717a569edfc93baebcc39b7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbc665550e707896717a569edfc93baebcc39b7d..pull/562539/head))
Merge: [`5d89a328b82ab72121c43ef628178540ce56579d`](https://github.com/NixOS/nixpkgs/commit/5d89a328b82ab72121c43ef628178540ce56579d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42367810741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90myhipp291v3xvl8f48v7jn50r75nzg-officecli-1.0.160
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7jn032drxndbhnghchyvlvj0wqg4c6k-officecli-1.0.160
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- officecli
