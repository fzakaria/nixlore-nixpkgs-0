From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 7.1.0 -> 7.1.0-unstable-2026-01-25
Date: Sun, 05 Jul 2026 12:06:50 +0000
Message-ID: <538585.c4885974928@nixpkgs.nixlore.dev>
In-Reply-To: <538585@nixpkgs.nixlore.dev>
References: <538585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538585#issuecomment-4885974928
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#538585](https://github.com/NixOS/nixpkgs/pull/538585)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538585`
Commit: [`47d76dfbc8a07b932d501112daa5613090bdbb55`](https://github.com/NixOS/nixpkgs/commit/47d76dfbc8a07b932d501112daa5613090bdbb55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47d76dfbc8a07b932d501112daa5613090bdbb55..pull/538585/head))
Merge: [`2813ee6356c23580a22839ed9d8deae6e0fe8d9f`](https://github.com/NixOS/nixpkgs/commit/2813ee6356c23580a22839ed9d8deae6e0fe8d9f)

Logs: https://github.com/SamLukeYes/nixpkgs-review-gha/actions/runs/28730766548/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/zhs4a0iznxm50glw6vxj3l4mdq6fm82h-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/1rfzqyh75qp74h7q4wzym0qyy039v59k-yay-12.5.7 \
  /nix/store/7370cxlxgxplaqm9qlas76m5p6m65dx1-pacman-7.1.0+10 \
  /nix/store/kvf7753dv84220di1kmczg76y9d8s3m1-arch-install-scripts-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/qh9x2vbizwvjvqblfs7wabvdxfr9d5ci-pacman-7.1.0+10 \
  /nix/store/zr8ka8glpfi8m86ys2gw5k0b4br53arg-yay-12.5.7 \
  /nix/store/yagisqac3ijnaxfbfy009lbnin3prmvh-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/k3qll9ggbnm6wb67ld83j22fgyx19s9d-arch-install-scripts-31
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- arch-install-scripts
- pacman
- paru
- yay

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- arch-install-scripts
- pacman
- paru
- yay
