From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt-extras: 2026-05-04 -> 2026-11-05
Date: Fri, 23 Oct 2026 02:13:12 +0000
Message-ID: <559543.c6355741585@nixpkgs.nixlore.dev>
In-Reply-To: <559543@nixpkgs.nixlore.dev>
References: <559543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559543#issuecomment-6355741585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559543`
Commit: [`0bdfb18ade6aef6e07d12204fa18760b32116522`](https://github.com/NixOS/nixpkgs/commit/0bdfb18ade6aef6e07d12204fa18760b32116522) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bdfb18ade6aef6e07d12204fa18760b32116522..pull/559543/head))
Merge: [`6a37eadead0aa09e14835e7edf3dc4fc26c6bd52`](https://github.com/NixOS/nixpkgs/commit/6a37eadead0aa09e14835e7edf3dc4fc26c6bd52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888048738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jh39qsw37jpb6bjk7pplwd959gs6q2m-sbt-extras-2026-08-30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jhjxydw82crlhj8dfhib6h6dxk2r64d-sbt-extras-2026-08-30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yvpgg3p2hlmw8wkf5bpawx6g9cv49a6w-sbt-extras-2026-08-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sbt-extras

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sbt-extras

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sbt-extras
