From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 7.1.0 -> 7.1.0-unstable-2026-01-25
Date: Wed, 08 Jul 2026 17:34:08 +0000
Message-ID: <538585.c4917503554@nixpkgs.nixlore.dev>
In-Reply-To: <538585@nixpkgs.nixlore.dev>
References: <538585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538585#issuecomment-4917503554
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#538585](https://github.com/NixOS/nixpkgs/pull/538585)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538585`
Commit: [`e1a7e664b5eb07196dc3f363acb6aae9278104da`](https://github.com/NixOS/nixpkgs/commit/e1a7e664b5eb07196dc3f363acb6aae9278104da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1a7e664b5eb07196dc3f363acb6aae9278104da..pull/538585/head))
Merge: [`595c8dba20b43858ab6da6d9bdb939bc7e2b6a82`](https://github.com/NixOS/nixpkgs/commit/595c8dba20b43858ab6da6d9bdb939bc7e2b6a82)

Logs: https://github.com/SamLukeYes/nixpkgs-review-gha/actions/runs/28730766548/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/nkf5dfbh81gi1hlxzz8f96qbsp74vwjm-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/c1bgpc1fxdlhnn7fsdy1lm8wvzflsy4q-yay-12.5.7 \
  /nix/store/z14lasdl5dw6ny47f584px25ibwx7nfv-pacman-7.1.0-unstable-2026-01-25 \
  /nix/store/zq1gm0nc77zr2pww80szz1paphnk07xi-arch-install-scripts-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/nwajlv8h4yxl5kvajh6hx18m5vhhnfd3-pacman-7.1.0-unstable-2026-01-25 \
  /nix/store/h3x8vz4qvvllw2wjkq1gwbpsvq85v5ak-yay-12.5.7 \
  /nix/store/y1812n4h2x718fra6i0pzxsljs0si85p-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/mj355bq4ib0g3bhzd6877nbzklhjkzmi-arch-install-scripts-31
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
