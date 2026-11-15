From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfox: 1.0.13 -> 1.1.0
Date: Sun, 15 Nov 2026 00:02:42 +0000
Message-ID: <588053.c6886290061@nixpkgs.nixlore.dev>
In-Reply-To: <588053@nixpkgs.nixlore.dev>
References: <588053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588053#issuecomment-6886290061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588053`
Commit: [`13bc5dcd68d031c2b681709daf8c9bc7b0c0da4a`](https://github.com/NixOS/nixpkgs/commit/13bc5dcd68d031c2b681709daf8c9bc7b0c0da4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13bc5dcd68d031c2b681709daf8c9bc7b0c0da4a..pull/588053/head))
Merge: [`09b0e3c4791b5d7d256acc56ab59fa180822acee`](https://github.com/NixOS/nixpkgs/commit/09b0e3c4791b5d7d256acc56ab59fa180822acee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655717622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7bx93zbkak2s6ardk0g1dcqrj0walzh-vfox-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbxm2758vrjfv5vp1xrpjqsq54lmabpn-vfox-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2s541ncmdsmqli3dl1gbfd7f88ngfdk2-vfox-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vfox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vfox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vfox
