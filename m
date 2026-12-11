From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: 0.7.3 -> 0.7.5
Date: Fri, 11 Dec 2026 10:35:34 +0000
Message-ID: <600672.c7617644609@nixpkgs.nixlore.dev>
In-Reply-To: <600672@nixpkgs.nixlore.dev>
References: <600672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600672#issuecomment-7617644609
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600672`
Commit: [`a3f34cba1c35e8bc6bad272d1e771e7bf27938a1`](https://github.com/NixOS/nixpkgs/commit/a3f34cba1c35e8bc6bad272d1e771e7bf27938a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3f34cba1c35e8bc6bad272d1e771e7bf27938a1..pull/600672/head))
Merge: [`3a69b2cc2e70914d9e1e20009cf0239b1935b7dd`](https://github.com/NixOS/nixpkgs/commit/3a69b2cc2e70914d9e1e20009cf0239b1935b7dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48756507093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1fqni8k3sxhw029jn72dj8293fssx6p-nxv-0.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72fqaqp2kp17b8f22lkmyy601i20f4bv-nxv-0.7.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2y5yjjr988ravga92l5h95m8dhin1vn-nxv-0.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nxv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nxv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nxv
