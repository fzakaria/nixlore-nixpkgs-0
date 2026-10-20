From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-checkpoint-mongodb: 0.5.0 -> 0.5.1
Date: Tue, 20 Oct 2026 05:21:31 +0000
Message-ID: <574785.c6284022520@nixpkgs.nixlore.dev>
In-Reply-To: <574785@nixpkgs.nixlore.dev>
References: <574785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574785#issuecomment-6284022520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574785`
Commit: [`104ed3bee9fba48d52af64527bf742fa146a0a81`](https://github.com/NixOS/nixpkgs/commit/104ed3bee9fba48d52af64527bf742fa146a0a81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/104ed3bee9fba48d52af64527bf742fa146a0a81..pull/574785/head))
Merge: [`e1294f09d890a9d0a848026450a14cd473c52ddf`](https://github.com/NixOS/nixpkgs/commit/e1294f09d890a9d0a848026450a14cd473c52ddf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374048300/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dwajnv05mq741npz64f89g34z9hqj1g-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/g69953ixkihl8jmnaq7y0gp27561ch0s-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/hvy7zyccklv690i0s6fdisiimybjlzvj-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/l7509jbfzg50zi7zk44fpz3wz78b9rnc-python3.14-langgraph-checkpoint-mongodb-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqq2c9hb6j0s566mmn61nh7bgqlsgz15-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/qdlayd1bdd07issz6j8mnd4i8a8jx4zf-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/ax1hip8s7891avqv9frnvvpmn30w6g42-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/9x3blgz0s36pfy5vkjm589sic1xm02cd-python3.14-langgraph-checkpoint-mongodb-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7krfd22i4hlbbpwn2g2ivbivaz3lk691-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/1vy5vrixzy5i4ys2j9pvb08x10vpbz0g-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/ry65yjl9k6863i567xrm2xd2ky2h2d9k-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/4cfjagnidrdcgv862pjjcg5hiqsid914-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb
