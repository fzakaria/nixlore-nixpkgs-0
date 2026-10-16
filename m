From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: add darwin support
Date: Fri, 16 Oct 2026 08:28:20 +0000
Message-ID: <501784.c6211382041@nixpkgs.nixlore.dev>
In-Reply-To: <501784@nixpkgs.nixlore.dev>
References: <501784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501784#issuecomment-6211382041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 501784`
Commit: [`8ed233e23067035d7eb303a4ab6c31fdee321202`](https://github.com/NixOS/nixpkgs/commit/8ed233e23067035d7eb303a4ab6c31fdee321202) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ed233e23067035d7eb303a4ab6c31fdee321202..pull/501784/head))
Merge: [`c0951c978e305edabe684147a378a8393c0e3f51`](https://github.com/NixOS/nixpkgs/commit/c0951c978e305edabe684147a378a8393c0e3f51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38869544478/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0awzh8lyw32h5bwy1jh2zx7mwfbhbqhy-gitcomet-0.2.3
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitcomet
