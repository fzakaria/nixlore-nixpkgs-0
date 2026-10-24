From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arity: 0.24.0 -> 0.26.0
Date: Sat, 24 Oct 2026 22:56:17 +0000
Message-ID: <578410.c6390588931@nixpkgs.nixlore.dev>
In-Reply-To: <578410@nixpkgs.nixlore.dev>
References: <578410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578410#issuecomment-6390588931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578410`
Commit: [`d7213357ae8ce62734aa7dad8e3a958264c25c81`](https://github.com/NixOS/nixpkgs/commit/d7213357ae8ce62734aa7dad8e3a958264c25c81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7213357ae8ce62734aa7dad8e3a958264c25c81..pull/578410/head))
Merge: [`f20b6197b3fff832e9700f5016ad55845cf55420`](https://github.com/NixOS/nixpkgs/commit/f20b6197b3fff832e9700f5016ad55845cf55420)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139421902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0y5jb77cdphy0sn0ma5rmwqvjc8mcl0-arity-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nld5qhfxk2mkg1h0rs1iwzl0ncx0psqn-arity-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arity

---
### `aarch64-linux`

  :x: 1 package failed to build:

- arity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arity
