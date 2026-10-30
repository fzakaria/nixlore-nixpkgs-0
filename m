From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-dashboard: 2.94.0 -> 2.98.0
Date: Fri, 30 Oct 2026 19:59:09 +0000
Message-ID: <559696.c6532292842@nixpkgs.nixlore.dev>
In-Reply-To: <559696@nixpkgs.nixlore.dev>
References: <559696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559696#issuecomment-6532292842
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559696`
Commit: [`557e9149992d6344273c9c5c5dbe4a393d526f5d`](https://github.com/NixOS/nixpkgs/commit/557e9149992d6344273c9c5c5dbe4a393d526f5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/557e9149992d6344273c9c5c5dbe4a393d526f5d..pull/559696/head))
Merge: [`594770ea923ee2b25c9296295e3b3038cb2e07c7`](https://github.com/NixOS/nixpkgs/commit/594770ea923ee2b25c9296295e3b3038cb2e07c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41117855248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c7g0irg9gw3l2pjw30p4wqgrsrk6p7n-netbird-dashboard-2.96.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z99bja3fz6qww7bvy4kn8mhl4dssz5vf-netbird-dashboard-2.96.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- netbird-dashboard
