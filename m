From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudquery: 6.51.0 -> 6.51.1
Date: Fri, 27 Nov 2026 22:22:13 +0000
Message-ID: <594342.c7229270271@nixpkgs.nixlore.dev>
In-Reply-To: <594342@nixpkgs.nixlore.dev>
References: <594342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594342#issuecomment-7229270271
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594342`
Commit: [`f1d3b7bc8a1dba32b5f3ca817354bf3003274d8b`](https://github.com/NixOS/nixpkgs/commit/f1d3b7bc8a1dba32b5f3ca817354bf3003274d8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1d3b7bc8a1dba32b5f3ca817354bf3003274d8b..pull/594342/head))
Merge: [`25c6ab67d6d5c0f3990ef6fdde131e93f1ff25a4`](https://github.com/NixOS/nixpkgs/commit/25c6ab67d6d5c0f3990ef6fdde131e93f1ff25a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075448985/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8a98p7i34zrigl5584jkj0v5yizkxk6-cloudquery-6.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vmlvia3qrhvz2mywav6pgvvkc07r9lx-cloudquery-6.51.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5hg5isicdql927lnlxxhk14riwpj3yxv-cloudquery-6.51.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudquery

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudquery

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudquery
