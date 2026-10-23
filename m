From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-snippets: 3.4.7 -> 3.4.10
Date: Fri, 23 Oct 2026 12:29:40 +0000
Message-ID: <552090.c6364899798@nixpkgs.nixlore.dev>
In-Reply-To: <552090@nixpkgs.nixlore.dev>
References: <552090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552090#issuecomment-6364899798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552090`
Commit: [`685cae24da49ff4f2a6e11da1fa3db9353d34cd9`](https://github.com/NixOS/nixpkgs/commit/685cae24da49ff4f2a6e11da1fa3db9353d34cd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/685cae24da49ff4f2a6e11da1fa3db9353d34cd9..pull/552090/head))
Merge: [`f22228a5c08a15d06f06504a39fffc95da96ba27`](https://github.com/NixOS/nixpkgs/commit/f22228a5c08a15d06f06504a39fffc95da96ba27)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953044722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6k9xrr5qvhwsw7cw5hs8g1h9nzmpw5aw-coc-snippets-3.4.10 \
  /nix/store/qw5gpic80sd5fpm99sblxzc7ad6s0yv3-vimplugin-coc-snippets-3.4.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgmpfkhnldb63l0jq7p8f7f9y6qz510i-coc-snippets-3.4.10 \
  /nix/store/j8m9mc52s9vr6pqzqbcj6j8ffg2a4pqz-vimplugin-coc-snippets-3.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z501p9x4cqv0j6rz0iidgql5j92jmq2j-vimplugin-coc-snippets-3.4.10 \
  /nix/store/hqf6bdhd5lq0051zkk5scm6378iyw41k-coc-snippets-3.4.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-snippets
- vimPlugins.coc-snippets

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-snippets
- vimPlugins.coc-snippets

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-snippets
- vimPlugins.coc-snippets
