From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topydo: 0.14 -> 0.16
Date: Sat, 02 May 2026 04:49:55 +0000
Message-ID: <515739.c4362983596@nixpkgs.nixlore.dev>
In-Reply-To: <515739@nixpkgs.nixlore.dev>
References: <515739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515739#issuecomment-4362983596
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515739`
Commit: [`6c17f3c302b477bfcdc39f890e206b71651b86bf`](https://github.com/NixOS/nixpkgs/commit/6c17f3c302b477bfcdc39f890e206b71651b86bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c17f3c302b477bfcdc39f890e206b71651b86bf..pull/515739/head))
Merge: [`eb19a886e08bd7717fcfbd8681de23598d4f7144`](https://github.com/NixOS/nixpkgs/commit/eb19a886e08bd7717fcfbd8681de23598d4f7144)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25244026317

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515739-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4zr018ampcskrbh8vgsivf5szwmz4cvq-topydo-0.16 \
  /nix/store/568cpb1kf2qdgyj6ds3n8bwd1nd6dmkv-topydo-0.16-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515739-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ml8f5gdirrkq50qch5ql4ivdzxx2836g-topydo-0.16 \
  /nix/store/49d27sdxhxjf9y0vbm7k52l2j3vvrwfz-topydo-0.16-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515739-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lapj4p09z0lwm4mlshhy5a9k0rird6i3-topydo-0.16 \
  /nix/store/1mc7qjrfrjxnvx3i7mfvli3sykj8w9sj-topydo-0.16-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515739-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ryxhnhr7mldryfrz1bi6b0qnvb625x5j-topydo-0.16 \
  /nix/store/3iqchiiy0dddgjws23lfcypb9cqsl711-topydo-0.16-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- topydo
- topydo.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- topydo
- topydo.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- topydo
- topydo.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- topydo
- topydo.dist
