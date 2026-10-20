From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lark-oapi: 1.7.3 -> 1.7.4
Date: Tue, 20 Oct 2026 13:50:26 +0000
Message-ID: <573617.c6292434399@nixpkgs.nixlore.dev>
In-Reply-To: <573617@nixpkgs.nixlore.dev>
References: <573617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573617#issuecomment-6292434399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573617`
Commit: [`c11dd8a6f9a1bc77382d784e751305e54e2a0c9f`](https://github.com/NixOS/nixpkgs/commit/c11dd8a6f9a1bc77382d784e751305e54e2a0c9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c11dd8a6f9a1bc77382d784e751305e54e2a0c9f..pull/573617/head))
Merge: [`63d4425bd2b10ad78f7cf052fbd2ab944e0a6120`](https://github.com/NixOS/nixpkgs/commit/63d4425bd2b10ad78f7cf052fbd2ab944e0a6120)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39429922547/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mcfijvdw2ysrfmxrkm57dgw780i6i6b-python3.13-lark-oapi-1.7.4 \
  /nix/store/blgnkyb4mbfifqws49pw0g22rqibxa5k-python3.13-lark-oapi-1.7.4-dist \
  /nix/store/xdjhh30vqq442a3nl927iahmwyg8sc5w-python3.14-lark-oapi-1.7.4-dist \
  /nix/store/8c6hj7pf5g1zv7x58ak3czpk3kcp8260-python3.14-lark-oapi-1.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhjrh8pm2xgn4q8l386nlbwvrdn0bgnq-python3.13-lark-oapi-1.7.4-dist \
  /nix/store/dy0n6lmgiz5vr035dqc6z6rr3j3cvy92-python3.14-lark-oapi-1.7.4-dist \
  /nix/store/55rd9jk4l5l0whc083xwnd7faxfaqrjv-python3.14-lark-oapi-1.7.4 \
  /nix/store/brbdqryyvq9lvsycqdgzna7464m5z36v-python3.13-lark-oapi-1.7.4
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.lark-oapi
- python313Packages.lark-oapi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.lark-oapi
- python313Packages.lark-oapi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.lark-oapi
- python314Packages.lark-oapi
