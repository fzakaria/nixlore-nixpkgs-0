From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomealie: 2.1.2 -> 2.1.3
Date: Fri, 23 Oct 2026 22:41:39 +0000
Message-ID: <577015.c6376177027@nixpkgs.nixlore.dev>
In-Reply-To: <577015@nixpkgs.nixlore.dev>
References: <577015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577015#issuecomment-6376177027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577015`
Commit: [`fd10f7a5910a545d257003161f7205d4d4674b9a`](https://github.com/NixOS/nixpkgs/commit/fd10f7a5910a545d257003161f7205d4d4674b9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd10f7a5910a545d257003161f7205d4d4674b9a..pull/577015/head))
Merge: [`0825f4bbc0e7861052d87967038319cc5b422b16`](https://github.com/NixOS/nixpkgs/commit/0825f4bbc0e7861052d87967038319cc5b422b16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40034250234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mbxg2dw02ykaby163dv0mv5xnz6rbah-python3.13-aiomealie-2.1.3-dist \
  /nix/store/65r6kfmcs48m5vklsiks8h20fanimlza-python3.13-aiomealie-2.1.3 \
  /nix/store/3am4h3505hg7z784qrzz5zg5fxcclm1m-python3.14-aiomealie-2.1.3 \
  /nix/store/zx2hfx2vvn91qf3870qs2can1ycq9xh6-python3.14-aiomealie-2.1.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6aim4h4qd7gq0gp9lc32gp756pf02hqd-python3.13-aiomealie-2.1.3-dist \
  /nix/store/ch1wnknllww7z60s7a8d01zl1808p7zk-python3.14-aiomealie-2.1.3 \
  /nix/store/y8pga23r3igzfmh6a2fgh9fl2cgpmjc3-python3.13-aiomealie-2.1.3 \
  /nix/store/24lbnrz4w2lfwvkay3raabbsqwjrnz7h-python3.14-aiomealie-2.1.3-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.mealie

  :white_check_mark: 2 packages built:

- python314Packages.aiomealie
- python313Packages.aiomealie

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.mealie

  :white_check_mark: 2 packages built:

- python314Packages.aiomealie
- python313Packages.aiomealie

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.aiomealie
- python314Packages.aiomealie
