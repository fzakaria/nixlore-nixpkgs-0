From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-dnscollector: 3.2.0 -> 3.2.2
Date: Sat, 24 Oct 2026 23:32:42 +0000
Message-ID: <578098.c6390917954@nixpkgs.nixlore.dev>
In-Reply-To: <578098@nixpkgs.nixlore.dev>
References: <578098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578098#issuecomment-6390917954
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578098`
Commit: [`fbea54019a45aa4984914f77f7ef92951289a05b`](https://github.com/NixOS/nixpkgs/commit/fbea54019a45aa4984914f77f7ef92951289a05b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbea54019a45aa4984914f77f7ef92951289a05b..pull/578098/head))
Merge: [`29c1c8fcf77eeccc4f33e5dffc51def1ad49b310`](https://github.com/NixOS/nixpkgs/commit/29c1c8fcf77eeccc4f33e5dffc51def1ad49b310)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142282531/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rxjhvgh8jrwrzw2v71jw4czya4nchf2-go-dnscollector-3.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7lay5m4vrwvsy3r46b6hl54m4fkxp18-go-dnscollector-3.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44l1margds1bk49dgqpkprdrdisyfx40-go-dnscollector-3.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-dnscollector

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-dnscollector

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-dnscollector
