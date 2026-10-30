From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lune: 0.11.0 -> 0.11.2
Date: Fri, 30 Oct 2026 05:40:44 +0000
Message-ID: <580603.c6515881154@nixpkgs.nixlore.dev>
In-Reply-To: <580603@nixpkgs.nixlore.dev>
References: <580603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580603#issuecomment-6515881154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580603`
Commit: [`78b066dfe5e3d36dcea326370dc28fbcb1905c24`](https://github.com/NixOS/nixpkgs/commit/78b066dfe5e3d36dcea326370dc28fbcb1905c24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78b066dfe5e3d36dcea326370dc28fbcb1905c24..pull/580603/head))
Merge: [`00cab693c0896dd5429ca7c356f61061c7e0d278`](https://github.com/NixOS/nixpkgs/commit/00cab693c0896dd5429ca7c356f61061c7e0d278)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008525623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/432x5mmyw3vzr2fgbl0a58lamyfv9raw-lune-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0dni4n2nsf48h68vnhlwrg81i055h90-lune-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lune

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lune

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lune
