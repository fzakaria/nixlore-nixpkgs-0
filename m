From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-venice: 0.9.0 -> 0.9.1
Date: Fri, 13 Nov 2026 07:15:48 +0000
Message-ID: <587488.c6846717476@nixpkgs.nixlore.dev>
In-Reply-To: <587488@nixpkgs.nixlore.dev>
References: <587488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587488#issuecomment-6846717476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587488`
Commit: [`1686e8e81028a3f8e8d7ac9ba4776d310f91c60b`](https://github.com/NixOS/nixpkgs/commit/1686e8e81028a3f8e8d7ac9ba4776d310f91c60b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1686e8e81028a3f8e8d7ac9ba4776d310f91c60b..pull/587488/head))
Merge: [`d960d328b0c96f2905f9f0c7a33fa01e7a47098b`](https://github.com/NixOS/nixpkgs/commit/d960d328b0c96f2905f9f0c7a33fa01e7a47098b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43383403672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i13ykzk4c5id9vjzmdpxk3wfk3s34hl8-python3.14-llm-venice-0.9.1-dist \
  /nix/store/9z19arhir5bhm1948fsip93vqq46fhxn-python3.13-llm-venice-0.9.1-dist \
  /nix/store/9zc4lc0ckx8c634v6x7ypdksd14xkay3-python3.14-llm-venice-0.9.1 \
  /nix/store/vp39wzmxic0xb9ybihz165iy2js52h6h-python3.13-llm-venice-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hzanc4k3vs9bcxh0g0nmx3k5dl19hkvs-python3.13-llm-venice-0.9.1-dist \
  /nix/store/hzdrdjrni8pb52352ws5zf5z832vq8hg-python3.14-llm-venice-0.9.1 \
  /nix/store/rs0jdc3da0x7fqsxc978sj1b3fg395yk-python3.13-llm-venice-0.9.1 \
  /nix/store/c8s7vp709yqmm93101vpljm04klf2b6d-python3.14-llm-venice-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5n9cia8k3f0hmb96mggqb1nbqylv7m8-python3.14-llm-venice-0.9.1 \
  /nix/store/r5ljblvmd8rwdaj1lbjs9sdw6qbcnwil-python3.13-llm-venice-0.9.1-dist \
  /nix/store/zyi8klmkddfsanhmk88lp86aj10792kh-python3.13-llm-venice-0.9.1 \
  /nix/store/ypgb2jnr9zf050087f04n9vd610092r1-python3.14-llm-venice-0.9.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llm-venice
- python314Packages.llm-venice

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llm-venice
- python313Packages.llm-venice

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llm-venice
- python314Packages.llm-venice
