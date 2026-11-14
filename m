From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-llms-openai: 0.9.0 -> 0.9.1
Date: Sat, 14 Nov 2026 11:20:32 +0000
Message-ID: <561141.c6876505323@nixpkgs.nixlore.dev>
In-Reply-To: <561141@nixpkgs.nixlore.dev>
References: <561141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561141#issuecomment-6876505323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 561141`
Commit: [`0d009abc63e16ae2e2d1fac86e3403fde0480706`](https://github.com/NixOS/nixpkgs/commit/0d009abc63e16ae2e2d1fac86e3403fde0480706) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d009abc63e16ae2e2d1fac86e3403fde0480706..pull/561141/head))
Merge: [`900d6c3595af5965e0c787aef8da312164096e7a`](https://github.com/NixOS/nixpkgs/commit/900d6c3595af5965e0c787aef8da312164096e7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43579178085/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46dan1bjb5f87w4dy49g51aydgzwwkba-python3.13-llama-index-llms-openai-0.8.4 \
  /nix/store/6g0gxz0056n3x88xy9hjssl6mi4wvv01-python3.13-llama-index-llms-openai-0.8.4-dist \
  /nix/store/4ikjnpd8vf3872pflakr9ks1raiplk7r-python3.14-llama-index-llms-openai-0.8.4 \
  /nix/store/ig21qssyv7mjpl61167f7hv7d5kka89q-python3.14-llama-index-llms-openai-0.8.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/by9c2zhgs3a3di6kin56wmn2vyxxm6rz-python3.14-llama-index-llms-openai-0.8.4 \
  /nix/store/klp4sa0vi6c7jpfm2inm3d8whww2zp5h-python3.13-llama-index-llms-openai-0.8.4-dist \
  /nix/store/7r7rra7iajfi5wz46azvgcf3p2dj7r2j-python3.14-llama-index-llms-openai-0.8.4-dist \
  /nix/store/104pimppbg8m325mw30mxaj4yhhap88r-python3.13-llama-index-llms-openai-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzsy1nmvwib4rqmqq5ivsm58d6g4x796-python3.13-llama-index-llms-openai-0.8.4-dist \
  /nix/store/5f0v0c15dw6aw4ygr9ykb4csmgvb22cy-python3.14-llama-index-llms-openai-0.8.4-dist \
  /nix/store/q3kpwsg8spwalgl1vkll8k6zi6rlfmh6-python3.13-llama-index-llms-openai-0.8.4 \
  /nix/store/9d0352bskdngk4mlzppsai575f1909ix-python3.14-llama-index-llms-openai-0.8.4
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-llms-openai-like
- python314Packages.llama-index-cli
- python314Packages.llama-index
- python314Packages.llama-index-llms-openai-like
- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-llms-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-cli
- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- paperless-ngx
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-llms-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-llms-openai-like

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai
