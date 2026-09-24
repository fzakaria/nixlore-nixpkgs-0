From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-desktop/element-web: 1.12.28 -> 1.12.29
Date: Thu, 24 Sep 2026 15:31:00 +0000
Message-ID: <566542.c5817140344@nixpkgs.nixlore.dev>
In-Reply-To: <566542@nixpkgs.nixlore.dev>
References: <566542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566542#issuecomment-5817140344
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 566542`
Commit: [`3bf5a0f631e40a6304d619a1083d44c929e823b0`](https://github.com/NixOS/nixpkgs/commit/3bf5a0f631e40a6304d619a1083d44c929e823b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bf5a0f631e40a6304d619a1083d44c929e823b0..pull/566542/head))
Merge: [`f0c06ccefb824d8783045c7b4653eb34d93ef589`](https://github.com/NixOS/nixpkgs/commit/f0c06ccefb824d8783045c7b4653eb34d93ef589)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/36018400826/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/pb1pkiyffqc32hp8zfkbyx2lmd7f8fbc-element-web-1.12.29 \
  /nix/store/ilmrair1nmc45zhg6z1289ba4d6cvawh-element-desktop-1.12.29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/qfylrm3h9iid8v40chf6fw62qqq7pnql-element-desktop-1.12.29 \
  /nix/store/n5i2km8cn5fk151yalgsnrdyyayvckfm-element-web-1.12.29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/ip1azlm0rb97i5a7wvp5dlv6n3n7x772-element-web-1.12.29 \
  /nix/store/65d8df7i8kbxg4klav02ck4ild1ra3hk-element-desktop-1.12.29
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)
