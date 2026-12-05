From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiounifi: 102 -> 103
Date: Sat, 05 Dec 2026 14:46:11 +0000
Message-ID: <597886.c7439849287@nixpkgs.nixlore.dev>
In-Reply-To: <597886@nixpkgs.nixlore.dev>
References: <597886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597886#issuecomment-7439849287
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 597886`
Commit: [`c359b83af0a713417f9d37cb8b6b0c8db63594a4`](https://github.com/NixOS/nixpkgs/commit/c359b83af0a713417f9d37cb8b6b0c8db63594a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c359b83af0a713417f9d37cb8b6b0c8db63594a4..pull/597886/head))
Merge: [`3c370e4013cdaa38375948d46189e537cb59724c`](https://github.com/NixOS/nixpkgs/commit/3c370e4013cdaa38375948d46189e537cb59724c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47531740143/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1dpvgfxbxi1m9flcki5045gqf0bsb7h-python3.13-aiounifi-103 \
  /nix/store/9z4dpwlz3ryr8qansd9msardyik0yrs7-python3.13-aiounifi-103-dist
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.aiounifi

  :white_check_mark: 1 package built:

- python313Packages.aiounifi
