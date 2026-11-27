From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: 3.0.1 -> 3.0.4
Date: Fri, 27 Nov 2026 23:25:26 +0000
Message-ID: <594077.c7230129665@nixpkgs.nixlore.dev>
In-Reply-To: <594077@nixpkgs.nixlore.dev>
References: <594077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594077#issuecomment-7230129665
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594077`
Commit: [`4e6e133b512a41f6327018e50cfe6ac340219c1a`](https://github.com/NixOS/nixpkgs/commit/4e6e133b512a41f6327018e50cfe6ac340219c1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e6e133b512a41f6327018e50cfe6ac340219c1a..pull/594077/head))
Merge: [`a2a013107da82b7dba380a2734899cf78a76f54b`](https://github.com/NixOS/nixpkgs/commit/a2a013107da82b7dba380a2734899cf78a76f54b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46081172890/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40ys372r06d0jvlrj00f7snw0jy8hiyg-pyxel-3.0.4 \
  /nix/store/aln210y3c6mfmig6823vdmr39yj5aqd5-pyxel-3.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3k23ai336f3xvys267plj12qg69i78mz-pyxel-3.0.4 \
  /nix/store/qfbaw4rrmcg5cypypcagpxpdqc5c845z-pyxel-3.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2q0wivm9jf0aisfil251g6cs53psp99-pyxel-3.0.4-dist \
  /nix/store/iswd5lgg2x88ihpv3qlqp5450pl834dm-pyxel-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pyxel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pyxel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pyxel
