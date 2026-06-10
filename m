From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Wed, 10 Jun 2026 06:39:53 +0000
Message-ID: <530131.c4667288270@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4667288270
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530131`
Commit: [`12547c94a9b7c0b990e35d36aa7b32b80ba61f58`](https://github.com/NixOS/nixpkgs/commit/12547c94a9b7c0b990e35d36aa7b32b80ba61f58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12547c94a9b7c0b990e35d36aa7b32b80ba61f58..pull/530131/head))
Merge: [`ddd13be98ae5f793e687960c91fa03d802238d21`](https://github.com/NixOS/nixpkgs/commit/ddd13be98ae5f793e687960c91fa03d802238d21)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27257818640

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-530131-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ln9jqm7qdpyarj5j5ymdnbqpmf97h2qj-python3.13-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/jd1vxn41l2f93barnikh7jn39gxbgbdq-python3.13-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/8lc3inn25pzjbckk7sxask4h7wgzv9yj-python3.13-langchain-fireworks-1.4.2 \
  /nix/store/0r0a6wkvdxp1bfly0qcbv4lgci946nqm-python3.13-langchain-fireworks-1.4.2-dist \
  /nix/store/jgy0z0qaa829q7jz9m1f1b0fv19bixp0-python3.14-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/x8jsw1shjj8866bbkncd3qhdkfw8n2g9-python3.14-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/ja01k0f60b4kdn8sx82rsr7r842lwk0v-python3.14-langchain-fireworks-1.4.2 \
  /nix/store/0wa13qnzr4358f62d8nq3riw0fjlabr4-python3.14-langchain-fireworks-1.4.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-530131-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cf1qvnsif12k5szc04hiapyzz947bp12-python3.13-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/55sp1bh7lf8a0bwcq242bknqw03hc81b-python3.13-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/sfn045l8r2gywk8zx0m01hzmldz7pzh3-python3.13-langchain-fireworks-1.4.2 \
  /nix/store/r5zlkxyki3i4czjh3k43f08ngz5mlw7q-python3.13-langchain-fireworks-1.4.2-dist \
  /nix/store/04d6afaisas8xaiazss1qvi4xl6gys7m-python3.14-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/kfsh355pnnaak6377gggy1hnah62qm6k-python3.14-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/ma7gwkr8sjax9rm0bkj5yigwkrwg20fv-python3.14-langchain-fireworks-1.4.2 \
  /nix/store/q1wmszb2jympsqvy0r83myqbr05z0v2c-python3.14-langchain-fireworks-1.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-530131-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lp073mzza3yxsi1h3d3r00xfk2jj5zwl-python3.14-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/d01c7fdygghqa3049n7bnlw15pcjn6bd-python3.14-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/wxxz3fb8y033kfcdf1iaahilcjbadm5c-python3.14-langchain-fireworks-1.4.2 \
  /nix/store/n3cbialcv2jk53xqm45303mhdgn1b9zh-python3.14-langchain-fireworks-1.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks

  :white_check_mark: 2 packages built:

- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
