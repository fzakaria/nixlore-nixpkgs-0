From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugs: 2.1.27 -> 2.1.30
Date: Sat, 14 Nov 2026 08:54:51 +0000
Message-ID: <587653.c6874835659@nixpkgs.nixlore.dev>
In-Reply-To: <587653@nixpkgs.nixlore.dev>
References: <587653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587653#issuecomment-6874835659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587653`
Commit: [`d75d8771b367056196847bf17c3d028c5dd40da4`](https://github.com/NixOS/nixpkgs/commit/d75d8771b367056196847bf17c3d028c5dd40da4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d75d8771b367056196847bf17c3d028c5dd40da4..pull/587653/head))
Merge: [`ae6c07cb5ef7c0f2816405cbbf1ce7d9e21d8e9b`](https://github.com/NixOS/nixpkgs/commit/ae6c07cb5ef7c0f2816405cbbf1ce7d9e21d8e9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577691364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9qzn5ahmv33zmgh5mn43hvibr7av3rm-ugs-2.1.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xb58kgm22yzgz2arfp77x26jn29jpxww-ugs-2.1.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c6drg7b140gmh62dz6n9pq2b3icjn9p-ugs-2.1.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ugs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ugs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ugs
