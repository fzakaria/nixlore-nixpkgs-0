From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Fri, 06 Nov 2026 18:27:55 +0000
Message-ID: <576696.c6692310623@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6692310623
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 576696`
Commit: [`be40ac3a0544cd8345c84257bc4597b05a8f631e`](https://github.com/NixOS/nixpkgs/commit/be40ac3a0544cd8345c84257bc4597b05a8f631e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be40ac3a0544cd8345c84257bc4597b05a8f631e..pull/576696/head))
Merge: [`2db7fdfad0cd180bd3d16470fb42386d3fcc3d59`](https://github.com/NixOS/nixpkgs/commit/2db7fdfad0cd180bd3d16470fb42386d3fcc3d59)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/42249427847/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/llm4v31zgps110kwzxlqaqz5vhhckh8n-ibus-mozc-3.35.6354 \
  /nix/store/91hvainfp0iynimank766agfrbgmbcb5-mozc-server-3.35.6354 \
  /nix/store/w7mj8n2hi2njhmqpd3w1psz3j5yjq1mb-emacs-mozc-3.35.6354 \
  /nix/store/5yn9xrsbiy06rbnxd2crnjj0jdir55z6-ibus-mozc-3.35.6354 \
  /nix/store/ndmkg2m1z81aj2rb6pzsg2fqafk9mcjw-mozc-server-3.35.6354 \
  /nix/store/xanw9ljs8r0hi42fjqf5y8s4qzgckpa7-fcitx5-mozc-3.35.6354 \
  /nix/store/cl1makj88xlw22ydd791xhjf35irzp2y-bazel-9.3.2 \
  /nix/store/69id24cgiliqlngdagc1wqz57q4a0wjz-fcitx5-mozc-3.35.6354
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/zvrcdbk0wzq9aq6papcvkppwr8z7qb93-bazel-9.3.2 \
  /nix/store/p8qllqvds6akmnfckp1cz3hp8b23l2yq-mozc-server-3.35.6354 \
  /nix/store/r5qq0rxzyb0zq9gji9623z7zjna51snl-fcitx5-mozc-3.35.6354 \
  /nix/store/h57605js6l8h3l5270v7g86vsj85009w-emacs-mozc-3.35.6354 \
  /nix/store/99skfyffljkjqfxp84fn037v0iwpk7il-mozc-server-3.35.6354 \
  /nix/store/j5ia583s7wshgk6di2fjf40h7pk3jljc-ibus-mozc-3.35.6354 \
  /nix/store/r0ch9h9iwqpxx6r12lna7hwdlxxj7147-fcitx5-mozc-3.35.6354 \
  /nix/store/pgwwb6d62gxfyay2h4bl8abkw4gd2lxp-ibus-mozc-3.35.6354
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/dikcfl417zjzfdd2ybqczrfg8y18lmky-bazel-9.3.2
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- bazel_9
- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- emacs-mozc
- mozc
- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- bazel_9
- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- emacs-mozc
- mozc
- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- bazel_9
