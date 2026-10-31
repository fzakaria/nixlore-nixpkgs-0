From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio: 26.05 -> 26.11
Date: Sat, 31 Oct 2026 02:28:26 +0000
Message-ID: <526758.c6537795128@nixpkgs.nixlore.dev>
In-Reply-To: <526758@nixpkgs.nixlore.dev>
References: <526758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526758#issuecomment-6537795128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 526758 --eval local`
Commit: [`93586770f1b462b98fe22f5a495af4083cdce2e7`](https://github.com/NixOS/nixpkgs/commit/93586770f1b462b98fe22f5a495af4083cdce2e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93586770f1b462b98fe22f5a495af4083cdce2e7..pull/526758/head))
Merge: [`bfcc3d92b3c5eb46d9f9661203850201eabfeef0`](https://github.com/NixOS/nixpkgs/commit/bfcc3d92b3c5eb46d9f9661203850201eabfeef0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41156621292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6d4pdhyr041l0s7bn6iyzzpih7yishn-rpcs3-0.0.43-unstable-2026-10-23 \
  /nix/store/x5x8y3qk39yq95bck61dqwsbiv2i72p7-faudio-26.10 \
  /nix/store/340a16n26r1pa0li7d3kdsi8hpl2mhi3-vvvvvv-2.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhqvdxq5ni62s4i14liiadlqgsha6ykc-rpcs3-0.0.43-unstable-2026-10-23 \
  /nix/store/rjnam4a2h21qbsvs0c1fcakshsxpwxaj-faudio-26.10 \
  /nix/store/3bd2rhqfz8kfjb646pmsi23jrx40j5pb-vvvvvv-2.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x0144223v6pfv7nga75qnagmnh3cc7w-vvvvvv-2.4.3 \
  /nix/store/9agdc9pv72nc36vwsg6p4bx17jn9k3pw-faudio-26.10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- faudio
- vvvvvv
- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rpcs3
- faudio
- vvvvvv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- faudio
- vvvvvv
