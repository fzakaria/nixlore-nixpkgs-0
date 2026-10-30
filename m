From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jchempaint: 3.4-SNAPSHOT-2026-04-24 -> 3.4b
Date: Fri, 30 Oct 2026 20:26:40 +0000
Message-ID: <555760.c6532775557@nixpkgs.nixlore.dev>
In-Reply-To: <555760@nixpkgs.nixlore.dev>
References: <555760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555760#issuecomment-6532775557
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 555760`
Commit: [`077e22b2fe2d4824755d306e8a1cb022848f0e95`](https://github.com/NixOS/nixpkgs/commit/077e22b2fe2d4824755d306e8a1cb022848f0e95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/077e22b2fe2d4824755d306e8a1cb022848f0e95..pull/555760/head))
Merge: [`81607413bc1023653ae5840e25fea3b2657525cd`](https://github.com/NixOS/nixpkgs/commit/81607413bc1023653ae5840e25fea3b2657525cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41122275172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5y1np2fym5am6yggfd8bsvjh8ihq3zl-jchempaint-3.4b
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4j3wgjhm4g3wl7l7w07pf2z5fck4mdd-jchempaint-3.4b
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9099agpjwgdpqn4m97lbh9md6cridsw-jchempaint-3.4b
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jchempaint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jchempaint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jchempaint
