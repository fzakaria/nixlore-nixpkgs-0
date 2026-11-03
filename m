From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mlx: 0.11 -> 0.12
Date: Tue, 03 Nov 2026 06:01:05 +0000
Message-ID: <582281.c6596649646@nixpkgs.nixlore.dev>
In-Reply-To: <582281@nixpkgs.nixlore.dev>
References: <582281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582281#issuecomment-6596649646
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582281`
Commit: [`0ff0b2d7a65bd6009846de30561c101c640ab3b2`](https://github.com/NixOS/nixpkgs/commit/0ff0b2d7a65bd6009846de30561c101c640ab3b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ff0b2d7a65bd6009846de30561c101c640ab3b2..pull/582281/head))
Merge: [`9922dd5c65340e10b6318b53b71de5d9047ec9a6`](https://github.com/NixOS/nixpkgs/commit/9922dd5c65340e10b6318b53b71de5d9047ec9a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585966541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0cgymh4czbwy64nflv8052ii5hqncwwi-ocaml5.5.1-mlx-0.12 \
  /nix/store/ki2602xs0l30sbcmyms2xl6gsyi5f605-ocaml5.5.1-ocamlmerlin-mlx-0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5ms52gry8kpccg7krhznv4ji4agkgl7-ocaml5.5.1-ocamlmerlin-mlx-0.12 \
  /nix/store/3cr49m5mj5j9sbadrsyrwvps80mjb8gz-ocaml5.5.1-mlx-0.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfq24sigkpijnmlpg2bbdsri4i7c8jnq-ocaml5.5.1-mlx-0.12 \
  /nix/store/b530ixwq581ijjcpyq34q7ffx3insl59-ocaml5.5.1-ocamlmerlin-mlx-0.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.mlx (ocamlPackages_latest.mlx)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.mlx (ocamlPackages_latest.mlx)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.mlx (ocamlPackages_latest.mlx)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)
