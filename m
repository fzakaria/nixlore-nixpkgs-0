From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llama-index-readers-database: 0.6.0 -> 0.7.0
Date: Fri, 30 Oct 2026 21:53:36 +0000
Message-ID: <558663.c6534299684@nixpkgs.nixlore.dev>
In-Reply-To: <558663@nixpkgs.nixlore.dev>
References: <558663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558663#issuecomment-6534299684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 558663`
Commit: [`3b6c3795a90b3449eb4aee8ef8837aa4fb204460`](https://github.com/NixOS/nixpkgs/commit/3b6c3795a90b3449eb4aee8ef8837aa4fb204460) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b6c3795a90b3449eb4aee8ef8837aa4fb204460..pull/558663/head))
Merge: [`7a5e79f44aaffe2d1ffe972e95cb0d81d53ea38a`](https://github.com/NixOS/nixpkgs/commit/7a5e79f44aaffe2d1ffe972e95cb0d81d53ea38a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41120358243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3mqrrp6mnqqrnzl9h2czinxkpn664xm-python3.13-llama-index-readers-database-0.7.0 \
  /nix/store/hy5sd3jh77rlkrf1629syc575i5asnff-python3.14-llama-index-readers-database-0.7.0 \
  /nix/store/qk3m75939w5nm01i056zy9nak05wh30b-python3.14-llama-index-readers-database-0.7.0-dist \
  /nix/store/zk9zh14f681kasg4h8ij3qa8d81z5p6z-python3.13-llama-index-readers-database-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8php4nqmbncjb69rlsf6y9bg70f4bkf3-python3.13-llama-index-readers-database-0.7.0-dist \
  /nix/store/d23ydrd6q1g6b3qbhy8qp0sasas6hsjk-python3.14-llama-index-readers-database-0.7.0-dist \
  /nix/store/h28hyqxmy44zj9hlr85x7rc6jsjyh890-python3.14-llama-index-readers-database-0.7.0 \
  /nix/store/f0v4s455b0pggd46abjj6l10xbiq7vn7-python3.13-llama-index-readers-database-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c4i9nn6kbncw4r4jd44407mqbin8w3b4-python3.14-llama-index-readers-database-0.7.0-dist \
  /nix/store/rxxlg6x2jill77l4qc6rckqmly52bbiw-python3.13-llama-index-readers-database-0.7.0-dist \
  /nix/store/649llis4abd1zh79d2774nni7s4xsnmf-python3.13-llama-index-readers-database-0.7.0 \
  /nix/store/7m35msh533ic4c8cvsy57fnchs2gq20k-python3.14-llama-index-readers-database-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-database
- python314Packages.llama-index-readers-database

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-database
- python314Packages.llama-index-readers-database
