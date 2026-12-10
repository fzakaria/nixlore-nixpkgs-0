From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: 1.5.0 -> 1.6.0
Date: Thu, 10 Dec 2026 22:54:16 +0000
Message-ID: <600166.c7603272155@nixpkgs.nixlore.dev>
In-Reply-To: <600166@nixpkgs.nixlore.dev>
References: <600166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600166#issuecomment-7603272155
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600166`
Commit: [`cc879976de26d3d90839b08ef3c0b435a6b93033`](https://github.com/NixOS/nixpkgs/commit/cc879976de26d3d90839b08ef3c0b435a6b93033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc879976de26d3d90839b08ef3c0b435a6b93033..pull/600166/head))
Merge: [`6c3e11b1c71ba0b726bb23a8ba4b09a028c73c4a`](https://github.com/NixOS/nixpkgs/commit/6c3e11b1c71ba0b726bb23a8ba4b09a028c73c4a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48665574132/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zp4y1rg0zjr830n9qvr3zcp42fpjgjb9-python3.14-nexus-rpc-1.6.0 \
  /nix/store/kwy1qg87zyhh5qxwr2zk4cgq3a0g75dp-python3.13-nexus-rpc-1.6.0-dist \
  /nix/store/zzzbjzqz0cd4d7s66zamqi35lw8hlag9-python3.13-nexus-rpc-1.6.0 \
  /nix/store/5gi5b7m26ci1dw6bh5pvwmwf6qrpp7bj-python3.14-nexus-rpc-1.6.0-dist
```
---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.temporalio
- python314Packages.openai-agents
- python314Packages.temporalio
- agentic-radar
- python313Packages.openai-agents

  :white_check_mark: 2 packages built:

- python313Packages.nexusrpc
- python314Packages.nexusrpc
