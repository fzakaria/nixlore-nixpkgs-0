From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tup: minor refactor
Date: Wed, 03 Jun 2026 10:40:29 +0000
Message-ID: <527507.c4611476669@nixpkgs.nixlore.dev>
In-Reply-To: <527507@nixpkgs.nixlore.dev>
References: <527507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527507#issuecomment-4611476669
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527507`
Commit: [`ff9bbc194a3b59dbf6045dc93e19088f79803b48`](https://github.com/NixOS/nixpkgs/commit/ff9bbc194a3b59dbf6045dc93e19088f79803b48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff9bbc194a3b59dbf6045dc93e19088f79803b48..pull/527507/head))
Merge: [`4ce93a4259137e661fde4a105208e60fe5b55f7e`](https://github.com/NixOS/nixpkgs/commit/4ce93a4259137e661fde4a105208e60fe5b55f7e)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26879298722

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527507-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/1xyakdnhklflkyan7skvppqhb38wjry3-tup-0.8 \
  /nix/store/m7hqcyj77c50sknkhqrr1p411jdjgxvb-tup-0.8-bin \
  /nix/store/cyvl0fp9lsfixzs1lc574v9yc4mjdixs-tup-0.8-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527507-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/9p1vn121cslvdakkzf3y8lfvr3w6g9zf-tup-0.8 \
  /nix/store/5cbrpbhkw45l9898mjigh8pgbzngkh48-tup-0.8-bin \
  /nix/store/5r82q6ncdzqwryf0gb1hmdw37jdndrvb-tup-0.8-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
