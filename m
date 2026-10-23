From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime-octagram: 0-unstable-2026-07-11 -> 0-unstable-2026-08-31
Date: Fri, 23 Oct 2026 17:09:41 +0000
Message-ID: <546385.c6370452520@nixpkgs.nixlore.dev>
In-Reply-To: <546385@nixpkgs.nixlore.dev>
References: <546385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546385#issuecomment-6370452520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546385`
Commit: [`9cd14246280832e4c8282864daf5463a9f00d279`](https://github.com/NixOS/nixpkgs/commit/9cd14246280832e4c8282864daf5463a9f00d279) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cd14246280832e4c8282864daf5463a9f00d279..pull/546385/head))
Merge: [`75aa9db3642a901bb074a84bb6427f119d22b57b`](https://github.com/NixOS/nixpkgs/commit/75aa9db3642a901bb074a84bb6427f119d22b57b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39990742517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpqc0qbpgkkry3hjs42h16pyvjr5mvhq-rime-data-0-unstable-2026-10-08 \
  /nix/store/zjy7w01bxr044dvjcmgzp3zr77j32pbm-rime-ls-0.4.3 \
  /nix/store/jypqf7rkcnx5jvyi0v3l90xgz9zng3dg-fcitx5-rime-5.1.16 \
  /nix/store/6za1f4awrjpix1k6gq07a26fgrcd37qj-librime-1.17.0 \
  /nix/store/a98ismhvcrpavf23fm8x75z700a6nlv9-ibus-rime-1.6.1 \
  /nix/store/xx5a51wkpwx3ah03h80anjccv3ighdpj-librime-octagram-0-unstable-2026-08-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qs8n11ib0brnqik4g4ahia6zmv3m5c0l-ibus-rime-1.6.1 \
  /nix/store/14mmd2i84zy4krz1m5wcr544irar3v46-fcitx5-rime-5.1.16 \
  /nix/store/g6figp5skkq2g4ih42v546b50wsrim1k-rime-ls-0.4.3 \
  /nix/store/dp83rzhwdp5q35aim8xv7sjvgc9b7cs6-librime-octagram-0-unstable-2026-08-31 \
  /nix/store/9hyqsfjwn12cjip149idfcr27ryxq0c7-rime-data-0-unstable-2026-10-08 \
  /nix/store/3b50ma6j0kf6a2gh5w42wb4vqwyj9wl2-librime-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rklcm5bn6gpgrnsm6cndgpljldsnjhh4-librime-1.17.0 \
  /nix/store/kbv73gcf8pf8qvjvbvh8rm8mnd9d0m3p-rime-data-0-unstable-2026-10-08 \
  /nix/store/8v2aphnbx1nfqjn6lj6x7laxsrn0ap4f-librime-octagram-0-unstable-2026-08-31
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- brise

  :white_check_mark: 6 packages built:

- librime
- librime-octagram
- rime-data
- rime-ls
- fcitx5-rime
- ibus-engines.rime

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- brise

  :white_check_mark: 6 packages built:

- librime
- librime-octagram
- rime-data
- rime-ls
- fcitx5-rime
- ibus-engines.rime

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- librime
- librime-octagram
- rime-data
