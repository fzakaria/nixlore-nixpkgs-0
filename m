From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libvirt-python: 12.8.0 -> 12.10.0
Date: Thu, 12 Nov 2026 17:31:08 +0000
Message-ID: <587007.c6831012317@nixpkgs.nixlore.dev>
In-Reply-To: <587007@nixpkgs.nixlore.dev>
References: <587007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587007#issuecomment-6831012317
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587007`
Commit: [`19181ab929607e00511be97dfc3219663ab5364b`](https://github.com/NixOS/nixpkgs/commit/19181ab929607e00511be97dfc3219663ab5364b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19181ab929607e00511be97dfc3219663ab5364b..pull/587007/head))
Merge: [`9bda98e5aceeb91383d864dbfb3f45b17b210d10`](https://github.com/NixOS/nixpkgs/commit/9bda98e5aceeb91383d864dbfb3f45b17b210d10)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43257777205/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxgvijqhp935ydxcgb9vqcbkikwiydkq-virtnbdbackup-2.53 \
  /nix/store/22869jg1g210lj7qmnmdiiqy9bvwbgb2-python3.14-libvirt-python-12.9.0-dist \
  /nix/store/5mqa8bisc03495vf1ly0xg67xw5fv4z4-python3.14-libvirt-python-12.9.0 \
  /nix/store/2a9fxzfyx45vk9zvvqcs482sc712a1bj-python3.13-libvirt-python-12.9.0-dist \
  /nix/store/irq7rzhsfgc1cy14zc0fvj13s1y080pg-virtnbdbackup-2.53-dist \
  /nix/store/r6d7ly364inrfyj548fk524yl4w52367-python3.13-libvirt-python-12.9.0 \
  /nix/store/29vm86idkxcvhk44lc0ad9nd8vrnfdi1-virt-manager-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8s8y6lgsgin5cs2l1hai30d0iaf4yhny-python3.13-libvirt-python-12.9.0 \
  /nix/store/6ncd949g9149ml86i60l0klm5z10w1ai-virt-manager-5.1.0 \
  /nix/store/3pn276xgv5dkafyvlqkidwpndhb8fqzc-python3.14-libvirt-python-12.9.0 \
  /nix/store/3w353vwg7h57nbwg00z98b9y0lsb5wfc-python3.13-libvirt-python-12.9.0-dist \
  /nix/store/afiyqnmsjxiw28z36c3kjpjgkv9bddwp-virtnbdbackup-2.53-dist \
  /nix/store/m56ydqfysb8aka5k4ybm806wfzym69vf-python3.14-libvirt-python-12.9.0-dist \
  /nix/store/cf8k5a2mfnlfl1mad3rav1jd66wpivwn-virtnbdbackup-2.53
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
- virtnbdbackup
- virt-manager

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.libvirt-python
- python314Packages.libvirt-python
- virt-manager
- virtnbdbackup
