From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: 0.19.0 -> 2.0.1
Date: Fri, 23 Oct 2026 17:55:15 +0000
Message-ID: <544804.c6371309492@nixpkgs.nixlore.dev>
In-Reply-To: <544804@nixpkgs.nixlore.dev>
References: <544804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544804#issuecomment-6371309492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544804`
Commit: [`e95f89c4a0eebfe30c98c44755f7534fedbd17e2`](https://github.com/NixOS/nixpkgs/commit/e95f89c4a0eebfe30c98c44755f7534fedbd17e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e95f89c4a0eebfe30c98c44755f7534fedbd17e2..pull/544804/head))
Merge: [`c0e2fbb927c279cbe5ec56a835ec459e5fed3c3a`](https://github.com/NixOS/nixpkgs/commit/c0e2fbb927c279cbe5ec56a835ec459e5fed3c3a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39996948688/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmm050192j0i7naxyn8zvw7rg64w5myv-libkazv-0.8.0 \
  /nix/store/hjnz8njp5vvdvpw6m7kvbd37y7773nay-libhttpserver-2.0.1 \
  /nix/store/rsjxrpw6djwhgl7jbdamdnd9hk52cyw9-kazv-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/md19qykz396n82r5dxikm167xmqvd9jm-kazv-0.6.0 \
  /nix/store/myiimg0ndx9l3kbngrfnnwf0k03k3xs3-libkazv-0.8.0 \
  /nix/store/dfdzsaac900j453xgwp7lhli6x92dv24-libhttpserver-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libhttpserver
- libkazv
- kazv

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libhttpserver
- libkazv
- kazv

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
