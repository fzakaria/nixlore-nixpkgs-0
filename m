From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-countries: 9.0.0 -> 9.1.0
Date: Thu, 22 Oct 2026 19:35:07 +0000
Message-ID: <562310.c6349562237@nixpkgs.nixlore.dev>
In-Reply-To: <562310@nixpkgs.nixlore.dev>
References: <562310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562310#issuecomment-6349562237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562310`
Commit: [`e1ffbf8d5cba2d687c6ba5d997b59646707daf2b`](https://github.com/NixOS/nixpkgs/commit/e1ffbf8d5cba2d687c6ba5d997b59646707daf2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1ffbf8d5cba2d687c6ba5d997b59646707daf2b..pull/562310/head))
Merge: [`6ca92addbc32cb508d671bcd0838b410cc9c123b`](https://github.com/NixOS/nixpkgs/commit/6ca92addbc32cb508d671bcd0838b410cc9c123b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39837438339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncj999g9nbi1ckj7c03z6mi37wb1rkxj-python3.13-django-countries-9.1.0 \
  /nix/store/g3jp33wsgx53rb5iddpglfdm4hksxa1a-lasuite-meet-1.35.0-dist \
  /nix/store/x3hgfjl17bsx0kaj4m4qd802qkpjhkj6-python3.13-django-countries-9.1.0-dist \
  /nix/store/fpyqn1jzqbh2f9jvr0j3xd9m477d8azm-python3.14-django-countries-9.1.0-dist \
  /nix/store/r0pkndzxii53llgf17887c2nvwicgfal-pretix-2026.8.0 \
  /nix/store/s5apk32xiy7bqjq4m9ws5s7mq7ll9cfd-lasuite-drive-0.19.0-dist \
  /nix/store/j7znzwax659lbzzx946yx4d05qwdh1rn-lasuite-drive-0.19.0 \
  /nix/store/zma45mdy37qzrpfjf36c91ijy10rb6p9-lasuite-docs-5.7.0-dist \
  /nix/store/pmgrkb4zqzq1ks1fmn22bifla5yx9mv1-python3.14-django-countries-9.1.0 \
  /nix/store/wyvjfj2dypb0hkwzrhbrfb6bzvw9c9dg-lasuite-docs-5.7.0 \
  /nix/store/6rd1g27sdhrlvi4xs6m3idgnbd94pa40-lasuite-meet-1.35.0 \
  /nix/store/z8f0vba8rbbvsykiarhvvzm9hxhwn83n-pretix-2026.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66yjy64k02r7qqzm54mj6sy0il77jmm4-python3.13-django-countries-9.1.0-dist \
  /nix/store/4hfs5iq8ipnmjlz5k8z5941f24zmh5cx-pretix-2026.8.0-dist \
  /nix/store/lxmj8qwn21plqmbzjx666k82l7jspnlk-pretix-2026.8.0 \
  /nix/store/rs84p9lq9ixhl1zlykvzk3jcv8fkzq7s-python3.13-django-countries-9.1.0 \
  /nix/store/734rgbp6dhjvsk18klyahdab31il69rj-python3.14-django-countries-9.1.0 \
  /nix/store/mhsrfl4168yg2hs1zy1lzhz1jb4sj4gv-python3.14-django-countries-9.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0c81xqhxiyvlxwp50mahw60ynw7zg4z-python3.13-django-countries-9.1.0-dist \
  /nix/store/baydzyplvpn44b09jm1zr1328hq04cqj-python3.14-django-countries-9.1.0 \
  /nix/store/i1caxf27gmw6fq53mfybz7nqy7mpnqbd-python3.13-django-countries-9.1.0 \
  /nix/store/i6hg3k1aslkc920d3mpqdgwndjmyp0pl-python3.14-django-countries-9.1.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 6 packages built:

- lasuite-drive
- lasuite-docs
- lasuite-meet
- python314Packages.django-countries
- pretix
- python313Packages.django-countries

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- lasuite-drive
- lasuite-docs
- authentik
- lasuite-meet

  :white_check_mark: 3 packages built:

- python314Packages.django-countries
- pretix
- python313Packages.django-countries

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-countries
- python314Packages.django-countries
