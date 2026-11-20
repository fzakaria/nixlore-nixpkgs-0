From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scip-go: 0.2.9 -> 0.2.10
Date: Fri, 20 Nov 2026 20:25:38 +0000
Message-ID: <590971.c7049813758@nixpkgs.nixlore.dev>
In-Reply-To: <590971@nixpkgs.nixlore.dev>
References: <590971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590971#issuecomment-7049813758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590971`
Commit: [`4d62abf0c54fb90238d2df133a4fbce0914cc695`](https://github.com/NixOS/nixpkgs/commit/4d62abf0c54fb90238d2df133a4fbce0914cc695) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d62abf0c54fb90238d2df133a4fbce0914cc695..pull/590971/head))
Merge: [`4da852a45bbc9986da1a570485f66851f4914fc2`](https://github.com/NixOS/nixpkgs/commit/4da852a45bbc9986da1a570485f66851f4914fc2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810372333/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xpc22pm2kvi7lb3jqqx5dr20c451im7x-scip-go-0.2.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vdwgqw4g3457msdazrzq9a1n5zwwr71-scip-go-0.2.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpxhp5pb0izciqk6ng75s561d03d75mk-scip-go-0.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scip-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scip-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- scip-go
