From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-flags: 5.2.0 -> 5.3.0
Date: Thu, 26 Nov 2026 04:01:29 +0000
Message-ID: <592861.c7182227139@nixpkgs.nixlore.dev>
In-Reply-To: <592861@nixpkgs.nixlore.dev>
References: <592861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592861#issuecomment-7182227139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592861`
Commit: [`616cb2b5dbbe3dddbe09d078a25b81687dc8e8e4`](https://github.com/NixOS/nixpkgs/commit/616cb2b5dbbe3dddbe09d078a25b81687dc8e8e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/616cb2b5dbbe3dddbe09d078a25b81687dc8e8e4..pull/592861/head))
Merge: [`4569a50ec27b764dc699167f4a5f0d31f5c50393`](https://github.com/NixOS/nixpkgs/commit/4569a50ec27b764dc699167f4a5f0d31f5c50393)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45749583213/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrbj7376amyqf4gg6y6mgx5xhcf190cc-python3.14-django-flags-5.3.0-dist \
  /nix/store/9fg76h8gnsv08fgv75dyhw5k5nwg7g4i-inventree-1.7.2-dist \
  /nix/store/5m8by5s241q97s0gg1a1akp1h1mc9mw2-python3.13-django-flags-5.3.0-dist \
  /nix/store/2813c1qs1zim1k6dy1waynqz81qpdrxh-python3.14-django-flags-5.3.0 \
  /nix/store/k5s1ms6kl5zd9zip102damxjqr89znjc-python3.13-django-flags-5.3.0 \
  /nix/store/n0g1fdw5g8ypibg6fycwhnf7m8dmplyz-inventree-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzgwfn3h57ljdjlcb0hy7pbfq6pangq7-python3.14-django-flags-5.3.0 \
  /nix/store/xvbp537vkapamb8majr66az781ni62ri-inventree-1.7.2-dist \
  /nix/store/8x9pms634ah8nzy26rybqfd4zqccbi8s-inventree-1.7.2 \
  /nix/store/hihaz2jw8h349z6z625d7gcs9rwk6j23-python3.13-django-flags-5.3.0 \
  /nix/store/ridl5fjwqisv5dlj34m0xrxgxvngmrks-python3.14-django-flags-5.3.0-dist \
  /nix/store/z5qcxh8gg3h9939i4x7lrkmizns6xw8x-python3.13-django-flags-5.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jfy87k5sjaqckzmhwx3a59d7lx2q4wb-python3.13-django-flags-5.3.0 \
  /nix/store/lks6pwpm79xi3g5prmax71m26idhsbvm-python3.14-django-flags-5.3.0 \
  /nix/store/z1zc4ccpkcih5i0b4jjcpxj4q59p8n87-python3.14-django-flags-5.3.0-dist \
  /nix/store/6dp4m33gs3bpi4jwqf7lrzqy4y4a07jf-python3.13-django-flags-5.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-flags
- python314Packages.django-flags
- inventree

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-flags
- python314Packages.django-flags
- inventree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-flags
- python314Packages.django-flags
