From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.succulent: 0.5.1 -> 0.6.0
Date: Sat, 28 Nov 2026 12:19:01 +0000
Message-ID: <594529.c7239142459@nixpkgs.nixlore.dev>
In-Reply-To: <594529@nixpkgs.nixlore.dev>
References: <594529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594529#issuecomment-7239142459
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594529`
Commit: [`489022c60f2beb9455ae0344fe75fdf269a3bdb2`](https://github.com/NixOS/nixpkgs/commit/489022c60f2beb9455ae0344fe75fdf269a3bdb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/489022c60f2beb9455ae0344fe75fdf269a3bdb2..pull/594529/head))
Merge: [`79a702d20efdae217705be8c3988778f0436ec5b`](https://github.com/NixOS/nixpkgs/commit/79a702d20efdae217705be8c3988778f0436ec5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143679586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yb2c9jzfcpknn68f0yamcfx9w3f58ra9-python3.14-succulent-0.6.0-dist \
  /nix/store/9mqdlwqjv8f28cmgy1ysyhffx8i9mmf7-python3.13-succulent-0.6.0-dist \
  /nix/store/zss95qymqm1hbryq21pbl1iqlfsmfms1-python3.13-succulent-0.6.0 \
  /nix/store/00zslhik67dspnhszrkgv74pi9gba1y8-python3.14-succulent-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6g9hdyh6jxpbnyf2i612xi7np1626yy-python3.13-succulent-0.6.0 \
  /nix/store/80s40kwli6sjwxrq1kli0bv0maadda5i-python3.13-succulent-0.6.0-dist \
  /nix/store/c9mbwyppy6df82xk4iiv184hylaij6g9-python3.14-succulent-0.6.0-dist \
  /nix/store/k152m7llys76pdafqfqzpxf5fhldindi-python3.14-succulent-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mflc7bdy3bcc521qyfxdl71bbxzicgvv-python3.13-succulent-0.6.0-dist \
  /nix/store/5y3vl5ga22cn8s3czcf8m064kipvn41y-python3.14-succulent-0.6.0-dist \
  /nix/store/x1vb7qni5j07mq0h891i4l4ad875vacb-python3.14-succulent-0.6.0 \
  /nix/store/gnfay7g0dh34zdrcd61hn75lm54h2hn2-python3.13-succulent-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.succulent
- python313Packages.succulent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.succulent
- python314Packages.succulent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.succulent
- python314Packages.succulent
