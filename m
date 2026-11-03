From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linear: 1.31.1 -> 1.32.8
Date: Tue, 03 Nov 2026 10:55:15 +0000
Message-ID: <581191.c6601843978@nixpkgs.nixlore.dev>
In-Reply-To: <581191@nixpkgs.nixlore.dev>
References: <581191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581191#issuecomment-6601843978
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581191`
Commit: [`62b53e133dbc0c1138d251efd5b45f907d3781ec`](https://github.com/NixOS/nixpkgs/commit/62b53e133dbc0c1138d251efd5b45f907d3781ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62b53e133dbc0c1138d251efd5b45f907d3781ec..pull/581191/head))
Merge: [`4d76b2b386184c1eda50e51d7e47cee4b8978dc4`](https://github.com/NixOS/nixpkgs/commit/4d76b2b386184c1eda50e51d7e47cee4b8978dc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41621842735/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1cczc932pvw95g07xr0gwg0z8mj9294m-linear-1.32.8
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

- linear
