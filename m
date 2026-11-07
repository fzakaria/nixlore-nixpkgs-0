From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iso4217parse: 0.6.2-unstable-2026-09-08 -> 0.6.2
Date: Sat, 07 Nov 2026 09:58:52 +0000
Message-ID: <584220.c6705340128@nixpkgs.nixlore.dev>
In-Reply-To: <584220@nixpkgs.nixlore.dev>
References: <584220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584220#issuecomment-6705340128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584220`
Commit: [`034f4854993d7df67f9c5d6b605eb75cb6e12d8b`](https://github.com/NixOS/nixpkgs/commit/034f4854993d7df67f9c5d6b605eb75cb6e12d8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/034f4854993d7df67f9c5d6b605eb75cb6e12d8b..pull/584220/head))
Merge: [`a713c2c15b279b8868f6c4b778a2037c625d2feb`](https://github.com/NixOS/nixpkgs/commit/a713c2c15b279b8868f6c4b778a2037c625d2feb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351380154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8x3y8f4ikmwxybmlz2darv04r2m3n3mm-python3.14-iso4217parse-0.6.2-dist \
  /nix/store/hnxfxc9d55x8fpggv5z8p27h8m829l2h-python3.14-iso4217parse-0.6.2 \
  /nix/store/smyz0bdgzgdq90fp2800zj37bgdqd82c-python3.13-iso4217parse-0.6.2 \
  /nix/store/1z7hxljy94rk78l72i0bg7m1ghb3nqqb-cgt-calc-3.0.0-dist \
  /nix/store/km2hxj5238h742qjnnn764cj546dvc4j-python3.13-iso4217parse-0.6.2-dist \
  /nix/store/x8yl7a44dnn6b62dhpxrvy94w06h7bzg-cgt-calc-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjd3z0kc35ki13ikpw78ck01f15i2572-python3.13-iso4217parse-0.6.2 \
  /nix/store/baby2krd1gm7ksmclhcl4i7hzdvfxaxi-cgt-calc-3.0.0-dist \
  /nix/store/bjrx2kb7j6f5k1ivpzjnj0fwfv10ajk9-cgt-calc-3.0.0 \
  /nix/store/2iz4r7v8vaw2113bvcn4yk43q2g8ppzi-python3.14-iso4217parse-0.6.2 \
  /nix/store/24gcigms59w62bxg16kgdk820cwiabgw-python3.13-iso4217parse-0.6.2-dist \
  /nix/store/lczp8j1lfffmmlljjafd2jpg13nn632z-python3.14-iso4217parse-0.6.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16a9k8wm5nkyvycbrv5zrwy75ndy73di-python3.14-iso4217parse-0.6.2-dist \
  /nix/store/wgdmqxlvf4z2a3yw8csqis2f42j3js8d-python3.14-iso4217parse-0.6.2 \
  /nix/store/qgc3vl8qz3zs0cqcdagv8kqqfnp9h81s-python3.13-iso4217parse-0.6.2-dist \
  /nix/store/35gx0jfyccvx2b7rrg30c8b4ns9c6nvd-cgt-calc-3.0.0 \
  /nix/store/j9mvy4qd9mnmybd8d763rm52njif3wim-python3.13-iso4217parse-0.6.2 \
  /nix/store/fkls86i9yzza821sl341k62j86z5xfl0-cgt-calc-3.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.iso4217parse
- python314Packages.iso4217parse
- cgt-calc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.iso4217parse
- python314Packages.iso4217parse
- cgt-calc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cgt-calc
- python313Packages.iso4217parse
- python314Packages.iso4217parse
