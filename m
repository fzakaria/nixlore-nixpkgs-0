From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-agave: 4.2.0 -> 4.2.2
Date: Fri, 23 Oct 2026 10:41:21 +0000
Message-ID: <553600.c6363050471@nixpkgs.nixlore.dev>
In-Reply-To: <553600@nixpkgs.nixlore.dev>
References: <553600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553600#issuecomment-6363050471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553600`
Commit: [`23d7e7e40c114b7461e2886e4f36356559bdccf2`](https://github.com/NixOS/nixpkgs/commit/23d7e7e40c114b7461e2886e4f36356559bdccf2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23d7e7e40c114b7461e2886e4f36356559bdccf2..pull/553600/head))
Merge: [`d679586ff7de75a21f3b0fa776f302feaa91edb3`](https://github.com/NixOS/nixpkgs/commit/d679586ff7de75a21f3b0fa776f302feaa91edb3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39936654518/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9zfsykpz0ac826wfkmfnf43a91gnmg8-solana-agave-4.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzvsgwmv01w4pf3838ra0gq686r0fcz8-solana-agave-4.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solana-agave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solana-agave

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- solana-agave
