From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] questdb: 9.4.3 -> 10.2.0
Date: Fri, 23 Oct 2026 13:12:35 +0000
Message-ID: <549989.c6365691821@nixpkgs.nixlore.dev>
In-Reply-To: <549989@nixpkgs.nixlore.dev>
References: <549989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549989#issuecomment-6365691821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549989`
Commit: [`eb93a58846d72b85e88f7887fc918db52406d3c6`](https://github.com/NixOS/nixpkgs/commit/eb93a58846d72b85e88f7887fc918db52406d3c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb93a58846d72b85e88f7887fc918db52406d3c6..pull/549989/head))
Merge: [`169d7d41d675408e8d87ed3882731031ad0efffc`](https://github.com/NixOS/nixpkgs/commit/169d7d41d675408e8d87ed3882731031ad0efffc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39958904944/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2wk00g31rscj26slbzi0mzxrvycfq8p-questdb-10.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6ascy8d3dc7viglca3cy8mmh40waapa-questdb-10.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- questdb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- questdb

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
