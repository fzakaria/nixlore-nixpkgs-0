From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stackit-resourcemanager: 0.12.0 -> 0.13.0
Date: Sat, 14 Nov 2026 07:27:55 +0000
Message-ID: <587984.c6873816966@nixpkgs.nixlore.dev>
In-Reply-To: <587984@nixpkgs.nixlore.dev>
References: <587984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587984#issuecomment-6873816966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587984`
Commit: [`33dee81d9bb7e915b520d692dd5fb5d15171a7ea`](https://github.com/NixOS/nixpkgs/commit/33dee81d9bb7e915b520d692dd5fb5d15171a7ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33dee81d9bb7e915b520d692dd5fb5d15171a7ea..pull/587984/head))
Merge: [`8d0166851009c86a3d06ba70283f1d495a0c2ba2`](https://github.com/NixOS/nixpkgs/commit/8d0166851009c86a3d06ba70283f1d495a0c2ba2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43570578299/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3v9y32j0ykb1zwrsvc592xj0wqai2sy-python3.14-stackit-resourcemanager-0.13.0 \
  /nix/store/sxqc5347nj36ail0aw6ymp8pl7qw9mk8-python3.13-stackit-resourcemanager-0.13.0 \
  /nix/store/0lpachwnp8f4lydsaik9srmydvdkiwm7-prowler-5.49.0 \
  /nix/store/50fwhi0ka4x3fci9hyfy410c6wbci6ik-prowler-5.49.0-dist \
  /nix/store/06l8dfgn648vxjsn4197ag60ifqa354y-python3.14-stackit-resourcemanager-0.13.0-dist \
  /nix/store/589pbmild90ghn1bg3r0dfaap48vsrdb-python3.13-stackit-resourcemanager-0.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9nfh8r0k0i6qm075p2vvzx66rfhzc88-python3.13-stackit-resourcemanager-0.13.0-dist \
  /nix/store/v21z0747i4r4ida4zg97pxbavdvp3zi4-python3.13-stackit-resourcemanager-0.13.0 \
  /nix/store/cgpwl1al4q6b4ffpd8c17nm4rq5wbikc-prowler-5.49.0-dist \
  /nix/store/62jybsnh8hs5qvg1m2s9qlzhx7bghv7g-python3.14-stackit-resourcemanager-0.13.0 \
  /nix/store/2ajjcbx3kvjqx5i9kswwgv1b2pyzm844-prowler-5.49.0 \
  /nix/store/3pin93d6cy1fp500y1a3m0qmr775hicc-python3.14-stackit-resourcemanager-0.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dlv82sbwlidi1qdm6h22pi91phvdmw3-prowler-5.49.0-dist \
  /nix/store/nwh54nxg05jwhckpa2yyfq1lnsa6zc71-prowler-5.49.0 \
  /nix/store/6b68j4jpzq28rsbazzfaq6lp07amxmr7-python3.13-stackit-resourcemanager-0.13.0-dist \
  /nix/store/xy7dk86sk4abqyg7adg9cam9s39vxwyr-python3.14-stackit-resourcemanager-0.13.0-dist \
  /nix/store/3831h4flmrmc1xchn4by6c4izf3mww8h-python3.14-stackit-resourcemanager-0.13.0 \
  /nix/store/spyv2kkpr26npfl7vx83ljc42hmrdh26-python3.13-stackit-resourcemanager-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stackit-resourcemanager
- python313Packages.stackit-resourcemanager
- prowler

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stackit-resourcemanager
- python313Packages.stackit-resourcemanager
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.stackit-resourcemanager
- python314Packages.stackit-resourcemanager
