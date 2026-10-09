From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-matlab: 1.3.0-unstable-2026-03-04 -> 1.3.1-unstable-2026-08-26
Date: Fri, 09 Oct 2026 11:16:20 +0000
Message-ID: <519245.c6079782382@nixpkgs.nixlore.dev>
In-Reply-To: <519245@nixpkgs.nixlore.dev>
References: <519245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519245#issuecomment-6079782382
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 519245`
Commit: [`126573584664205eaeb8a545c29c6ed4df32056e`](https://github.com/NixOS/nixpkgs/commit/126573584664205eaeb8a545c29c6ed4df32056e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/126573584664205eaeb8a545c29c6ed4df32056e..pull/519245/head))
Merge: [`aaeb51723c4b8884a9cd444cc4ae209c8eb0ac4c`](https://github.com/NixOS/nixpkgs/commit/aaeb51723c4b8884a9cd444cc4ae209c8eb0ac4c)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37921379855/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/a9j19bx6cy58af1a62jmlmpzx7zh8fv1-evil-helix-20250915 \
  /nix/store/w4x7clcmbj3nm2ycqxb7rlk8vi3kx033-python3.14-tree-sitter-matlab-1.3.1+unstable20260826-dist \
  /nix/store/9naxbl9842i5vmrayg4jgmb20si7ahp7-helix-25.07.1 \
  /nix/store/3pq26km2rsw3dsm6qhnc5crdp8nwrb2a-python3.13-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/dpy50bkxhqrxb1dgaka9pffsj34h4vaw-python3.14-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/jccm3dbwjcswraw5sfrgsxjrhk7p6ggl-steelix-0-unstable-2026-09-26 \
  /nix/store/2hsg8addz7ybsyz7nknr017yajhaq1c0-tree-sitter-matlab-1.3.1-unstable-2026-08-26 \
  /nix/store/wk0d040nn3vjjszrh9kk6ixkc00w9mrk-diffsitter-0.8.4 \
  /nix/store/3yrh6hllxdsrwizsisdb56npd77pq04j-python3.13-tree-sitter-matlab-1.3.1+unstable20260826-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ga829sxa3kd82c3xigl8w2pxg5gyw26x-tree-sitter-matlab-1.3.1-unstable-2026-08-26 \
  /nix/store/ivl96k5f6h6898f5cy4kkhl9kri12jw3-python3.14-tree-sitter-matlab-1.3.1+unstable20260826-dist \
  /nix/store/51x9fpcl7qa5f6bcp7sibrj5h7sgnhcr-python3.14-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/z5whqklv93siz4j74ab7cxzql20hm0qw-steelix-0-unstable-2026-09-26 \
  /nix/store/0f96f2f6mvjdxw42bykp25psibvhysx7-diffsitter-0.8.4 \
  /nix/store/c06sji7hicx5vlg2aawq660iyw8n4bfd-evil-helix-20250915 \
  /nix/store/hq3p865j1lxw9kx2y4l8dw56n2b62k8m-helix-25.07.1 \
  /nix/store/y7kcnrg3x1laqgas2f3x56wsdgqd35vb-python3.13-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/z8fxr2xicsb6k54da6hnrvh5wi7b9zlr-python3.13-tree-sitter-matlab-1.3.1+unstable20260826-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/3ajl1ax1j1s2likpawwd41yinpx08h3g-helix-25.07.1 \
  /nix/store/3cdpk2mz9q4bbc8mlzww8c6x3g22pbkd-steelix-0-unstable-2026-09-26 \
  /nix/store/gq0vpg1wjcbb2ri4dwfv91m54gwir0h9-evil-helix-20250915 \
  /nix/store/mw2fycq4j5kycxw82vab7fz4cnci208a-python3.13-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/zfyvcahpzn8m9yaj678lz04fvjh263s5-diffsitter-0.8.4 \
  /nix/store/9jpljadngg3wflkwd0amx0k5xk320h07-python3.14-tree-sitter-matlab-1.3.1+unstable20260826 \
  /nix/store/8j4jk3aw7ks0mgg54h4d6l448jf35w8d-tree-sitter-matlab-1.3.1-unstable-2026-08-26 \
  /nix/store/w77a34dgrdavqcq15yif09rwls8py8z3-python3.14-tree-sitter-matlab-1.3.1+unstable20260826-dist \
  /nix/store/1czc6044syw7ndwmsalzgqsd2vn9gziy-python3.13-tree-sitter-matlab-1.3.1+unstable20260826-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- diffsitter
- evil-helix
- steelix
- tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab
- python313Packages.tree-sitter-grammars.tree-sitter-matlab

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-matlab
- python313Packages.tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab
- steelix
- tree-sitter-grammars.tree-sitter-matlab
