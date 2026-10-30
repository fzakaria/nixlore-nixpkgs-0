From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-mcp-server: 1.9.0 -> 1.13.0
Date: Fri, 30 Oct 2026 05:22:05 +0000
Message-ID: <580684.c6515648211@nixpkgs.nixlore.dev>
In-Reply-To: <580684@nixpkgs.nixlore.dev>
References: <580684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580684#issuecomment-6515648211
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580684`
Commit: [`02ee61519ddcf124efce476bf8f573a14a2914db`](https://github.com/NixOS/nixpkgs/commit/02ee61519ddcf124efce476bf8f573a14a2914db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02ee61519ddcf124efce476bf8f573a14a2914db..pull/580684/head))
Merge: [`02531ec701c702267fc17dd20ac1f1cc856b6aca`](https://github.com/NixOS/nixpkgs/commit/02531ec701c702267fc17dd20ac1f1cc856b6aca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007228324/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9g8l0g80m175dckrnfl3kjfl78vpqqv-gitea-mcp-server-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vjwxkv6z6nymfgzivvqpa0dqn2fy5pi-gitea-mcp-server-1.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7ycyr31lrafv25n1r2g193ikilqgqp4-gitea-mcp-server-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea-mcp-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea-mcp-server
