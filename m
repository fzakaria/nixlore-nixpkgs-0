From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nengo-gui: 0.4.9 -> 0.6.0
Date: Wed, 02 Dec 2026 10:51:03 +0000
Message-ID: <596543.c7343070380@nixpkgs.nixlore.dev>
In-Reply-To: <596543@nixpkgs.nixlore.dev>
References: <596543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596543#issuecomment-7343070380
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#596543](https://github.com/NixOS/nixpkgs/pull/596543)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596543`
Commit: [`ff5ff705b765db0e8735e6eeec4998316e50311b`](https://github.com/NixOS/nixpkgs/commit/ff5ff705b765db0e8735e6eeec4998316e50311b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff5ff705b765db0e8735e6eeec4998316e50311b..pull/596543/head))
Merge: [`f093570f7339efab3285388df2ff384b482dce9d`](https://github.com/NixOS/nixpkgs/commit/f093570f7339efab3285388df2ff384b482dce9d)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/46860343263/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/5lxhm11xq42n2v7pbgmcq1v4rvlfk25d-python3.14-nengo-gui-0.6.0 \
  /nix/store/9dn64dw34z85f2jdr8r9sdl9fgl1cmv3-python3.14-nengo-gui-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/8m1yh24hfs7l0mpzjjsih5d0fp2glbk0-python3.14-nengo-gui-0.6.0-dist \
  /nix/store/8xhrnvih07iwhhj62casz9l8rkha4qrb-python3.14-nengo-gui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/andxsdwa16zr5pr097w0hj3iqy16j46k-python3.14-nengo-gui-0.6.0 \
  /nix/store/ssr36df1w24hcd3l524nck3m0r2798qs-python3.14-nengo-gui-0.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nengo-gui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nengo-gui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nengo-gui
