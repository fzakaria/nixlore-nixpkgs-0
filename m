From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lis: 2.1.20 -> 2.1.24
Date: Tue, 24 Nov 2026 06:36:02 +0000
Message-ID: <592134.c7124099478@nixpkgs.nixlore.dev>
In-Reply-To: <592134@nixpkgs.nixlore.dev>
References: <592134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592134#issuecomment-7124099478
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592134`
Commit: [`572c3ef337f26eb92224997cb2229274e7f8e334`](https://github.com/NixOS/nixpkgs/commit/572c3ef337f26eb92224997cb2229274e7f8e334) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/572c3ef337f26eb92224997cb2229274e7f8e334..pull/592134/head))
Merge: [`0527ac0bfbf1bf552cc0123703c8295dfdf31508`](https://github.com/NixOS/nixpkgs/commit/0527ac0bfbf1bf552cc0123703c8295dfdf31508)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45339121948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mll21a0sbdhv31bxk0y8kxd6rymzk6q3-lis-2.1.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4bcjmknp4lzcb94hcgii2xgp67bdwmr-lis-2.1.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ahls9gsph9k5nnzjrm8j70kh9ln7p9f-lis-2.1.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lis
