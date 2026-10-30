From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: 9.6.2 -> 12.0.0
Date: Fri, 30 Oct 2026 17:11:45 +0000
Message-ID: <510542.c6528742426@nixpkgs.nixlore.dev>
In-Reply-To: <510542@nixpkgs.nixlore.dev>
References: <510542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510542#issuecomment-6528742426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510542`
Commit: [`b5aef57a6383e91029ecfc92e028c664d9be7208`](https://github.com/NixOS/nixpkgs/commit/b5aef57a6383e91029ecfc92e028c664d9be7208) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5aef57a6383e91029ecfc92e028c664d9be7208..pull/510542/head))
Merge: [`fb94c84968557ca6870c2f208a7f16796af22af9`](https://github.com/NixOS/nixpkgs/commit/fb94c84968557ca6870c2f208a7f16796af22af9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41096239719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22swnc773p928x6k8gdgx3880rsvzs2g-kcc-12.0.0 \
  /nix/store/xbh2zpcfx6vp7vkfarw1kbba565x0naj-kcc-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/myyslwvi8laqm61nbd557dig17m6ixvn-kcc-12.0.0-dist \
  /nix/store/dxi3mdamm6i5an3s9q07dky95m0mji1m-kcc-12.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kcc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kcc
