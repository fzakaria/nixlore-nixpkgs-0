From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spsdk-pyocd: fix runtime dependency check
Date: Mon, 30 Nov 2026 10:49:43 +0000
Message-ID: <592738.c7276133092@nixpkgs.nixlore.dev>
In-Reply-To: <592738@nixpkgs.nixlore.dev>
References: <592738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592738#issuecomment-7276133092
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#592738](https://github.com/NixOS/nixpkgs/pull/592738)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592738`
Commit: [`db9f80846fc1b66f2834f1a73f1a01f41b8fa84e`](https://github.com/NixOS/nixpkgs/commit/db9f80846fc1b66f2834f1a73f1a01f41b8fa84e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db9f80846fc1b66f2834f1a73f1a01f41b8fa84e..pull/592738/head))
Merge: [`0425e51a30ed5849abd0301e7a4311549e70b011`](https://github.com/NixOS/nixpkgs/commit/0425e51a30ed5849abd0301e7a4311549e70b011)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/46401073910/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/9lfpfsdgq92y7zbcab7hda1zwphrk24y-python3.14-spsdk-3.11.0 \
  /nix/store/zwhwj2vnmmwc6mmqk6mqnvkbnysy75hr-python3.13-spsdk-3.11.0-dist \
  /nix/store/y1p8qjxcrsqdvgalybry984vafn2xc4x-python3.14-spsdk-3.11.0-dist \
  /nix/store/warya91i9x3dxsagibn13q4b3fvj63f4-python3.13-spsdk-3.11.0 \
  /nix/store/wm69bnhnnindpyzbprbycli822xll6qs-python3.13-spsdk-pyocd-0.3.10-dist \
  /nix/store/2vkgs6w6pvvb6vyq371f5gij0i0nrk8x-python3.14-spsdk-pyocd-0.3.10-dist \
  /nix/store/cmsij2fh1hk24bgjmdw5rwmhh873nj90-python3.14-spsdk-pyocd-0.3.10 \
  /nix/store/q5p4blvsfpr0jmx20lzya1nm113hpsv7-python3.13-spsdk-pyocd-0.3.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/8npmkqz4rkr8bl4g1gbi4cb0s1jxs27y-python3.13-spsdk-pyocd-0.3.10-dist \
  /nix/store/dnl7vmxac3kz5hqwyw6py1gwd8pmb0i4-python3.14-spsdk-3.11.0 \
  /nix/store/rdyrkd7whin8p3xkli09mm8dhddnwyrq-python3.14-spsdk-3.11.0-dist \
  /nix/store/qgplx1rz6b6bi6flhmyi3lmf60njhl41-python3.13-spsdk-pyocd-0.3.10 \
  /nix/store/gr7wjkb35vq7g930r5wjadz30gvswzy3-python3.14-spsdk-pyocd-0.3.10 \
  /nix/store/8rfiq0imzsmgr8v3n2w83fxbfqka17r2-python3.14-spsdk-pyocd-0.3.10-dist \
  /nix/store/c36f97b4m3nklnpw5mp4ybafaqpw7nv4-python3.13-spsdk-3.11.0 \
  /nix/store/qs0q8v2dlwgk66rgsz8bj6khlnssidch-python3.13-spsdk-3.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/p1g5qciidbka14rfm1077503qlcw9xpa-python3.14-spsdk-pyocd-0.3.10-dist \
  /nix/store/kpp1417ffw7gcvs1qj9lbdhkhp9cbr78-python3.13-spsdk-pyocd-0.3.10 \
  /nix/store/as205h5syijvykbcwc5iilqif98qk4i3-python3.14-spsdk-pyocd-0.3.10 \
  /nix/store/vhxk7491xbh5ps2j2i00w72kg9zqra75-python3.13-spsdk-pyocd-0.3.10-dist \
  /nix/store/67bpfmzshyzjfdi8k7ap521mdyp8xmgp-python3.14-spsdk-3.11.0 \
  /nix/store/mx4h499i2jrd2ding4lyj310zsrpvxap-python3.13-spsdk-3.11.0-dist \
  /nix/store/an5qlv3lp4ywsbby9hc47j8dynk9iaw4-python3.14-spsdk-3.11.0-dist \
  /nix/store/394mk987k84qfmzimzzyw70ycsczy9qj-python3.13-spsdk-3.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.spsdk-pyocd
- python314Packages.spsdk-pyocd
- python313Packages.spsdk
- python314Packages.spsdk

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.spsdk-pyocd
- python314Packages.spsdk-pyocd
- python313Packages.spsdk
- python314Packages.spsdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python314Packages.spsdk
- python314Packages.spsdk-pyocd
