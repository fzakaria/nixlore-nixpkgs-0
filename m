From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jug: 2.6.0 -> 2.7.0
Date: Fri, 30 Oct 2026 08:52:27 +0000
Message-ID: <579638.c6518876201@nixpkgs.nixlore.dev>
In-Reply-To: <579638@nixpkgs.nixlore.dev>
References: <579638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579638#issuecomment-6518876201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579638`
Commit: [`29814074d684b8204cb64f0cafe900325dcebb6e`](https://github.com/NixOS/nixpkgs/commit/29814074d684b8204cb64f0cafe900325dcebb6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29814074d684b8204cb64f0cafe900325dcebb6e..pull/579638/head))
Merge: [`03ba70357dcfb3280c96374c92c4b90ee1e7b343`](https://github.com/NixOS/nixpkgs/commit/03ba70357dcfb3280c96374c92c4b90ee1e7b343)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41028190790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xk9qvrm1x1vdbzs5qwcbw3wbn92bzg9b-python3.14-jug-2.7.0 \
  /nix/store/bwglpq87knnk5dradjrs68076xfaji5f-python3.13-jug-2.7.0 \
  /nix/store/ggmz51ggmhxcqfgmzwxfsb9w0xqrjw8s-python3.13-jug-2.7.0-dist \
  /nix/store/6b3fsigb5x1zlg6aghvk1q7d7ydyb32l-python3.14-jug-2.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxhyvrx5nxkrqx42fv71yfhn6sqhdm44-python3.13-jug-2.7.0-dist \
  /nix/store/x6xm6j8vanqsdl36sy7npj3mvr04clcr-python3.14-jug-2.7.0-dist \
  /nix/store/qyxxw7v5c358jyss7r29d2z1sibfwwcb-python3.13-jug-2.7.0 \
  /nix/store/ddpk148sqg4wpk9r0firky9rlydins8a-python3.14-jug-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.jug
- python313Packages.jug

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jug
- python314Packages.jug

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.jug
- python314Packages.jug
