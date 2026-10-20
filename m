From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: 0.25.1 -> 0.26.0
Date: Tue, 20 Oct 2026 07:31:13 +0000
Message-ID: <574199.c6285797660@nixpkgs.nixlore.dev>
In-Reply-To: <574199@nixpkgs.nixlore.dev>
References: <574199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574199#issuecomment-6285797660
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574199`
Commit: [`904b553f37a04a45a1466a76eb757406a897b5d0`](https://github.com/NixOS/nixpkgs/commit/904b553f37a04a45a1466a76eb757406a897b5d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/904b553f37a04a45a1466a76eb757406a897b5d0..pull/574199/head))
Merge: [`3d6d3b58df6ec748e51bc47f3262245e1e9d1eb8`](https://github.com/NixOS/nixpkgs/commit/3d6d3b58df6ec748e51bc47f3262245e1e9d1eb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39383586809/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlkdi8ksb439rfxffcxw1bry0w33rk6r-gi-crystal-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g06qvyg536vkfb492jhyiva87h6w4bgv-gi-crystal-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qs97v29gcd5pbn2ab9l5zmf162li13gj-gi-crystal-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gi-crystal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gi-crystal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gi-crystal
