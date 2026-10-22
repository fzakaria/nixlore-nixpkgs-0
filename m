From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon-metadata: 0.2.5 -> 0.3.1
Date: Thu, 22 Oct 2026 11:10:29 +0000
Message-ID: <565599.c6339300408@nixpkgs.nixlore.dev>
In-Reply-To: <565599@nixpkgs.nixlore.dev>
References: <565599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565599#issuecomment-6339300408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565599`
Commit: [`97ebcb3285e81a2e0b34a6ff586c23e624b8a5a0`](https://github.com/NixOS/nixpkgs/commit/97ebcb3285e81a2e0b34a6ff586c23e624b8a5a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97ebcb3285e81a2e0b34a6ff586c23e624b8a5a0..pull/565599/head))
Merge: [`9c2d7c4be6282e0314da1f57bb57d1071af44475`](https://github.com/NixOS/nixpkgs/commit/9c2d7c4be6282e0314da1f57bb57d1071af44475)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39765777592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfsd0q6abxzl4q7fnva87pfpfl9611cv-python3.13-colcon-metadata-0.3.1-dist \
  /nix/store/25z979z7x6xxrl8wgzza2cjs0cgb3gzd-python3.14-colcon-metadata-0.3.1-dist \
  /nix/store/5ilpbvdlqis39q6qaxnh474sifw8xg5r-python3.14-colcon-metadata-0.3.1 \
  /nix/store/0z2d5sgz7bpjs2ldg8f79q1cm1j68vjj-python3.13-colcon-metadata-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vc461qhfd3ldp2im4in56fi3wqbp14w8-python3.13-colcon-metadata-0.3.1 \
  /nix/store/7dsd9pdni79vdyivncz3dz6aan338ap7-python3.14-colcon-metadata-0.3.1-dist \
  /nix/store/3ahr9bhk0l9md4ilpl9054gkr27nqml2-python3.14-colcon-metadata-0.3.1 \
  /nix/store/aw932bcnnpxri6k424bvnsm557vk7y92-python3.13-colcon-metadata-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdp394yzg0sfjqbg2msigvj68gzxhpi6-python3.14-colcon-metadata-0.3.1-dist \
  /nix/store/440ldfyb2kldlmiz914kw5wv8s53n08k-python3.13-colcon-metadata-0.3.1 \
  /nix/store/i5yfldidwv1afqird019qqnmw212h0yw-python3.14-colcon-metadata-0.3.1 \
  /nix/store/j8lqs4pimwqdjx11bn8p5x4d0nlzbcvz-python3.13-colcon-metadata-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.colcon-metadata
- python314Packages.colcon-metadata

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.colcon-metadata
- python314Packages.colcon-metadata

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.colcon-metadata
- python314Packages.colcon-metadata
