From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Thu, 03 Sep 2026 00:17:17 +0000
Message-ID: <557828.c5518352673@nixpkgs.nixlore.dev>
In-Reply-To: <557828@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#issuecomment-5518352673
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557828`
Commit: [`5414d6db35419b88a383bb852a8b7c993e27a216`](https://github.com/NixOS/nixpkgs/commit/5414d6db35419b88a383bb852a8b7c993e27a216) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5414d6db35419b88a383bb852a8b7c993e27a216..pull/557828/head))
Merge: [`32ec55b50947c61843efe84b874cf4bf0c84b4f1`](https://github.com/NixOS/nixpkgs/commit/32ec55b50947c61843efe84b874cf4bf0c84b4f1)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33687290902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/jnjxqsrs2bkimpbwz15x2n930zgwnvgm-python3.14-cynthion-0.2.5 \
  /nix/store/rfir6v1d3gc615c66fnn9cxsyslc74av-python3.13-cynthion-0.2.5 \
  /nix/store/wi8rnq2zjjs7qwl3c6wb8dgfi9m7fwci-python3.14-cynthion-0.2.5 \
  /nix/store/0znary0rqz39nl9nwnz3qzrcajc916mx-prjpeppercorn-1.13 \
  /nix/store/nih2xf4lcrg9kpxc0ibk4qc20hkfym9i-python3.13-cynthion-0.2.5-dist \
  /nix/store/j7n60r9gv57hmg7k0jvbmyssaa5b3j7c-nixpkgs-manual-26.11 \
  /nix/store/8bshszp3aqlfclydal4gxkcx5n63hjbh-glasgow-0-unstable-2025-07-25 \
  /nix/store/s5di4qs79awglqhdjd8h4wbk4bgn19qr-python3.14-cynthion-0.2.5-dist \
  /nix/store/srh50zsbs5ii9dw6acvfva62v2pzaffs-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/zhq1h4dygy4kjqm07ip7zdimcqil4fl0-nextpnr-0.11.1 \
  /nix/store/wjbav346pn15nyalzna4psjf13zvr42y-nextpnr-0.11.1 \
  /nix/store/69vn6jjk2yzrzgws4z4affs0hx86qj40-python3.14-cynthion-0.2.5-dist \
  /nix/store/7c55xgf3rbf8kc5139wfv1nmw6ph3ba9-prjoxide-0.1-unstable-2026-07-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/vf0q54i2w0iin5sixqqbvc29xf5b0l9g-python3.13-cynthion-0.2.5 \
  /nix/store/a52ffjv9vp952nvd226wv672hzizyqnf-nextpnr-0.11.1 \
  /nix/store/3vkvlbjs430jazr2xrfhn54v45p6vv8v-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/ja4qsjmfglfx4v6sv5jbmszi49lz925w-python3.14-cynthion-0.2.5 \
  /nix/store/y1h04i08vp2lpdb9809s1s66bnxgba6g-python3.14-cynthion-0.2.5-dist \
  /nix/store/50k67dpb04s25b3lk10yvbmq5k6f0igq-glasgow-0-unstable-2025-07-25 \
  /nix/store/jq64f6miws4xh0z8ay5jb68kx95w6sqr-nixpkgs-manual-26.11 \
  /nix/store/7kjjz2zqkb7sgzrhhkv16wcvqcxc6cwf-nextpnr-0.11.1 \
  /nix/store/mxkhkg9y9wxmjx9yh23fv687z982nhqy-prjpeppercorn-1.13 \
  /nix/store/cjdg97rkdi071dnnw03gxn9di81rsbf1-python3.14-cynthion-0.2.5-dist \
  /nix/store/zf7d3kgcmdb7iz1p9x12f3cd34mixn2x-prjoxide-0.1-unstable-2026-07-19 \
  /nix/store/27rw36xjd72ma2nmfy8j5zlk7risdvgc-python3.14-cynthion-0.2.5 \
  /nix/store/hzddrd6a71cc7vdph7nsmfix1c3ha3b8-python3.13-cynthion-0.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ar02fsvv84qq0f3jc73fgayvqgv8mmc7-python3.14-cynthion-0.2.5 \
  /nix/store/acmyy2zj8dw9fwdij2gijrrhgl9qw9iv-python3.14-cynthion-0.2.5-dist \
  /nix/store/cmgfz0w6znpyy2mk0bnq3mjxbgq30b8h-python3.13-cynthion-0.2.5-dist \
  /nix/store/k9b4dw9v18gwy3h1dkssan0y2fmigpkn-python3.14-cynthion-0.2.5-dist \
  /nix/store/jrgcnr64nqmfxgj1404kar9jb51plm0r-prjpeppercorn-1.13 \
  /nix/store/kcx084qzsqam48gdxhnh8q8sq9m9mhpn-nixpkgs-manual-26.11 \
  /nix/store/rz2idvyfxpqy9fmzz8rx6x03mgs6a3zi-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/wfvknw6sy31yn44zndqf5nmhn9s6y02p-prjoxide-0.1-unstable-2026-07-19 \
  /nix/store/iaash7kj84yxh92ir88ll6i6d4x84w8z-glasgow-0-unstable-2025-07-25 \
  /nix/store/0crdi5gm5zfjz83lfa1b4xhp9dspb8nj-nextpnr-0.11.1 \
  /nix/store/xqs7kafjr5cvz6andl0dcj59bb8pghdd-python3.14-cynthion-0.2.5 \
  /nix/store/v2mlpy7ghkiv9v9sc56a5h0py6nc96b2-python3.13-cynthion-0.2.5
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- cynthion
- glasgow
- nextpnr
- nextpnrWithGui
- nixpkgs-manual
- prjoxide
- prjpeppercorn
- python313Packages.cynthion
- python314Packages.cynthion

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- cynthion
- glasgow
- nextpnr
- nextpnrWithGui
- nixpkgs-manual
- prjoxide
- prjpeppercorn
- python313Packages.cynthion
- python314Packages.cynthion

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- cynthion
- glasgow
- nextpnr
- nixpkgs-manual
- prjoxide
- prjpeppercorn
- python313Packages.cynthion
- python314Packages.cynthion
