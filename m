From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lem: 2025-03-13 -> 2026-05-01
Date: Sat, 31 Oct 2026 06:02:43 +0000
Message-ID: <515711.c6539858989@nixpkgs.nixlore.dev>
In-Reply-To: <515711@nixpkgs.nixlore.dev>
References: <515711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515711#issuecomment-6539858989
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 515711 --eval local`
Commit: [`bf4ce16a634f3f0403b3ca842d9b4a491913ae6f`](https://github.com/NixOS/nixpkgs/commit/bf4ce16a634f3f0403b3ca842d9b4a491913ae6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf4ce16a634f3f0403b3ca842d9b4a491913ae6f..pull/515711/head))
Merge: [`7c689755bdd2b35a23120c54da450760fe6a46f6`](https://github.com/NixOS/nixpkgs/commit/7c689755bdd2b35a23120c54da450760fe6a46f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41171465326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqhq6r7bzl6vzmv9k1mclj57syc73q9m-sail-riscv-0.12 \
  /nix/store/p2gv28f1v58yx2bfi7xq5wdj233xva15-ocaml5.5.1-sail-0.20.1 \
  /nix/store/kn9iw9v17iwvjkbcq3h4msvf4zghv6gr-ocaml5.5.1-lem-2026-05-01 \
  /nix/store/p56bn5ark4hr5ikcqvzbhrg6gmviq2l2-ocaml5.5.1-linksem-0.8 \
  /nix/store/qfn89gz57dl54fby8f3g0vi3di6f2lh5-ocaml5.5.1-cerberus-0-unstable-2025-12-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fzmyr5g8sdfkqjymiqf0gkzlgmxplhz-ocaml5.5.1-linksem-0.8 \
  /nix/store/vqygfafldaq2a43jcw0xqk84hzb12x4z-ocaml5.5.1-lem-2026-05-01 \
  /nix/store/9yszn86lww9p49k1hhsj7rnqlhmpwkxi-sail-riscv-0.12 \
  /nix/store/q1mp2jwwjhlfh8cshh77q3d2anbljd69-ocaml5.5.1-cerberus-0-unstable-2025-12-15 \
  /nix/store/h1mjkfldan6zg13jjh2b3p9v2b1kvq51-ocaml5.5.1-sail-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvawhcn8d6z70xvrb5hby7zwmzfn5vp2-ocaml5.5.1-cerberus-0-unstable-2025-12-15 \
  /nix/store/3wz5chcyakschla93f9wvl9yxghhsw7i-ocaml5.5.1-linksem-0.8 \
  /nix/store/1xvs9czpbxrhyjhs54sdwxclwqhy8nn3-ocaml5.5.1-lem-2026-05-01 \
  /nix/store/qnk1q9jy4zxh4fl3wh9ch0y7ilhf8mm6-ocaml5.5.1-sail-0.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.lem (ocamlPackages_latest.lem)
- cerberus
- ocamlPackages.linksem (ocamlPackages_latest.linksem)
- ocamlPackages.sail (ocamlPackages_latest.sail)
- sail-riscv

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.lem (ocamlPackages_latest.lem)
- ocamlPackages.linksem (ocamlPackages_latest.linksem)
- cerberus
- ocamlPackages.sail (ocamlPackages_latest.sail)
- sail-riscv

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sail-riscv

  :white_check_mark: 4 packages built:

- cerberus
- ocamlPackages.lem (ocamlPackages_latest.lem)
- ocamlPackages.linksem (ocamlPackages_latest.linksem)
- ocamlPackages.sail (ocamlPackages_latest.sail)
