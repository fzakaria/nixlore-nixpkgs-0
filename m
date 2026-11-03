From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.home-connect-async: 0.8.6 -> 0.8.8
Date: Tue, 03 Nov 2026 10:14:44 +0000
Message-ID: <581345.c6600907349@nixpkgs.nixlore.dev>
In-Reply-To: <581345@nixpkgs.nixlore.dev>
References: <581345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581345#issuecomment-6600907349
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581345`
Commit: [`6b849bd35c770c9489ebe2b1baa53521e89bc5c6`](https://github.com/NixOS/nixpkgs/commit/6b849bd35c770c9489ebe2b1baa53521e89bc5c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b849bd35c770c9489ebe2b1baa53521e89bc5c6..pull/581345/head))
Merge: [`00a579e6971f55aa458c910e9b3d32ba8070b22b`](https://github.com/NixOS/nixpkgs/commit/00a579e6971f55aa458c910e9b3d32ba8070b22b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41615517050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nr7i96nmn763alchvnbkb0yamj51ch0-python3.14-home-connect-async-0.8.8 \
  /nix/store/scfv9kmdksknxzd8ggdsgai1c0ymwbn7-python3.13-home-connect-async-0.8.8-dist \
  /nix/store/981bfx9h2n53lsz4jfglhwpmskv764z8-python3.13-home-connect-async-0.8.8 \
  /nix/store/8xslnahb1k6qcsnii9m93w957fgzh196-python3.14-home-connect-async-0.8.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfnaimxahfh412h532mbxrp1h0xw64y2-python3.14-home-connect-async-0.8.8-dist \
  /nix/store/afc06784vrladxm9fqxhlavl7m2n2snh-python3.14-home-connect-async-0.8.8 \
  /nix/store/530wp2y329dz461n6hl6lxv23j2s16qx-python3.13-home-connect-async-0.8.8-dist \
  /nix/store/8czc22c9risdphiyha4scqmfcragbi9x-python3.13-home-connect-async-0.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0m8lzrs7lk2kk439j6yk1fmwmgfjswm-python3.14-home-connect-async-0.8.8-dist \
  /nix/store/smdw9dcrdxkrkrrlbnjj36phpghdfz74-python3.13-home-connect-async-0.8.8-dist \
  /nix/store/8cl0hj7gcbazjb5199rmziqgqigdyg9r-python3.14-home-connect-async-0.8.8 \
  /nix/store/xadlp8cz4di7anzsfvlv801jq9wqz47z-python3.13-home-connect-async-0.8.8
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.home_connect_alt

  :white_check_mark: 2 packages built:

- python313Packages.home-connect-async
- python314Packages.home-connect-async

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.home_connect_alt

  :white_check_mark: 2 packages built:

- python314Packages.home-connect-async
- python313Packages.home-connect-async

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.home-connect-async
- python314Packages.home-connect-async
