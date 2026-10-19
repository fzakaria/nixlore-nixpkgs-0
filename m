From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdwatch: 0.2.8 -> 0.2.9
Date: Mon, 19 Oct 2026 11:36:45 +0000
Message-ID: <575641.c6266288166@nixpkgs.nixlore.dev>
In-Reply-To: <575641@nixpkgs.nixlore.dev>
References: <575641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575641#issuecomment-6266288166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575641`
Commit: [`ff3596c75413e4814274beaa76e1d71b0f390664`](https://github.com/NixOS/nixpkgs/commit/ff3596c75413e4814274beaa76e1d71b0f390664) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff3596c75413e4814274beaa76e1d71b0f390664..pull/575641/head))
Merge: [`69a233a59974e4a39ee59de54f755477f0123554`](https://github.com/NixOS/nixpkgs/commit/69a233a59974e4a39ee59de54f755477f0123554)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39244859009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9kk17hzszg54ydkfy5iyfkg793c95x8-mdwatch-0.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/452w73rb4h3w2ck6pgfp5bsfp05rxdcq-mdwatch-0.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfrcaznhvbll4rgq1ia34klw0l8k93j1-mdwatch-0.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdwatch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdwatch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdwatch
