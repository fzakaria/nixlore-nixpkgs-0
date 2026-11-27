From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru-theme: 26.10.3 -> 27.04.0
Date: Fri, 27 Nov 2026 10:23:03 +0000
Message-ID: <593992.c7215819569@nixpkgs.nixlore.dev>
In-Reply-To: <593992@nixpkgs.nixlore.dev>
References: <593992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593992#issuecomment-7215819569
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593992`
Commit: [`c39807ea1df58a1db7ee5c196b84f90b29d49c3d`](https://github.com/NixOS/nixpkgs/commit/c39807ea1df58a1db7ee5c196b84f90b29d49c3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c39807ea1df58a1db7ee5c196b84f90b29d49c3d..pull/593992/head))
Merge: [`9a865edd4df3a2aa0935622f96f249938ad312a7`](https://github.com/NixOS/nixpkgs/commit/9a865edd4df3a2aa0935622f96f249938ad312a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980854018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlmzp7qzsrfkxb4pjygljaya2smf78d2-yaru-27.04.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iiphfxxlfdyxibx4bm8vn99pg3a7wh0j-yaru-27.04.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaru-theme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaru-theme

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yaru-theme
