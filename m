From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpomatic: 2.18.50 -> 2.18.51
Date: Mon, 19 Oct 2026 04:11:40 +0000
Message-ID: <575812.c6259470044@nixpkgs.nixlore.dev>
In-Reply-To: <575812@nixpkgs.nixlore.dev>
References: <575812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575812#issuecomment-6259470044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575812`
Commit: [`d65e8611b58e402a9caca08c4b291e743c9bea71`](https://github.com/NixOS/nixpkgs/commit/d65e8611b58e402a9caca08c4b291e743c9bea71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d65e8611b58e402a9caca08c4b291e743c9bea71..pull/575812/head))
Merge: [`6ad01da75b25e81b4562382c4e675d4e7a15ece2`](https://github.com/NixOS/nixpkgs/commit/6ad01da75b25e81b4562382c4e675d4e7a15ece2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39196383901/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0nsrjqq5xy2cj1ww97l0qmlx32vfix4-dcpomatic-2.18.51
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmh37nc75v0f8nx7wx1p76acd8g5m6n0-dcpomatic-2.18.51
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dcpomatic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dcpomatic

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
