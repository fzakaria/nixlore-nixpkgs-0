From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: 0.4.39 -> 0.4.41
Date: Tue, 03 Nov 2026 12:51:45 +0000
Message-ID: <572249.c6604253662@nixpkgs.nixlore.dev>
In-Reply-To: <572249@nixpkgs.nixlore.dev>
References: <572249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572249#issuecomment-6604253662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572249`
Commit: [`0f97ffdee31e03168417fc6b57dd73236f576797`](https://github.com/NixOS/nixpkgs/commit/0f97ffdee31e03168417fc6b57dd73236f576797) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f97ffdee31e03168417fc6b57dd73236f576797..pull/572249/head))
Merge: [`df0f2881df90181067f13927bb752e50d0402c96`](https://github.com/NixOS/nixpkgs/commit/df0f2881df90181067f13927bb752e50d0402c96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41635762488/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zx1y8jj3fgm010i1cb3s55ylxga4gp98-k8sgpt-0.4.41
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgncjams8lsflg5cmgd274cszbdxnqkg-k8sgpt-0.4.41
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k8sgpt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- k8sgpt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- k8sgpt
