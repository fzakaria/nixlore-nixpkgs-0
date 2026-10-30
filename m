From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libloot: 0.29.6 -> 0.29.8
Date: Fri, 30 Oct 2026 05:57:07 +0000
Message-ID: <579945.c6516088821@nixpkgs.nixlore.dev>
In-Reply-To: <579945@nixpkgs.nixlore.dev>
References: <579945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579945#issuecomment-6516088821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579945`
Commit: [`8154204a565465c399bfcb15bd02de298fb375de`](https://github.com/NixOS/nixpkgs/commit/8154204a565465c399bfcb15bd02de298fb375de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8154204a565465c399bfcb15bd02de298fb375de..pull/579945/head))
Merge: [`efd5f575dc5fc39d231f466be844c8d39ba8f47d`](https://github.com/NixOS/nixpkgs/commit/efd5f575dc5fc39d231f466be844c8d39ba8f47d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010368685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkc27vq7hayy5nhb1ck53brzdr014ygr-libloot-0.29.7-dev \
  /nix/store/8i5y603kmib98jariyslxy38wdknavbl-limo-1.2.2 \
  /nix/store/7sd73yymcss9zy4pdh0cc8amh91isd74-libloot-0.29.7-doc \
  /nix/store/iwpawzz6kxm8ks41hkm673yhpqpfzvva-libloot-0.29.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62kkp12q8s0chpa95yv2mc42y5nnqlr5-libloot-0.29.7-doc \
  /nix/store/ycwp0c9cmqs433ba4ddzlj95zas88kya-libloot-0.29.7-dev \
  /nix/store/5jxyg5naahwlqb9hgc2rqd1bsa9dxpnf-libloot-0.29.7 \
  /nix/store/vfjw3nj56qjn9gkzlmxaqpima66hg5v0-limo-1.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libloot
- limo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libloot
- limo
