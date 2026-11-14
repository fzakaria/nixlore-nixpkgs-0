From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: 4.12.2 -> 4.12.6
Date: Sat, 14 Nov 2026 08:30:19 +0000
Message-ID: <587839.c6874560448@nixpkgs.nixlore.dev>
In-Reply-To: <587839@nixpkgs.nixlore.dev>
References: <587839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587839#issuecomment-6874560448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587839`
Commit: [`4b29984345b2de3fe22b543832b60985950ffb0d`](https://github.com/NixOS/nixpkgs/commit/4b29984345b2de3fe22b543832b60985950ffb0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b29984345b2de3fe22b543832b60985950ffb0d..pull/587839/head))
Merge: [`1e544d284a593c072a96f86bded43b7399afc9df`](https://github.com/NixOS/nixpkgs/commit/1e544d284a593c072a96f86bded43b7399afc9df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43575735476/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95b7xwpz0z3w8gmdpm4ly2w557hrgig2-gcfflasher-4.12.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mb130shbm2rl17f36zfn85h7hhm082z9-gcfflasher-4.12.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wmdxk8w64ccrvsp4nv1fhn2083sy6p6-gcfflasher-4.12.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcfflasher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcfflasher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gcfflasher
