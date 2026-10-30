From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udns: 0.6 -> 0.7
Date: Fri, 30 Oct 2026 11:37:30 +0000
Message-ID: <579044.c6521702128@nixpkgs.nixlore.dev>
In-Reply-To: <579044@nixpkgs.nixlore.dev>
References: <579044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579044#issuecomment-6521702128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579044`
Commit: [`ee8655a258ca0ab4ab0c301453381e62d364e20f`](https://github.com/NixOS/nixpkgs/commit/ee8655a258ca0ab4ab0c301453381e62d364e20f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee8655a258ca0ab4ab0c301453381e62d364e20f..pull/579044/head))
Merge: [`6f952344c11fd84110b5f7b6ca364142928e3dbd`](https://github.com/NixOS/nixpkgs/commit/6f952344c11fd84110b5f7b6ca364142928e3dbd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41047161750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ip3phi5xcx4xv64a9cb1mqx3d18m2a5b-sniproxy-0.7.0 \
  /nix/store/aiza7p14zinz6n70pyy6wbh79ijhyl5c-biboumi-9.0-unstable-2025-10-27 \
  /nix/store/1qq5ra7gf22zzp48ml4dgzd7hyc4sg9a-udns-0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ji1b2pw90wd2qvnvrh7p71ln0jlccbm-biboumi-9.0-unstable-2025-10-27 \
  /nix/store/9gbv1046b364i0y9iy8vw9hyw8x3ry84-sniproxy-0.7.0 \
  /nix/store/11mlm7h09sfz5rr2sn5z4lxc8vsg54dd-udns-0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6dfljgzrf1d34di1bdcisi4kmlcq96j-udns-0.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- udns
- sniproxy
- biboumi

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- udns
- sniproxy
- biboumi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- udns
