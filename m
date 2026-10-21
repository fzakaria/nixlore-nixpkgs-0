From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libvirt-python: 12.7.0 -> 12.8.0
Date: Wed, 21 Oct 2026 01:40:38 +0000
Message-ID: <571587.c6305895063@nixpkgs.nixlore.dev>
In-Reply-To: <571587@nixpkgs.nixlore.dev>
References: <571587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571587#issuecomment-6305895063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571587`
Commit: [`79e4539bd4400be3ec4d6de346a742d0954bfcfb`](https://github.com/NixOS/nixpkgs/commit/79e4539bd4400be3ec4d6de346a742d0954bfcfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79e4539bd4400be3ec4d6de346a742d0954bfcfb..pull/571587/head))
Merge: [`00ab5487334bdfd8c3ccb682b56a0715bd82c050`](https://github.com/NixOS/nixpkgs/commit/00ab5487334bdfd8c3ccb682b56a0715bd82c050)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39527593068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x84pm3g501wayw14z4h7s31n2g9kzcqb-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/bnx52iv3hrwyxcj7aj1n2vysglqgfbrm-virtnbdbackup-2.53-dist \
  /nix/store/h2y6bmr4575xkcwpwhx2cml28qwx3nmb-python3.13-libvirt-python-12.8.0 \
  /nix/store/kqhvnka1firdf97ysvi3nysgs780v7vp-python3.14-libvirt-python-12.8.0 \
  /nix/store/75rzi9fhp9cv5fk9y2kddz3ncq7k6z0w-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/ilm33qgq3sazyn8d6pky1gkggi43sk1f-virtnbdbackup-2.53 \
  /nix/store/1nhn5mh8fizmcxfr6qiyhmiih3vphpzl-virt-manager-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b7nksyq5zxlj2i699hg7miwvlh461nmi-virtnbdbackup-2.53-dist \
  /nix/store/vylvaw4q14mvb3mxrjfkfy8ggqhs3pp2-python3.13-libvirt-python-12.8.0 \
  /nix/store/qsn65r50y7mb6lgwpiz62dg96jjj0cys-virtnbdbackup-2.53 \
  /nix/store/j72li8n61mav1zbk0hn5n0fxvri33j5n-virt-manager-5.1.0 \
  /nix/store/52pmns8s43izi20bby018hgx3w4lm5if-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/sm9sywa3p4mm9npc4jsjfm9zz5h64pdq-python3.14-libvirt-python-12.8.0 \
  /nix/store/gbmlrb23sg99qbjk2bv4wxg00cvrc41i-python3.14-libvirt-python-12.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.libvirt-python
- python313Packages.libvirt-python
- virtnbdbackup
- virt-manager

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.libvirt-python
- python313Packages.libvirt-python
- virt-manager
- virtnbdbackup

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.libvirt-python
- python314Packages.libvirt-python
- virt-manager
