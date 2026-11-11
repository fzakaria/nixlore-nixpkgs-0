From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.24.17 -> 0.24.18
Date: Wed, 11 Nov 2026 10:40:30 +0000
Message-ID: <586598.c6793632521@nixpkgs.nixlore.dev>
In-Reply-To: <586598@nixpkgs.nixlore.dev>
References: <586598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586598#issuecomment-6793632521
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586598`
Commit: [`04199d908257195a4283fb4b23a2aecb7176e85e`](https://github.com/NixOS/nixpkgs/commit/04199d908257195a4283fb4b23a2aecb7176e85e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04199d908257195a4283fb4b23a2aecb7176e85e..pull/586598/head))
Merge: [`a5652dafd294a964fc43921d7f25e3a703bbc1d5`](https://github.com/NixOS/nixpkgs/commit/a5652dafd294a964fc43921d7f25e3a703bbc1d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003353664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2df14ldypadkslcb7rps4l5imvl3ay3-mpd-0.24.18 \
  /nix/store/ncf8qnv2nk0ngfbjik02h3zq874kkf56-mpd-0.24.18 \
  /nix/store/2yvp65yrszrdcminbs2jj3pqfv2nls79-mpd-0.24.18-doc \
  /nix/store/fi8h6x8c7lkw5bgg6jpaqkkc25gzx05y-mpd-0.24.18-man \
  /nix/store/k39ks0lvdb6pxnfi327w3qrdcs7zb5wm-mpd-0.24.18-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z539zn0i9l4inxna7ii0xcz1pm545jqn-mpd-0.24.18 \
  /nix/store/va2iha4ihgskmf4zihnlz8ssj5ysxr4b-mpd-0.24.18-doc \
  /nix/store/lkfv0k18gcmcjkszvybc16i4xsir3305-mpd-0.24.18 \
  /nix/store/97wb4sjv61sg82kg9niyw991hniq48f7-mpd-0.24.18-man \
  /nix/store/xdmnkrw6allkysd088rzv8k16i2zk8vg-mpd-0.24.18-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/127ypd1mpcawrqq18lxpkqw0nanlm0j5-mpd-0.24.18 \
  /nix/store/yxk3n9b39dz81m5and2f9i9y9y1s2xd1-mpd-0.24.18-doc \
  /nix/store/lzzy75v0ipn9nyq0qlb41lcgz2hnxlmy-mpd-0.24.18 \
  /nix/store/fbbc609njzjmdbqh2vk1blwkyz3d2wcr-mpd-0.24.18-doc \
  /nix/store/p04bgw5a8gbsjd52mhfzwznvadz9h50d-mpd-0.24.18-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mpd-small
- mpd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mpd-small
- mpd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mpd
- mpd-small
