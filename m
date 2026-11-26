From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 8.3.3 -> 8.3.4
Date: Thu, 26 Nov 2026 01:25:54 +0000
Message-ID: <593336.c7179765742@nixpkgs.nixlore.dev>
In-Reply-To: <593336@nixpkgs.nixlore.dev>
References: <593336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593336#issuecomment-7179765742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593336`
Commit: [`b92c745bbe10c6ac7ec51a5adce347deb00bca60`](https://github.com/NixOS/nixpkgs/commit/b92c745bbe10c6ac7ec51a5adce347deb00bca60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b92c745bbe10c6ac7ec51a5adce347deb00bca60..pull/593336/head))
Merge: [`868ea2ed444d27f15ac901bac473c8b1b759416d`](https://github.com/NixOS/nixpkgs/commit/868ea2ed444d27f15ac901bac473c8b1b759416d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734615055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swp6hqabwk63aafprwh3kp355mjc17dm-fly-8.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mna4a2iccx35xp3p9bp4bz51xl3ajifh-fly-8.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1q635d5rlyhs1w1x7zz3l41mknz5jfws-fly-8.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fly

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fly

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fly
