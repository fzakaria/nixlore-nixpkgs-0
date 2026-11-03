From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.heatmiserv3: 2.0.6 -> 3.0.1
Date: Tue, 03 Nov 2026 07:27:27 +0000
Message-ID: <581948.c6597920490@nixpkgs.nixlore.dev>
In-Reply-To: <581948@nixpkgs.nixlore.dev>
References: <581948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581948#issuecomment-6597920490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581948`
Commit: [`38a4184dc90793da315d544fe295e6673a3aeb7a`](https://github.com/NixOS/nixpkgs/commit/38a4184dc90793da315d544fe295e6673a3aeb7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38a4184dc90793da315d544fe295e6673a3aeb7a..pull/581948/head))
Merge: [`1709a7e94cff3b8f4c7c7921e0469b54bcaccbb2`](https://github.com/NixOS/nixpkgs/commit/1709a7e94cff3b8f4c7c7921e0469b54bcaccbb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41594343419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzcj5y8w71dsbshpgdwj26fx86w69azb-python3.14-heatmiserv3-3.0.1 \
  /nix/store/0iawl2z9mxn3ya874drhqd5xa1b3ksaz-python3.13-heatmiserv3-3.0.1 \
  /nix/store/abvd9kblb7y6w7qfqhijyzg0vbfijk1z-python3.14-heatmiserv3-3.0.1-dist \
  /nix/store/mkl5hr80b571l0bag1wjrmqlv3zhi6ac-python3.13-heatmiserv3-3.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a67j08ynd297gymn69bxzc8lzlzd6iyq-python3.13-heatmiserv3-3.0.1-dist \
  /nix/store/picrqf95cryyw50fph7bla4z3za2d5w7-python3.13-heatmiserv3-3.0.1 \
  /nix/store/39mh56yd55dcr076s5c6b7yqn4n0w324-python3.14-heatmiserv3-3.0.1-dist \
  /nix/store/zf78mlvl2fg870a73igdnjbg3bknpb3i-python3.14-heatmiserv3-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi1nqih8sj1zldmczd1d3dzsi2pxgdmg-python3.14-heatmiserv3-3.0.1-dist \
  /nix/store/xnfym4p056zk9mssnns9zb1xcllijalw-python3.13-heatmiserv3-3.0.1-dist \
  /nix/store/ijy6w095qlaznbf0j5ccq1g1z0krmhrx-python3.13-heatmiserv3-3.0.1 \
  /nix/store/4j19hlrzfxcqhq5zik21vk1x32qijvaj-python3.14-heatmiserv3-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.heatmiserv3
- python314Packages.heatmiserv3

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.heatmiserv3
- python313Packages.heatmiserv3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.heatmiserv3
- python314Packages.heatmiserv3
