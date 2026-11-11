From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sql: 0.3.11 -> 0.3.13
Date: Wed, 11 Nov 2026 13:14:27 +0000
Message-ID: <585766.c6796798480@nixpkgs.nixlore.dev>
In-Reply-To: <585766@nixpkgs.nixlore.dev>
References: <585766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585766#issuecomment-6796798480
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585766`
Commit: [`5c1eab3b79bc85c25839dc656c1eeffa675e4118`](https://github.com/NixOS/nixpkgs/commit/5c1eab3b79bc85c25839dc656c1eeffa675e4118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c1eab3b79bc85c25839dc656c1eeffa675e4118..pull/585766/head))
Merge: [`c542731729fd99d940c2df26597fcbfb3bfc349d`](https://github.com/NixOS/nixpkgs/commit/c542731729fd99d940c2df26597fcbfb3bfc349d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43024141355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xpiplbx6fvwzpbmaagkrwncsyg3i4hy-diffsitter-0.8.4 \
  /nix/store/704dq5najdg72m1v567wjk40rib7pvmw-evil-helix-20250915 \
  /nix/store/wnx2lijwb5j0j7c4bw6ccb2h9hyqmlcy-steelix-0-unstable-2026-10-22 \
  /nix/store/gs1gcr85jn2ag85k6bhaviw58yhldfdg-tree-sitter-sql-0.3.12 \
  /nix/store/8g7ix8ggbfynda4fy8qbqg7s3mfnwkbw-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3ab3m4yhmkj3y2hds1fraq6966dyq41-steelix-0-unstable-2026-10-22 \
  /nix/store/cf10hxfpw9q5pvv683l1rmcnbrf38yj1-evil-helix-20250915 \
  /nix/store/pnj2i1h05gi8p4d4xhddvxb6vzlxaczr-helix-25.07.1 \
  /nix/store/3d9q5x1lynywsbbnh2irmvqw4rwvf5vx-tree-sitter-sql-0.3.12 \
  /nix/store/mhfdq22a1cqxyr631zvfj7ip4xqabwqb-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5i9ik75sjzsnhmzvhlynr6x7r6718mc-helix-25.07.1 \
  /nix/store/3ky0icf5i4xqh34j67l0hrmhcn3yisnc-steelix-0-unstable-2026-10-22 \
  /nix/store/jssr7b7blymx5x9prgf2m8sdxjzx266g-evil-helix-20250915 \
  /nix/store/rbq83674wil3ny143yva55zwz3pcsaj7-diffsitter-0.8.4 \
  /nix/store/j28mz502fjm8ya1rwfwxc87gjb0na3sx-tree-sitter-sql-0.3.12
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sql
- diffsitter
- steelix

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sql
- diffsitter
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-sql
