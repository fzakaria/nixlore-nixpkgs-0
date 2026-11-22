From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: 2.17.0 -> 2.18.0
Date: Sun, 22 Nov 2026 09:21:58 +0000
Message-ID: <591544.c7077102502@nixpkgs.nixlore.dev>
In-Reply-To: <591544@nixpkgs.nixlore.dev>
References: <591544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591544#issuecomment-7077102502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591544`
Commit: [`068216b27fadb6c150000b35b6b17a25dbc6a3f2`](https://github.com/NixOS/nixpkgs/commit/068216b27fadb6c150000b35b6b17a25dbc6a3f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/068216b27fadb6c150000b35b6b17a25dbc6a3f2..pull/591544/head))
Merge: [`74c332f9e395c087017cdfb6c49d4a976eacf9c8`](https://github.com/NixOS/nixpkgs/commit/74c332f9e395c087017cdfb6c49d4a976eacf9c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006253229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl8db7qm51cg1wrsbw10fgl1d7jm7yjh-numcpp-2.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74dqqb52ksc0s8kz7m6v0rz304iz61g8-numcpp-2.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxw6gr8jy2fvlg7ql36nc285khbzn01d-numcpp-2.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- numcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- numcpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- numcpp
