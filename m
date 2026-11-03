From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: 2.2.4-21120 -> 2.2.5-21124
Date: Tue, 03 Nov 2026 12:04:14 +0000
Message-ID: <579823.c6603308391@nixpkgs.nixlore.dev>
In-Reply-To: <579823@nixpkgs.nixlore.dev>
References: <579823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579823#issuecomment-6603308391
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579823`
Commit: [`607e28fd6820e283db50853eeacf31fa6f30a9f5`](https://github.com/NixOS/nixpkgs/commit/607e28fd6820e283db50853eeacf31fa6f30a9f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/607e28fd6820e283db50853eeacf31fa6f30a9f5..pull/579823/head))
Merge: [`6283139b32a6d27d1a3ebf3a7221d0ee862fbd89`](https://github.com/NixOS/nixpkgs/commit/6283139b32a6d27d1a3ebf3a7221d0ee862fbd89)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41631472116/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0cqykfhj21sg82f34b84sxqalkv0igq-orbstack-2.2.5-21124
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orbstack
