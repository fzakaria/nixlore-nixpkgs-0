From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diofant: 0.15.0 -> 0.16.0a2
Date: Sat, 31 Oct 2026 03:19:42 +0000
Message-ID: <522922.c6538326818@nixpkgs.nixlore.dev>
In-Reply-To: <522922@nixpkgs.nixlore.dev>
References: <522922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522922#issuecomment-6538326818
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522922 --eval local`
Commit: [`6c0b65a6367a4f0cab9de9213e7ac6a2c601769d`](https://github.com/NixOS/nixpkgs/commit/6c0b65a6367a4f0cab9de9213e7ac6a2c601769d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c0b65a6367a4f0cab9de9213e7ac6a2c601769d..pull/522922/head))
Merge: [`a4b316a1c8d6c0cea68a830e724a2e4d47ad806a`](https://github.com/NixOS/nixpkgs/commit/a4b316a1c8d6c0cea68a830e724a2e4d47ad806a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41161166677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6if7kshafdqh0wi63441v93p0zvm16z3-python3.13-diofant-0.16.0a2-dist \
  /nix/store/id6bjv9lb5x736zv7y9fmavsagq1b6z5-python3.13-diofant-0.16.0a2 \
  /nix/store/dlbp36yzmxq6zgm17wy8672ya577r51c-python3.14-diofant-0.16.0a2 \
  /nix/store/y8ji4qwwmr1ha038bqy2xlacx4vq8xdg-python3.14-diofant-0.16.0a2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4wm234wfmi67jyv6mp3rca83iix7bpc-python3.14-diofant-0.16.0a2-dist \
  /nix/store/8ykln3hxq25iwampj8min2pxcdywqcl7-python3.14-diofant-0.16.0a2 \
  /nix/store/8g6ssnwg80w1yv49sddd5rdjjzg9a78r-python3.13-diofant-0.16.0a2 \
  /nix/store/nrgjc9iibvj2cxygykcd2wb51f7qpwy4-python3.13-diofant-0.16.0a2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0qaiprr1rz706mp0wcqwh7x24vk1vhp-python3.14-diofant-0.16.0a2-dist \
  /nix/store/i5k7is9g590zfizisaily1v7wwvd8xvw-python3.13-diofant-0.16.0a2-dist \
  /nix/store/g06qsj5y7lz01h61vhysf665kspxdwgw-python3.14-diofant-0.16.0a2 \
  /nix/store/m52wa40m384zb868xz0wspibv8zhii3d-python3.13-diofant-0.16.0a2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.diofant
- python313Packages.diofant

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.diofant
- python313Packages.diofant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.diofant
- python314Packages.diofant
