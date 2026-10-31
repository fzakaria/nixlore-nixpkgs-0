From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libctl: 4.5.1 -> 4.7.1
Date: Sat, 31 Oct 2026 07:21:30 +0000
Message-ID: <510761.c6540556081@nixpkgs.nixlore.dev>
In-Reply-To: <510761@nixpkgs.nixlore.dev>
References: <510761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510761#issuecomment-6540556081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510761 --eval local`
Commit: [`2e3bc6c1c08fb7b7bb1ac6cd3cdba85b5899607b`](https://github.com/NixOS/nixpkgs/commit/2e3bc6c1c08fb7b7bb1ac6cd3cdba85b5899607b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e3bc6c1c08fb7b7bb1ac6cd3cdba85b5899607b..pull/510761/head))
Merge: [`e56df81c589b7ebfff659527d53668c00ebc5204`](https://github.com/NixOS/nixpkgs/commit/e56df81c589b7ebfff659527d53668c00ebc5204)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41179077351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgy65n89wfwqzqv30lyb500f2k5y58i7-libctl-4.7.1 \
  /nix/store/k4wxpcbpg0z6dvn7a6jx08yz5qlzsv8k-mpb-1.12.0 \
  /nix/store/kdrn0aal5dnvp3mzm1slb4zf57c17rwz-python3.13-meep-1.35.0 \
  /nix/store/86c0ixswwp4pxk1kvsjlbajw16g38qxh-python3.14-meep-1.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhvnxcgqylcradz6n907w5nq95i5fh86-python3.14-meep-1.35.0 \
  /nix/store/zgnivxwb12bzq0s2igv0s4fv5d9pxlsm-python3.13-meep-1.35.0 \
  /nix/store/bb23fl7rjmnj50wprr9hj66fy0ldrpfa-libctl-4.7.1 \
  /nix/store/dhh3v01lin7g4rli2w2hq4sk5wwcwp1z-mpb-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/276cn9f5q4h7y5khhansvdd0fqr1bz26-libctl-4.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libctl
- mpb
- python313Packages.meep
- python314Packages.meep

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libctl
- mpb
- python314Packages.meep
- python313Packages.meep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libctl
