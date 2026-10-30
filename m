From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: 1.7.3 -> 1.7.4
Date: Fri, 30 Oct 2026 05:17:19 +0000
Message-ID: <580718.c6515587561@nixpkgs.nixlore.dev>
In-Reply-To: <580718@nixpkgs.nixlore.dev>
References: <580718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580718#issuecomment-6515587561
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580718`
Commit: [`1f1aebb32484b5ab3bc6bb7aee7af1fd2eb122aa`](https://github.com/NixOS/nixpkgs/commit/1f1aebb32484b5ab3bc6bb7aee7af1fd2eb122aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f1aebb32484b5ab3bc6bb7aee7af1fd2eb122aa..pull/580718/head))
Merge: [`0b7a35919fce9ba7bca04eed88fb3e1a57f1708d`](https://github.com/NixOS/nixpkgs/commit/0b7a35919fce9ba7bca04eed88fb3e1a57f1708d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007110638/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2hkgqypkq1h11nz52gcx9d7v54kbnb0-fyne-1.7.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qrcishipz7klmvq4b4iwp972yac7qna-fyne-1.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkkpgjgbd5xngsh7c71wg82zqh1ff6i8-fyne-1.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fyne

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fyne

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fyne
