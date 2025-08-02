From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.otr: init at 2.1.0
Date: Sat, 02 Aug 2025 14:09:10 +0000
Message-ID: <428899.c3146524535@nixpkgs.nixlore.dev>
In-Reply-To: <428899@nixpkgs.nixlore.dev>
References: <428899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428899#issuecomment-3146524535
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428899`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16694386218

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l36x2br87p9bqhp44ydzc8jz0r4ml5cn-python3.12-otr-2.1.0 \
  /nix/store/0xa5q6kslkjv4y7k21cb7973lgxmxfr0-python3.12-otr-2.1.0-dist \
  /nix/store/lqmbq2vszl3qhzylvx537h2l2alm25rk-python3.13-otr-2.1.0 \
  /nix/store/a6h5cdzcn9cvqvqig6avn392x3z4xs0z-python3.13-otr-2.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s1k729cnfyg367g9saikk12yvxk1h7a5-python3.12-otr-2.1.0 \
  /nix/store/wjj2x5qjjqx7cvrdbwwbz11p3s9523k4-python3.12-otr-2.1.0-dist \
  /nix/store/z3kk87s8sds4r9wcd6dycw3vy7b7sg7g-python3.13-otr-2.1.0 \
  /nix/store/qmd2p13x6v9qnyb98l5z665n7lam2yz1-python3.13-otr-2.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428899-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/sjas4qc7n4cwkqna2xkiyx46smk1yvmp-python3.12-otr-2.1.0 \
  /nix/store/f7dyhv5hhanfiw07a8w0x6xz6hlfp4db-python3.12-otr-2.1.0-dist \
  /nix/store/m4f1lc29hqg9xgrzi8nya97ynli3bxp7-python3.13-otr-2.1.0 \
  /nix/store/0wjdm0gk7q2lqnk5kwhak8md4mwy42hi-python3.13-otr-2.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428899-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6lca2pni0b5qhqivyc7zg1mhsdk17nfn-python3.12-otr-2.1.0 \
  /nix/store/aiyn5w2fz15vdsngllgxy0lsprgi8ds4-python3.12-otr-2.1.0-dist \
  /nix/store/705126yykfwj2q6df1gv6yflx1b13bs9-python3.13-otr-2.1.0 \
  /nix/store/f738fkmx4dsd1zbi2j8zq3pl2aszrrx6-python3.13-otr-2.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.otr
- python312Packages.otr.dist
- python313Packages.otr
- python313Packages.otr.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.otr
- python312Packages.otr.dist
- python313Packages.otr
- python313Packages.otr.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.otr
- python312Packages.otr.dist
- python313Packages.otr
- python313Packages.otr.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.otr
- python312Packages.otr.dist
- python313Packages.otr
- python313Packages.otr.dist
