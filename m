From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansitable: 0.11.7 -> 1.2.0
Date: Fri, 30 Oct 2026 08:53:25 +0000
Message-ID: <579635.c6518891163@nixpkgs.nixlore.dev>
In-Reply-To: <579635@nixpkgs.nixlore.dev>
References: <579635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579635#issuecomment-6518891163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579635`
Commit: [`e8418f3c94cee8788d6ed7469f718fa0660d8f07`](https://github.com/NixOS/nixpkgs/commit/e8418f3c94cee8788d6ed7469f718fa0660d8f07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8418f3c94cee8788d6ed7469f718fa0660d8f07..pull/579635/head))
Merge: [`cc647189fc539d10387001b490372e789c80bc2a`](https://github.com/NixOS/nixpkgs/commit/cc647189fc539d10387001b490372e789c80bc2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41028260639/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91zmqsd9l7s38zisl1zfhb4qkdp6z7l6-python3.14-ansitable-1.2.0-dist \
  /nix/store/bi67d2zxii23yz2baa0ml8v3ir0cjbpr-python3.13-ansitable-1.2.0 \
  /nix/store/dbhw65g0r53znj16b96m9vvhfmwfrgnh-python3.14-ansitable-1.2.0 \
  /nix/store/phkhlyrdgsv3vm65820f4imk40n0f55v-python3.14-spatialmath-python-1.1.18-dist \
  /nix/store/1q1yvkiwzc237srsc7r51s8v3chhmr87-python3.14-spatialmath-python-1.1.18 \
  /nix/store/bvrln7wzaq0ya0vywixljbxfz1y8825f-python3.13-spatialmath-python-1.1.18-dist \
  /nix/store/fb0gpssqa4l8md5bahgw8sf1jx1mrklh-python3.13-spatialmath-python-1.1.18 \
  /nix/store/r788jnxshawyabx9zz0niz0njriimi7n-python3.13-ansitable-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylvq1dj96d1bm44ymhgy302v9x4rakrc-python3.14-ansitable-1.2.0 \
  /nix/store/nqazypyd2mgwiwhqzkdm1d9vv072il5i-python3.13-ansitable-1.2.0 \
  /nix/store/yaj21vb971fm3hnzjznp2l9vhd2pp6kg-python3.14-ansitable-1.2.0-dist \
  /nix/store/0m98sff37pp56387wy0401xf8rpps06f-python3.14-spatialmath-python-1.1.18-dist \
  /nix/store/mlmmlc8rhvsrqixkcyx2mf6fk0y0f894-python3.13-ansitable-1.2.0-dist \
  /nix/store/ygs7ik6np8v5nwhcrqj0qzsf5a240myf-python3.13-spatialmath-python-1.1.18-dist \
  /nix/store/981cfw90gpj6y57cp0ff6qn9483hd0nf-python3.13-spatialmath-python-1.1.18 \
  /nix/store/x3lnxna9jymbvclw59zsadijh54hsmjk-python3.14-spatialmath-python-1.1.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g9xshz14mlasx9k9fp803n0qpzd730gk-python3.14-spatialmath-python-1.1.18-dist \
  /nix/store/6mc1njlsy8q6yw16xsbaba4mq7bw3cmi-python3.13-spatialmath-python-1.1.18-dist \
  /nix/store/7wjdxk4f6v2i0hw1wk8kcjl5s7lxr1qk-python3.13-ansitable-1.2.0 \
  /nix/store/vqg92swcfj55h6v3d9kh5xgqrln7fdc3-python3.13-spatialmath-python-1.1.18 \
  /nix/store/fr4nvyrr02anmbal948xrspamziywv1w-python3.14-ansitable-1.2.0 \
  /nix/store/3gpalbrxhs30k6kbfj598fbmw17jgpyv-python3.14-spatialmath-python-1.1.18 \
  /nix/store/zpn3skvj059ys56k80yhi5szknlfimqb-python3.14-ansitable-1.2.0-dist \
  /nix/store/1w9zghkaar0rlw9aadqfmz21xqa2wl7b-python3.13-ansitable-1.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ansitable
- python313Packages.ansitable
- python313Packages.spatialmath-python
- python314Packages.spatialmath-python

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ansitable
- python313Packages.ansitable
- python313Packages.spatialmath-python
- python314Packages.spatialmath-python

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ansitable
- python313Packages.spatialmath-python
- python314Packages.ansitable
- python314Packages.spatialmath-python
