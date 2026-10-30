From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: 1.31.1.1 -> 1.31.8.1
Date: Fri, 30 Oct 2026 05:11:19 +0000
Message-ID: <580795.c6515512197@nixpkgs.nixlore.dev>
In-Reply-To: <580795@nixpkgs.nixlore.dev>
References: <580795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580795#issuecomment-6515512197
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580795`
Commit: [`e57df21ec8651bd0696e7be8b473099a006686de`](https://github.com/NixOS/nixpkgs/commit/e57df21ec8651bd0696e7be8b473099a006686de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e57df21ec8651bd0696e7be8b473099a006686de..pull/580795/head))
Merge: [`9e5ff70bc61f69f8c878a097a561d07991c3d2d1`](https://github.com/NixOS/nixpkgs/commit/9e5ff70bc61f69f8c878a097a561d07991c3d2d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006238015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dq4w4qx5xvy9h104ibs0klyc1x0im5fi-openresty-1.31.8.1 \
  /nix/store/yswl0xml56v84r6g19sr0wrqxpsq8gkr-openresty-1.31.8.1-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0vlcw121yj593hkybw4rf4kdgccaz8y-openresty-1.31.8.1-doc \
  /nix/store/p0ik6gl14dgyp0bna1a1gz8yxi89ssb3-openresty-1.31.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dy7rih721xsc4vh4fmzs022bznz8wm5f-openresty-1.31.8.1 \
  /nix/store/ckw3jagjffq835w5x26pfq8xqjrrpbpv-openresty-1.31.8.1-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openresty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openresty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openresty
