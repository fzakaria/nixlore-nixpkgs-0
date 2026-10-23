From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsel: 3.6.0 -> 3.7.0
Date: Fri, 23 Oct 2026 10:20:09 +0000
Message-ID: <553518.c6362699337@nixpkgs.nixlore.dev>
In-Reply-To: <553518@nixpkgs.nixlore.dev>
References: <553518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553518#issuecomment-6362699337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553518`
Commit: [`609d50652459c0613327489e33456118f7944fe8`](https://github.com/NixOS/nixpkgs/commit/609d50652459c0613327489e33456118f7944fe8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/609d50652459c0613327489e33456118f7944fe8..pull/553518/head))
Merge: [`3abb91af4b76a9e04bba988c67ea8cfcd550848f`](https://github.com/NixOS/nixpkgs/commit/3abb91af4b76a9e04bba988c67ea8cfcd550848f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39937597527/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7pi1wnswgxim29gnins7lslnfrfs58ph-fsel-3.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpq2yv3ngzfv86y57spsqq85ca873ma5-fsel-3.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fsel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fsel

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
