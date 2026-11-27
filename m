From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-xmp-toolkit: 2.0.2 -> 2.1.0
Date: Fri, 27 Nov 2026 12:08:27 +0000
Message-ID: <594007.c7217886364@nixpkgs.nixlore.dev>
In-Reply-To: <594007@nixpkgs.nixlore.dev>
References: <594007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594007#issuecomment-7217886364
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594007`
Commit: [`3a5c9bd62061a6be2b877791263c62f37e103f42`](https://github.com/NixOS/nixpkgs/commit/3a5c9bd62061a6be2b877791263c62f37e103f42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a5c9bd62061a6be2b877791263c62f37e103f42..pull/594007/head))
Merge: [`03ad707f2f42bfbac0d647c1e30d66d73900f3b7`](https://github.com/NixOS/nixpkgs/commit/03ad707f2f42bfbac0d647c1e30d66d73900f3b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994992667/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xli3bqddh6hazypk7idmmchmd2j8vm4v-python3.13-python-xmp-toolkit-2.1.0-dist \
  /nix/store/m0ffzfgxvf6jj2bxrnd2fc7nq7q7m11c-python3.13-python-xmp-toolkit-2.1.0 \
  /nix/store/dzgp1v73dbr2x5q3gzwq9i44g54lyjlm-python3.14-python-xmp-toolkit-2.1.0-dist \
  /nix/store/3gl57ncqjbdwgnzvbqq3lz42p65pa4fl-python3.14-python-xmp-toolkit-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxsp8057flsb1jppv9fpnzkkpymkps7r-python3.13-python-xmp-toolkit-2.1.0-dist \
  /nix/store/xd4mi931z08x4xxy51dsac4jwhfx0qkp-python3.13-python-xmp-toolkit-2.1.0 \
  /nix/store/qyr969f0pp784yn8hjl2lf2vr5980b5v-python3.14-python-xmp-toolkit-2.1.0 \
  /nix/store/y8mgzdmsgzvsxqvzx7by54cb6jgfgg5p-python3.14-python-xmp-toolkit-2.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6azmhm7aff343imqfbl3vjwwhj6jgln-python3.13-python-xmp-toolkit-2.1.0 \
  /nix/store/lkqr858lh3w8a7zc16kyvib1wq0285am-python3.14-python-xmp-toolkit-2.1.0 \
  /nix/store/cbnqxhjrb7abj2d0pi2zr9w2zgcvv2py-python3.14-python-xmp-toolkit-2.1.0-dist \
  /nix/store/66bmbk7nh4bnzlyn97m88h8qcs92blmf-python3.13-python-xmp-toolkit-2.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.python-xmp-toolkit
- python314Packages.python-xmp-toolkit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.python-xmp-toolkit
- python314Packages.python-xmp-toolkit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-xmp-toolkit
- python314Packages.python-xmp-toolkit
