From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.33.1 -> 3.34.0
Date: Wed, 02 Dec 2026 04:18:55 +0000
Message-ID: <596015.c7334781974@nixpkgs.nixlore.dev>
In-Reply-To: <596015@nixpkgs.nixlore.dev>
References: <596015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596015#issuecomment-7334781974
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596015`
Commit: [`58a991d4354f722a9ef42a530e246f6ef2987492`](https://github.com/NixOS/nixpkgs/commit/58a991d4354f722a9ef42a530e246f6ef2987492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58a991d4354f722a9ef42a530e246f6ef2987492..pull/596015/head))
Merge: [`e14c18fd77bb362162638271e7f65a51c1ad1309`](https://github.com/NixOS/nixpkgs/commit/e14c18fd77bb362162638271e7f65a51c1ad1309)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46805255419/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9s61zb6wmggbh9yczx6jj1cs860w7v4g-crowbar-4.2 \
  /nix/store/h1xh726ip9j8pzgpcpqsqm6mgs9s0vr4-remmina-1.4.44 \
  /nix/store/w352rlqqbrh0p5nr8sblgz22vylmrzdf-crowbar-4.2-dist \
  /nix/store/3sxbgih37848ngavkgdiii5xpqh768nv-medusa-2.3 \
  /nix/store/mh8hpzk37rclwg10xc70yim6hrsmw6bk-medusa-2.3-man \
  /nix/store/xczh0k7cq4c41jyza1njhzriwn7kln98-freerdp-3.34.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- brutespray

  :white_check_mark: 4 packages built:

- crowbar
- freerdp
- medusa
- remmina
