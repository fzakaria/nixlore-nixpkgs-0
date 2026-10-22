From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seekpath: 2.2.1 -> 2.2.2
Date: Thu, 22 Oct 2026 10:21:34 +0000
Message-ID: <568207.c6338422981@nixpkgs.nixlore.dev>
In-Reply-To: <568207@nixpkgs.nixlore.dev>
References: <568207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568207#issuecomment-6338422981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568207`
Commit: [`67f4ff732f3bc1258319edc9d2c26de0954e5b02`](https://github.com/NixOS/nixpkgs/commit/67f4ff732f3bc1258319edc9d2c26de0954e5b02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67f4ff732f3bc1258319edc9d2c26de0954e5b02..pull/568207/head))
Merge: [`68cc68d9c12f349e11116e2bf3cef33750996c6d`](https://github.com/NixOS/nixpkgs/commit/68cc68d9c12f349e11116e2bf3cef33750996c6d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39672643295/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3k8zhzvg7x1yp8yv4na190y6vjq28q2-python3.14-seekpath-2.2.2-dist \
  /nix/store/aa1yras7mncmi2shi5vxvbsjz2cpq5ms-python3.14-seekpath-2.2.2 \
  /nix/store/b5p8wlh5w1551fspjcrp4izcdqqsicsi-python3.13-seekpath-2.2.2-dist \
  /nix/store/lk1109ilyj0chpjjx8xlfg0kcpa6z1kz-python3.13-seekpath-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kr5khx7wk2grjwcv08adg5arhhqs86gr-python3.13-seekpath-2.2.2 \
  /nix/store/p95rngib4a80bv639njmq9ija2araqpv-python3.14-seekpath-2.2.2 \
  /nix/store/2anzac2ggyx6anai8ll2jgi6k4a2zq8a-python3.13-seekpath-2.2.2-dist \
  /nix/store/19c3hyi3ygdlsyj22cig2ja4hj2nsv0q-python3.14-seekpath-2.2.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n0q46v793bq7q0ah6v27bwj1p6j8afpg-python3.13-seekpath-2.2.2 \
  /nix/store/lplikzgm6npc3mhjph7xlz2w2w0xifww-python3.13-seekpath-2.2.2-dist \
  /nix/store/n6nk455ggpnhv7wdia87vkxfrgwbkra7-python3.14-seekpath-2.2.2-dist \
  /nix/store/y5anbz7y3k6cr3kvqxlj5apa9d1qf9lv-python3.14-seekpath-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.seekpath
- python313Packages.seekpath

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.seekpath
- python313Packages.seekpath

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.seekpath
- python314Packages.seekpath
