From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos-mpi: 16.1.0 -> 17.2.0
Date: Fri, 23 Oct 2026 05:49:18 +0000
Message-ID: <557387.c6358390375@nixpkgs.nixlore.dev>
In-Reply-To: <557387@nixpkgs.nixlore.dev>
References: <557387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557387#issuecomment-6358390375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557387`
Commit: [`2385a1707a182c691669703d010d1a52bbfafcc0`](https://github.com/NixOS/nixpkgs/commit/2385a1707a182c691669703d010d1a52bbfafcc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2385a1707a182c691669703d010d1a52bbfafcc0..pull/557387/head))
Merge: [`37cf3ecf7f7c977d6803270abd02e263b6002ad8`](https://github.com/NixOS/nixpkgs/commit/37cf3ecf7f7c977d6803270abd02e263b6002ad8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39903287368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfgp2w9lj033avpgvn5qnzfkd5a9hdy3-trilinos-17.2.0 \
  /nix/store/y7gbcsx4z8rzw6f9x3pzqi31fhadcwvj-trilinos-17.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m26p4q80mi95157ml8436qmx58mh5v8a-trilinos-17.2.0 \
  /nix/store/27r75vhsa62apk82x9pabsighpkrcrq0-trilinos-17.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0534c1v0gvv4fg0vk2yr8vxggri5dcl3-trilinos-17.2.0 \
  /nix/store/vir88spwjp39ijynw8mdnw1drwbds23g-trilinos-17.2.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xyce
- xyce-parallel

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi
