From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2026.10.0 -> 2026.10.2
Date: Fri, 30 Oct 2026 05:25:47 +0000
Message-ID: <580615.c6515695314@nixpkgs.nixlore.dev>
In-Reply-To: <580615@nixpkgs.nixlore.dev>
References: <580615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580615#issuecomment-6515695314
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580615`
Commit: [`f359f77cef11b8dfae771257a09445743c416832`](https://github.com/NixOS/nixpkgs/commit/f359f77cef11b8dfae771257a09445743c416832) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f359f77cef11b8dfae771257a09445743c416832..pull/580615/head))
Merge: [`27c3e5acb33279e629d280addbc8f29194a4510d`](https://github.com/NixOS/nixpkgs/commit/27c3e5acb33279e629d280addbc8f29194a4510d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007618379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52ralwzj8zckdpx0ib5b5njji02myy7h-blackfire-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxl2zzgadsl1r4vsypcmaa9h215vvfzp-blackfire-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8m16r1m3zbcz7q1qhyfa1xxvgm0c98m6-blackfire-2026.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blackfire

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blackfire

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blackfire
