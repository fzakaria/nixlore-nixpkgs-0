From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargs: 6.6.0 -> 6.6.1
Date: Sat, 24 Oct 2026 23:59:56 +0000
Message-ID: <578030.c6391155481@nixpkgs.nixlore.dev>
In-Reply-To: <578030@nixpkgs.nixlore.dev>
References: <578030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578030#issuecomment-6391155481
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578030`
Commit: [`bace3788fe43af8488d100c19b8a140b93470d64`](https://github.com/NixOS/nixpkgs/commit/bace3788fe43af8488d100c19b8a140b93470d64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bace3788fe43af8488d100c19b8a140b93470d64..pull/578030/head))
Merge: [`d7a67f3642152045661e9a93cd3fa3d588dba629`](https://github.com/NixOS/nixpkgs/commit/d7a67f3642152045661e9a93cd3fa3d588dba629)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143886913/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xaanmkmnhznhw6ry6v5i4chcx57c9bzz-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/wsf7m7f6ps10k0k1hhgbz7wqyzn4632h-zsync2-2.0.0-alpha-1-20250926 \
  /nix/store/4925q8azjyng0w5xvhjrqlxfnrz3jdl5-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/5y8wav8bnhzfpwqm0m54r10yvfgv91f7-args-6.6.1 \
  /nix/store/h5z8x30ygb7s4ksf64mccjcgb55wi17i-luaformatter-1.3.6 \
  /nix/store/cpy182i0rm9r9zmjdk3zwby52l9kscyl-json-tui-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ladrb5g25na36qcxm2vz53iapk8alhcj-zsync2-2.0.0-alpha-1-20250926 \
  /nix/store/dzhzb7b1gyzc5y8alz9qg0w228rpy5wy-args-6.6.1 \
  /nix/store/ipp0w2nblnyqqsfg1bkvxd5p2h5vr9rw-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/3aczffrbaa5vw6d0s7qa8gd67khziif2-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/274sm3aaw0891v44dfbqs9kd6w208xg3-json-tui-1.4.2 \
  /nix/store/qll85m5m5wyj5zsz2p0y16pwgza449b0-luaformatter-1.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abmlp8ig4bk91av2v9zr2snwgi859fbb-args-6.6.1 \
  /nix/store/x4b6im3r9cc06avd4n8xnfx4v3hhwn66-luaformatter-1.3.6 \
  /nix/store/sz7rjjrihig86ldvf56x2hn0v73az20i-json-tui-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- json-tui
- libargs
- luaformatter
- zsync2
- appimageupdate
- appimageupdate-qt

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- json-tui
- libargs
- luaformatter
- zsync2
- appimageupdate
- appimageupdate-qt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- json-tui
- libargs
- luaformatter
