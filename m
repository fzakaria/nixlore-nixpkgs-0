From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meshcore: 2.3.17 -> 2.3.22
Date: Sat, 21 Nov 2026 23:45:21 +0000
Message-ID: <591088.c7071082670@nixpkgs.nixlore.dev>
In-Reply-To: <591088@nixpkgs.nixlore.dev>
References: <591088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591088#issuecomment-7071082670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591088`
Commit: [`dd2579ad8eff05575a97b162e65c83e579a2c399`](https://github.com/NixOS/nixpkgs/commit/dd2579ad8eff05575a97b162e65c83e579a2c399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd2579ad8eff05575a97b162e65c83e579a2c399..pull/591088/head))
Merge: [`1e774f7ef9c4cf67a837cdd31b6f6687bd782311`](https://github.com/NixOS/nixpkgs/commit/1e774f7ef9c4cf67a837cdd31b6f6687bd782311)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962791150/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azng2zvi3n50c4z2i6zpsc29m45f4lvi-python3.14-meshcore-cli-1.6.9-dist \
  /nix/store/qf302w3b9lq3bp6msh71qa9vh8497zrd-python3.14-meshcore-cli-1.6.9 \
  /nix/store/wl417ad6qsxmhdaa42713rqhxg7xk08p-python3.14-meshcore-2.3.19 \
  /nix/store/a4rsahiykgijyiz53dayc3vlrggi5ic5-python3.13-meshcore-cli-1.6.9 \
  /nix/store/jcw0s6vp7jks1a2whchgjgz564qwzxfp-python3.14-meshcore-cli-1.6.9 \
  /nix/store/nwrrg3mg85kdjz15607ammw70aad13mm-python3.14-meshcore-2.3.19-dist \
  /nix/store/nrslyqmsm40y39ipzdsj2cskh7h7gd8f-python3.14-meshcore-cli-1.6.9-dist \
  /nix/store/ml6sp1cwl02g5iqn53mc926sqdfwh2ps-python3.13-meshcore-2.3.19-dist \
  /nix/store/qz37919sc753mfbdb321pq5fwzwpxzpc-python3.13-meshcore-cli-1.6.9-dist \
  /nix/store/3cvjz0mhxvfh8vws1hn9cr6zk3ac9dvi-python3.14-meshcore-dev-meshcore-3.0.5 \
  /nix/store/2ga8dh70yplcylw4pfzii5z8wq904nc6-python3.13-meshcore-2.3.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fg4fac3d4hqkf19nzpr3sw4lyy0ilhb-python3.14-meshcore-2.3.19-dist \
  /nix/store/2ydz18rphl4smi71havp22dihv9rjfjd-python3.13-meshcore-2.3.19 \
  /nix/store/arcdhyvcipbdxvnzqzkb0rdwzr7i7a3b-python3.13-meshcore-cli-1.6.9-dist \
  /nix/store/sm3si8zmxpissqdp9n1gvp394ki5g53c-python3.13-meshcore-cli-1.6.9 \
  /nix/store/330vab5l34mf8m3w79njwd2nw70alyzj-python3.14-meshcore-cli-1.6.9 \
  /nix/store/6k2pqgb2wdbl8nv3aihz7zj2dh00x6rq-python3.14-meshcore-cli-1.6.9-dist \
  /nix/store/pdb7n3bza0rbfgvsx3085avq7gji1fhb-python3.14-meshcore-cli-1.6.9 \
  /nix/store/cil6fq8k5hfwsn6vb9z0hlivzy7v5zf9-python3.14-meshcore-cli-1.6.9-dist \
  /nix/store/22i5y4xnsx44sn30xwbr3bxs8h5bqk9y-python3.13-meshcore-2.3.19-dist \
  /nix/store/cqg7vb2mzdsx6h2y3wic53wgr2fd3k21-python3.14-meshcore-2.3.19 \
  /nix/store/3n6ih0w0mgw902m1jakmd7habha2mcqs-python3.14-meshcore-dev-meshcore-3.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.meshcore
- python313Packages.meshcore-cli
- meshcore-cli
- python314Packages.meshcore-cli
- home-assistant-custom-components.meshcore
- python314Packages.meshcore

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.meshcore
- python313Packages.meshcore-cli
- meshcore-cli
- python314Packages.meshcore-cli
- home-assistant-custom-components.meshcore
- python314Packages.meshcore

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- meshcore-cli
- python313Packages.meshcore
- python313Packages.meshcore-cli
- python314Packages.meshcore
- python314Packages.meshcore-cli
