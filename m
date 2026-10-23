From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bella: 0.1.11 -> 0.1.13
Date: Fri, 23 Oct 2026 03:22:17 +0000
Message-ID: <558757.c6356598473@nixpkgs.nixlore.dev>
In-Reply-To: <558757@nixpkgs.nixlore.dev>
References: <558757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558757#issuecomment-6356598473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558757`
Commit: [`93fbaf85ff2744fd2e9b4573ec3228f69dbcbe0c`](https://github.com/NixOS/nixpkgs/commit/93fbaf85ff2744fd2e9b4573ec3228f69dbcbe0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93fbaf85ff2744fd2e9b4573ec3228f69dbcbe0c..pull/558757/head))
Merge: [`ab535e85692bb642972f4028d4252d1491b680c6`](https://github.com/NixOS/nixpkgs/commit/ab535e85692bb642972f4028d4252d1491b680c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39894245084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dmv9p6ijcskg02pf04n5bq3dc6f0qmh-bella-0.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82i5r7gnxwzn1s55244ncspn75165a1n-bella-0.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bella

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bella

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
