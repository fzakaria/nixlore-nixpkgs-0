From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tabcmd: 2.0.20 -> 2.0.33
Date: Fri, 30 Oct 2026 08:26:43 +0000
Message-ID: <579854.c6518466312@nixpkgs.nixlore.dev>
In-Reply-To: <579854@nixpkgs.nixlore.dev>
References: <579854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579854#issuecomment-6518466312
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579854`
Commit: [`de23e7e72b8ef0a6ba38e5642ef9784df1dde919`](https://github.com/NixOS/nixpkgs/commit/de23e7e72b8ef0a6ba38e5642ef9784df1dde919) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de23e7e72b8ef0a6ba38e5642ef9784df1dde919..pull/579854/head))
Merge: [`98060a00f9d04f9eaa2868e1378fadf15116ae51`](https://github.com/NixOS/nixpkgs/commit/98060a00f9d04f9eaa2868e1378fadf15116ae51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41024081813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfv5m889b2rzr2z66hd14im7cjcxhhnv-python3.13-tabcmd-2.0.32-dist \
  /nix/store/ibf2ipsi6ra9h0l9iy6a3s7y8kyvrwm8-python3.14-tabcmd-2.0.32 \
  /nix/store/acnhp4wz5d8kvvxqaqhkmalri8ydwyw5-python3.13-tabcmd-2.0.32 \
  /nix/store/s46v82ifp78h24hj43s5b5bkvcbp1bqr-python3.14-tabcmd-2.0.32-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2k8qk0mq7n0ydn3lq0d6vjp33n3wlg4-python3.13-tabcmd-2.0.32-dist \
  /nix/store/jixbia1pn26l71ivlp96y0bczib41x2f-python3.14-tabcmd-2.0.32 \
  /nix/store/46f58zqlcpkcwyhs4mywgngcd3vyh82b-python3.14-tabcmd-2.0.32-dist \
  /nix/store/72k21j6kn8cwwdrk9c184vz3crfr42mj-python3.13-tabcmd-2.0.32
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7145x5jmai65ks5qmyr8qv7029dmd2cy-python3.13-tabcmd-2.0.32 \
  /nix/store/7fs3mabi141gmc57pldxgmy17lfil8sm-python3.14-tabcmd-2.0.32 \
  /nix/store/2w0wql88h0b07bimb6hp6qfkvsznyj61-python3.14-tabcmd-2.0.32-dist \
  /nix/store/a3gzc6lkm9y6kr0v76zkrfppv7khhn5r-python3.13-tabcmd-2.0.32-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tabcmd
- python314Packages.tabcmd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tabcmd
- python313Packages.tabcmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tabcmd
- python314Packages.tabcmd
