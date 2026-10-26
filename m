From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-server: 1.96.1 -> 2.9.0
Date: Mon, 26 Oct 2026 04:17:59 +0000
Message-ID: <542930.c6408117808@nixpkgs.nixlore.dev>
In-Reply-To: <542930@nixpkgs.nixlore.dev>
References: <542930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542930#issuecomment-6408117808
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542930`
Commit: [`b1e28fa3483caebddd7d96bcb77e02a5aa81b3b9`](https://github.com/NixOS/nixpkgs/commit/b1e28fa3483caebddd7d96bcb77e02a5aa81b3b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1e28fa3483caebddd7d96bcb77e02a5aa81b3b9..pull/542930/head))
Merge: [`7f9592be07a865a93ff0670aceb06b4f57196cb9`](https://github.com/NixOS/nixpkgs/commit/7f9592be07a865a93ff0670aceb06b4f57196cb9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40266991029/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/103xb7798ndnjywcrx8snvi1cszcr4lv-svix-server-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3q31g9m42xg9xisv2mb7crdjqw3wfx1-svix-server-2.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdah4a3kk9mwynj6rg9gsfg07mga6j17-svix-server-2.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- svix-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- svix-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- svix-server
