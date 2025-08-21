From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: 0-unstable-2025-05-31 -> 0-unstable-2025-08-20
Date: Thu, 21 Aug 2025 15:13:26 +0000
Message-ID: <435561.c3211053719@nixpkgs.nixlore.dev>
In-Reply-To: <435561@nixpkgs.nixlore.dev>
References: <435561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435561#issuecomment-3211053719
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435561`
Commit: [`6fa9fc1e47de0f7f69198060dbcfbaf6affde118`](https://github.com/NixOS/nixpkgs/commit/6fa9fc1e47de0f7f69198060dbcfbaf6affde118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fa9fc1e47de0f7f69198060dbcfbaf6affde118..pull/435561/head))
Merge: [`6771e93338694840ce7452d7874b0ccf9c9631c2`](https://github.com/NixOS/nixpkgs/commit/6771e93338694840ce7452d7874b0ccf9c9631c2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17127075110

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z9jyhjcqbg1wvpwk0105w9c4l40aabmi-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/9rdlnwawpddsfs3rby7za0qwkzljgpsf-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/c7xmwl8ng3ggl59yvyy5i0kxksy7cyck-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/v8q7p3ikd51pplj9d0r9svyh26av4r11-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/w7cm9gl4xgw2zdnz6wd81jb54hsvkgsh-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/5m7z75043gnns8b5bf51c0l1mcsi3q53-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/9m9942bhg71blx7zmv8a4c11iap6pmb8-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/h56yp381d4kvvklkcsz7785i7l4pqa6n-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/jdc1z60inj2xhmk1khg2zz54wajxqwc3-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/3hczrpnx780z5jnk28d4pjw36zvsvlad-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/3r1n738jgkbk0648va5f9nvz8bc1afc1-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/8a835j7nl2280i7x8ynz8c5mfjwjkyay-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/hf5861l4w26v85ds1wc2gfz83qfra4kj-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/8ra8n2xb55g8a8xawsqrqk3mhky2583r-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/xzipfrv11yr69pzfjwxbr7z790lw6q87-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/p6wli4ff3a7wamxfbvnaf4gv231rnq9b-rtl8821ce-0-unstable-2025-08-20 \
  /nix/store/dxyzby66xs29m5l227ywajnnd9s4cd3y-rtl8821ce-0-unstable-2025-08-20
```
---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxPackages_5_15_hardened.rtl8821ce (linuxKernel.packages.linux_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_12.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_6_12_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_15.rtl8821ce
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_16.rtl8821ce)
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
