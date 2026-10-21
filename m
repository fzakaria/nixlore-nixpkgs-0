From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvproxy: 0.8.9 -> 0.9.0
Date: Wed, 21 Oct 2026 00:49:03 +0000
Message-ID: <571754.c6305196892@nixpkgs.nixlore.dev>
In-Reply-To: <571754@nixpkgs.nixlore.dev>
References: <571754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571754#issuecomment-6305196892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571754`
Commit: [`f1d50eea1262ddfb8559d161026f0945913c4baf`](https://github.com/NixOS/nixpkgs/commit/f1d50eea1262ddfb8559d161026f0945913c4baf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1d50eea1262ddfb8559d161026f0945913c4baf..pull/571754/head))
Merge: [`04a07e191a746cbe90962495b39b7f5ab866907d`](https://github.com/NixOS/nixpkgs/commit/04a07e191a746cbe90962495b39b7f5ab866907d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39518142942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qj0wcnj9kk404b1hmgwb323s7k7aqlaq-gvproxy-0.9.0 \
  /nix/store/chx6hyr4iq67fbwz4s71lrl4dbdba2vr-wsl-vpnkit-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k65wvjvjwl05vx3qm7li3wxy9gyq9kgl-wsl-vpnkit-0.4.1 \
  /nix/store/305458bm562dv0ppimpjyib781j5hjgv-gvproxy-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0b4hnbmmc1xn4mdyqi1w76ami5hg4549-python3.14-ansible-builder-3.1.1 \
  /nix/store/db8lkzn1zr7n8qrab8fl6zqnz5p9mxyb-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/yip2qj9ka92ia66z0ksh55q1316dssgm-out-of-tree-2.1.1 \
  /nix/store/is4iy3gh3m023basvj8kfqyjw86a7pi0-python3.13-ansible-builder-3.1.1 \
  /nix/store/yngpn7ksjzn7pk672lzc70l0sx95pmly-gvproxy-0.9.0 \
  /nix/store/qficnfs7lr2163i5gh5w12wazs8l2wh9-ansible-navigator-26.9.0 \
  /nix/store/xd2w5kn7lxk2l49p3412q0gd2bb5v73n-python3.14-ansible-builder-3.1.1 \
  /nix/store/q0b0kv84vazdgjv50xgpbfcxylbr51qr-podman-desktop-1.29.3 \
  /nix/store/ivyck22jf22r8ln82zhibpxbczqkbsg5-podman-5.8.9 \
  /nix/store/62as89q8rq1nwys1f597b99j0vg111nb-snouty-0.5.0 \
  /nix/store/k67p26yjlm6abiiir13xnwwr8dsy97aw-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/shjzf5ygff8lp21xjb74xx05yda9l6rl-podman-5.8.9-man \
  /nix/store/ywmv2lk6kx6qmaj7ls9p6r8blgxd18g0-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/3xwy1wfyd5bj7ql73fsq2nnvcmg55f01-ansible-navigator-26.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gvproxy
- wsl-vpnkit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gvproxy
- wsl-vpnkit

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ramalama
- sh4d0wup

  :white_check_mark: 9 packages built:

- ansible-builder
- ansible-navigator
- gvproxy
- out-of-tree
- podman
- podman-desktop
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- snouty
