From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchprofile: 0.0.4 -> 0.1.0
Date: Sat, 31 Oct 2026 09:52:17 +0000
Message-ID: <503422.c6541907737@nixpkgs.nixlore.dev>
In-Reply-To: <503422@nixpkgs.nixlore.dev>
References: <503422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503422#issuecomment-6541907737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 503422 --eval local`
Commit: [`f2b817bd31790fd31efd43e7bcd650f100807cb4`](https://github.com/NixOS/nixpkgs/commit/f2b817bd31790fd31efd43e7bcd650f100807cb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2b817bd31790fd31efd43e7bcd650f100807cb4..pull/503422/head))
Merge: [`3ad2c74e1f24b4fcd6b13eea4cb4accc0c29819b`](https://github.com/NixOS/nixpkgs/commit/3ad2c74e1f24b4fcd6b13eea4cb4accc0c29819b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41184996191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dbfb0jkcd6jv6awn40cmdi0jai3plxv-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/95agncf75h58rr7461y06kfrnx1zm0jc-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/57w84w8800qp5c8pislr8iag1yr319b2-python3.13-torchprofile-0.1.0 \
  /nix/store/70zi22whawi6fsdv3khb7rs0445aissk-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/40vnf3c81yc8yxn9gh2if894l9hs7bhz-python3.13-torchprofile-0.1.0-dist \
  /nix/store/7lxh6g7lgfa33fgzqbfs2wxjsb645css-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/bp1awwcgk67lr9swv73a20k6hnfmrhi8-python3.14-torchprofile-0.1.0 \
  /nix/store/3p1krqh0hvxr8b4j44i1r7ksp7vqh8mp-python3.14-torchprofile-0.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkizllms8qcfjv00wib37qc8qdy0akja-python3.13-torchprofile-0.1.0-dist \
  /nix/store/asmz1ga1lk8b27x5clgwsciy5pd5a17i-python3.13-torchprofile-0.1.0 \
  /nix/store/96b23y27jwbf5xj84w3vz7i6zj35chv7-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/gmskdfr80b3ngiak3nmh20r0k772gk27-python3.14-torchprofile-0.1.0-dist \
  /nix/store/vs7fxavf5ggsbplvxl3b912fxqyk5qbn-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/4p8w7x95rh0mb5khdd7dkcb82k4mv3g7-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/919s85csgqw3mn52qd9j6wcinv8m3gdv-python3.14-torchprofile-0.1.0 \
  /nix/store/8s1l4gm791rrrwh46mqpivhwn56zb26c-python3.14-pytorch-bench-0-unstable-2025-05-05-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72371hvz8b3qn8dvbfipp0y5jzppp0zj-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/n06izjmir0632s1wpy9h5g2vq7pf3i88-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/sm508h1js4c940vd2minkg6djjbicb6y-python3.13-torchprofile-0.1.0-dist \
  /nix/store/f8n20sd9zd2048whgnhab8wxdk2xpwm1-python3.14-torchprofile-0.1.0-dist \
  /nix/store/nracl3ibmh70nxj1zmi59fp0b97s1vqm-python3.14-torchprofile-0.1.0 \
  /nix/store/vgf3n6z4ap9w5vak43qgha5c4bzqx2n1-python3.13-torchprofile-0.1.0 \
  /nix/store/ypvqf1bc8gxmaalkmqpi99fzdqrrgb28-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/ngiafppc063a5avfh4bh6a23p9zhzxpf-python3.13-pytorch-bench-0-unstable-2025-05-05-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.torchprofile
- python314Packages.torchprofile
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.torchprofile
- python314Packages.torchprofile
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pytorch-bench
- python313Packages.torchprofile
- python314Packages.pytorch-bench
- python314Packages.torchprofile
