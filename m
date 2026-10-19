From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 5.7.3 -> 5.7.4
Date: Mon, 19 Oct 2026 10:24:22 +0000
Message-ID: <575829.c6265043151@nixpkgs.nixlore.dev>
In-Reply-To: <575829@nixpkgs.nixlore.dev>
References: <575829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575829#issuecomment-6265043151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575829`
Commit: [`252896be3601c880c3bfd6de860ab424d8b55458`](https://github.com/NixOS/nixpkgs/commit/252896be3601c880c3bfd6de860ab424d8b55458) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/252896be3601c880c3bfd6de860ab424d8b55458..pull/575829/head))
Merge: [`cf4dae7ccae624673aaf0fc00164e66ddd1355a8`](https://github.com/NixOS/nixpkgs/commit/cf4dae7ccae624673aaf0fc00164e66ddd1355a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39233310743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5i3c09k8xh6hrlksy3paa60x39w84sr-skim-5.7.4-vim \
  /nix/store/06nv63wlxvsi6d5s5aambx3grnnqzwck-vimplugin-skim-5.7.4 \
  /nix/store/al9ppjzyk0k3qmkc3wharq6pg0kqbmd3-skim-5.7.4 \
  /nix/store/2hdz969zhzbj8qcwbywkmzmr1bc109pc-skim-5.7.4-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77is0cjljmpvwmhbv5ddhrvkjamazj1w-vimplugin-skim-5.7.4 \
  /nix/store/iqhp7amq25vrkz4rnig7031cgc73jq13-skim-5.7.4 \
  /nix/store/zg3wdglp7jmqxiwgwg58dxl0gs4ny48m-skim-5.7.4-man \
  /nix/store/0cvh397jz4w24rfh9l50vb852l2k5055-skim-5.7.4-vim
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9z7wrravh3z1sg6bjq51jb5zyjmmzi05-skim-5.7.4 \
  /nix/store/19mqw7ra4hb5qc7v3d5h3x36zyf2q306-skim-5.7.4-man \
  /nix/store/i9vynm83bybpyby03v58z2hfp16xq3nz-skim-5.7.4-vim \
  /nix/store/36x3baw7v8ljgcjgy4g51jgfdk1axpdq-vimplugin-skim-5.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim
