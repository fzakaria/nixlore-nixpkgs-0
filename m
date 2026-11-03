From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlint: 3.7.2 -> 3.7.3
Date: Tue, 03 Nov 2026 07:07:47 +0000
Message-ID: <582032.c6597608830@nixpkgs.nixlore.dev>
In-Reply-To: <582032@nixpkgs.nixlore.dev>
References: <582032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582032#issuecomment-6597608830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582032`
Commit: [`22cee572a6416958eafa2a7b534cd5b1c77d7547`](https://github.com/NixOS/nixpkgs/commit/22cee572a6416958eafa2a7b534cd5b1c77d7547) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22cee572a6416958eafa2a7b534cd5b1c77d7547..pull/582032/head))
Merge: [`5698a4f1a8329c6dd40bb245144ca245321b4ed6`](https://github.com/NixOS/nixpkgs/commit/5698a4f1a8329c6dd40bb245144ca245321b4ed6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592616468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0dgkl69rgn79gk1saz60w6sgc7rfbdb-zlint-3.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn4pvd53g7jzlpzbvvvi76b8sc5diri8-zlint-3.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11abc01kmcdmzj3xk7dp2gn11l10d030-zlint-3.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zlint
