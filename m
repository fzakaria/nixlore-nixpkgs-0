From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clpeak: 3.1.0 -> 3.1.1
Date: Wed, 11 Nov 2026 14:17:05 +0000
Message-ID: <584634.c6798228254@nixpkgs.nixlore.dev>
In-Reply-To: <584634@nixpkgs.nixlore.dev>
References: <584634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584634#issuecomment-6798228254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111141705.1MuLmF9R-8mTGJgMU9zyqgVudJqWiZstHQD-yvS8H6A@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584634`
Commit: [`57f7188188a90eee78a59eb41101ba2358b028e8`](https://github.com/NixOS/nixpkgs/commit/57f7188188a90eee78a59eb41101ba2358b028e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57f7188188a90eee78a59eb41101ba2358b028e8..pull/584634/head))
Merge: [`cbcad0c27112544164bd12fc14450bb6e012cfb0`](https://github.com/NixOS/nixpkgs/commit/cbcad0c27112544164bd12fc14450bb6e012cfb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43035705227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd1nkzph7mxrszblb9ldsh8ah4s5nv08-clpeak-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljkmjb026n202i3kxbimbdhlvz9353n3-clpeak-3.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clpeak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clpeak

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clpeak
