From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frida-python: 17.19.0 -> 17.26.2
Date: Wed, 21 Oct 2026 03:07:11 +0000
Message-ID: <571436.c6307024053@nixpkgs.nixlore.dev>
In-Reply-To: <571436@nixpkgs.nixlore.dev>
References: <571436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571436#issuecomment-6307024053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571436`
Commit: [`6a5d627f36e26554c38fdd3b4a6a3ab25a0dca92`](https://github.com/NixOS/nixpkgs/commit/6a5d627f36e26554c38fdd3b4a6a3ab25a0dca92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a5d627f36e26554c38fdd3b4a6a3ab25a0dca92..pull/571436/head))
Merge: [`464d755687bce09c52a9d0a27b8d36a49d0f57f2`](https://github.com/NixOS/nixpkgs/commit/464d755687bce09c52a9d0a27b8d36a49d0f57f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39529830829/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxrx09x1p0wp3c6vd8k97alkqn0xkvxz-jnitrace-3.3.1-dist \
  /nix/store/7p75f372jhy1xl07l1p39jrwf61zcj28-frida-tools-14.11.0 \
  /nix/store/hbvjs3fan9nhjz6frhaqb0c7912ch3hk-frida-tools-14.11.0-dist \
  /nix/store/r8fh7syhvbfkx9nxqdf7zldfkwxk3zks-jnitrace-3.3.1 \
  /nix/store/c285nrzmgwf9ys4mxlf1cmr7c1qsirjn-python3.14-frida-python-17.24.2 \
  /nix/store/zmbkhr7682m1233g69jg4sd8a2xvbqz5-python3.13-frida-python-17.24.2-dist \
  /nix/store/iq93cyw2x0m7x0ryp8dm2jc6mr4anspm-python3.13-frida-python-17.24.2 \
  /nix/store/4gr4s3ikghsn7p0igqyc4nbn2bd3wsy7-python3.14-frida-python-17.24.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8aala40l2246x8kw16gjb012380dcmp1-python3.14-frida-python-17.24.2-dist \
  /nix/store/12f17wfm613h7f6m7w8gbfw7q1i4xj3b-python3.13-frida-python-17.24.2 \
  /nix/store/fs7sagh8n2lib5jl1zigcpx3kgn9srxd-python3.13-frida-python-17.24.2-dist \
  /nix/store/j445l6zbrz649gvnnn6gwa19msgfpvi7-python3.14-frida-python-17.24.2 \
  /nix/store/sxqcnankfkv6ap2sxfr8ydvqrjhar7aj-jnitrace-3.3.1 \
  /nix/store/ryh1xk7byinrk2q4lb8g6h33111qpabw-frida-tools-14.11.0 \
  /nix/store/37fin7xvgvmrsn9k4y2rsbmnnk23hn6b-frida-tools-14.11.0-dist \
  /nix/store/znxk70naj62d3bl6bh8q22k5kxzzkls6-jnitrace-3.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sb4n6hznnmxc24dgnjn0vygvgcszb38p-python3.13-frida-python-17.24.2 \
  /nix/store/fywy2l2k1z6pwbgn8m4ji7is78lckrpj-frida-tools-14.11.0-dist \
  /nix/store/ypn1775lvwcnssdck1w7xyh3llqyg5di-python3.13-frida-python-17.24.2-dist \
  /nix/store/nggm90qwlgra3g55wk5qjgz2ga90cb98-jnitrace-3.3.1-dist \
  /nix/store/1s5arvk1z9bzgyivz82q42xg9lb2y9rl-frida-tools-14.11.0 \
  /nix/store/6m4dzcblzw00yqa9pjflswqffhc328lb-jnitrace-3.3.1 \
  /nix/store/9j5ci1labd5k4xsk5mg68099kdgjzgvg-python3.14-frida-python-17.24.2-dist \
  /nix/store/hi506nkfcrd4qmlbc9273jidl96gkg5a-python3.14-frida-python-17.24.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 4 packages built:

- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
- frida-tools

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 4 packages built:

- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
- frida-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- frida-tools
- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
