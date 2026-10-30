From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-gtk-theme: 0-unstable-2021-06-08 -> 2.6.7-unstable-2021-06-08
Date: Fri, 30 Oct 2026 14:25:57 +0000
Message-ID: <575728.c6525150504@nixpkgs.nixlore.dev>
In-Reply-To: <575728@nixpkgs.nixlore.dev>
References: <575728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575728#issuecomment-6525150504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575728`
Commit: [`361682507cae7a71b585e69d9aa43a6182d0fd3e`](https://github.com/NixOS/nixpkgs/commit/361682507cae7a71b585e69d9aa43a6182d0fd3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/361682507cae7a71b585e69d9aa43a6182d0fd3e..pull/575728/head))
Merge: [`8e4720bea7a3045583725db7846ed98fa4221cd2`](https://github.com/NixOS/nixpkgs/commit/8e4720bea7a3045583725db7846ed98fa4221cd2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41070897607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7knm3r7f2n2bbl61jsfgms9b3vzl222-numix-gtk-theme-2.6.7-unstable-2021-06-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/izgxzfd1k4nsgkk49y43rdmd3233djqr-numix-gtk-theme-2.6.7-unstable-2021-06-08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/al99jhh5vih80m5wf23kjplm4cqn5h84-numix-gtk-theme-2.6.7-unstable-2021-06-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- numix-gtk-theme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- numix-gtk-theme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- numix-gtk-theme
