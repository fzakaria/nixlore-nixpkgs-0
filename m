From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: 0.35.1 -> 0.38.0
Date: Thu, 26 Nov 2026 05:08:30 +0000
Message-ID: <541681.c7183217125@nixpkgs.nixlore.dev>
In-Reply-To: <541681@nixpkgs.nixlore.dev>
References: <541681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541681#issuecomment-7183217125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 541681`
Commit: [`05739d822eb52b9ede8bf79bf4393f45659621d5`](https://github.com/NixOS/nixpkgs/commit/05739d822eb52b9ede8bf79bf4393f45659621d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05739d822eb52b9ede8bf79bf4393f45659621d5..pull/541681/head))
Merge: [`8c9b02d39ae3b163c4c6e3259bcad0238fd7caf5`](https://github.com/NixOS/nixpkgs/commit/8c9b02d39ae3b163c4c6e3259bcad0238fd7caf5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45757533685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzif3w05hz40f3kjzmzf1p6ivpa82hlb-vcluster-0.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2d8imhadhgx195snzjs5birm92nrdlnv-vcluster-0.38.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16fm2bdjb7lmh1dq3vhlils08j86iib6-vcluster-0.38.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vcluster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vcluster

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vcluster
