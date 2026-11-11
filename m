From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flake8-deprecated: 2.3.0 -> 2.4.0
Date: Wed, 11 Nov 2026 14:22:39 +0000
Message-ID: <584619.c6798364685@nixpkgs.nixlore.dev>
In-Reply-To: <584619@nixpkgs.nixlore.dev>
References: <584619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584619#issuecomment-6798364685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584619`
Commit: [`68b834dae5f79f5bbbc8951bb4aa4bb882c06ba9`](https://github.com/NixOS/nixpkgs/commit/68b834dae5f79f5bbbc8951bb4aa4bb882c06ba9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68b834dae5f79f5bbbc8951bb4aa4bb882c06ba9..pull/584619/head))
Merge: [`6f91a8cda3eae620e33de645c8d9dd555f9ab206`](https://github.com/NixOS/nixpkgs/commit/6f91a8cda3eae620e33de645c8d9dd555f9ab206)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43036477155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75gg38d9l4ljp272j2wyld0db2jx9715-python3.13-flake8-deprecated-2.4.0-dist \
  /nix/store/hlkcc82zy4f9638pwk8jg0r895snnd0a-python3.13-flake8-deprecated-2.4.0 \
  /nix/store/3bc0y8nnfmqvlpl0xm9w3m1f4n7s44jl-python3.14-flake8-deprecated-2.4.0 \
  /nix/store/4fcbj21h3diw1kjvyhv6pqxdplhnl3bd-python3.14-flake8-deprecated-2.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccid2a6yh6ma1l8r1h2a303ipyi0lzz1-python3.14-flake8-deprecated-2.4.0 \
  /nix/store/5dmbwbxpkmr2vxraayzs73h9fxrnll8f-python3.14-flake8-deprecated-2.4.0-dist \
  /nix/store/qzrns1h5fwphczwfysf99kci7mcwi8r7-python3.13-flake8-deprecated-2.4.0-dist \
  /nix/store/6y4f38gvacpaffap8gwi104rgbh7k8nc-python3.13-flake8-deprecated-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7bb99d1c4zs3biry1k264prlzd01bw9-python3.14-flake8-deprecated-2.4.0 \
  /nix/store/wpp0ij7g99c2w528cyw2fx2l3v0zg7fv-python3.13-flake8-deprecated-2.4.0-dist \
  /nix/store/ydmip5wv38afcl7mpsifzv6vaif1h3d3-python3.13-flake8-deprecated-2.4.0 \
  /nix/store/r1kn5bd3n1701mvizqid6jnajxjg2d07-python3.14-flake8-deprecated-2.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.flake8-deprecated
- python313Packages.flake8-deprecated

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.flake8-deprecated
- python314Packages.flake8-deprecated

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flake8-deprecated
- python314Packages.flake8-deprecated
