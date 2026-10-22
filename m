From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.petsctools: 2026.0 -> 2026.1
Date: Thu, 22 Oct 2026 06:33:18 +0000
Message-ID: <569256.c6334395867@nixpkgs.nixlore.dev>
In-Reply-To: <569256@nixpkgs.nixlore.dev>
References: <569256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569256#issuecomment-6334395867
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569256`
Commit: [`429f3d2b8a8a53c8accb14119d913e5aad3ab51b`](https://github.com/NixOS/nixpkgs/commit/429f3d2b8a8a53c8accb14119d913e5aad3ab51b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/429f3d2b8a8a53c8accb14119d913e5aad3ab51b..pull/569256/head))
Merge: [`c9ba08a0ec0ffb8705e1197de43f90d5794b33ca`](https://github.com/NixOS/nixpkgs/commit/c9ba08a0ec0ffb8705e1197de43f90d5794b33ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39612066896/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn5v4mibg6p2wn15p65zqfywxdj81m01-python3.14-petsctools-2026.1 \
  /nix/store/il3h5hhzlaj0l50n2qrfjkgd4hqff93w-python3.13-petsctools-2026.1-dist \
  /nix/store/jpd36xz599dgw0hn7bj4kjws0y4nzz98-python3.13-petsctools-2026.1 \
  /nix/store/34zqaizxjfj1di104w3wvli2sr42s20i-python3.14-petsctools-2026.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qwrh08w34dp239j3ch89vsb6js1rlxc0-python3.14-petsctools-2026.1 \
  /nix/store/38jrlbal5wclw19kay363fqbhb234iyl-python3.13-petsctools-2026.1-dist \
  /nix/store/l155zjd5ijxrj4wxlmpwp6ca66w8a0sv-python3.13-petsctools-2026.1 \
  /nix/store/0h5ggl8bv2y2mijgm4c1w6m876h9hqmr-python3.14-petsctools-2026.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14msxxaa9kxv5s5ii40ia5jf86yfk1lw-python3.13-petsctools-2026.1-dist \
  /nix/store/hvy6g7yngc3wvzqvw6c5zdswx9y0mfhr-python3.13-petsctools-2026.1 \
  /nix/store/m7gw5y06bfbbsbd0ar6r7784h7jjyww3-python3.13-firedrake-2026.4.1-dist \
  /nix/store/c8psncm7jrm1m5hxvf3v5cxq5rqh2r02-python3.14-firedrake-2026.4.1-dist \
  /nix/store/8ligf9dz8q0ljfcjgw9a655am98iaf9c-python3.14-firedrake-2026.4.1 \
  /nix/store/3l5wk39nq8w26lx0i7q9kpsic6kbpvj7-python3.13-firedrake-2026.4.1 \
  /nix/store/4dvh0j45wg6krd4s9c7q0j3i7sm4sg4p-python3.14-petsctools-2026.1-dist \
  /nix/store/685dxwlqb6gba6r9jam6968d5pcm4ldj-python3.14-petsctools-2026.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.firedrake
- python314Packages.firedrake

  :white_check_mark: 2 packages built:

- python313Packages.petsctools
- python314Packages.petsctools

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  :white_check_mark: 2 packages built:

- python313Packages.petsctools
- python314Packages.petsctools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.firedrake
- python313Packages.petsctools
- python314Packages.firedrake
- python314Packages.petsctools
