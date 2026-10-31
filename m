From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glymur: 0.14.7 -> 0.14.8
Date: Sat, 31 Oct 2026 03:46:10 +0000
Message-ID: <522748.c6538589210@nixpkgs.nixlore.dev>
In-Reply-To: <522748@nixpkgs.nixlore.dev>
References: <522748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522748#issuecomment-6538589210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522748 --eval local`
Commit: [`053b805ff1cb6c43e65461ee50db196ad27dfe1b`](https://github.com/NixOS/nixpkgs/commit/053b805ff1cb6c43e65461ee50db196ad27dfe1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/053b805ff1cb6c43e65461ee50db196ad27dfe1b..pull/522748/head))
Merge: [`7e6b0df4b405bc016f220407a30d668322f28082`](https://github.com/NixOS/nixpkgs/commit/7e6b0df4b405bc016f220407a30d668322f28082)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41161364279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apbmdx9lc2nhi1f7a2bwm4md7iqn1c9v-python3.14-glymur-0.14.8-dist \
  /nix/store/jagsdmc2myg1b746vgsc676hsnglm8n0-python3.13-glymur-0.14.8 \
  /nix/store/qpl8sy6rrpz7z7xj4ynpmgcdq068vkd0-python3.14-glymur-0.14.8 \
  /nix/store/zx277yin0pgm7a0ghhypnx97pg23gdqi-python3.13-glymur-0.14.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hz15rgk1mcw12wssl97m2fwb7mp3yygj-python3.14-glymur-0.14.8 \
  /nix/store/vi2564xcsppjf9znhm35rjszkz73dziw-python3.13-glymur-0.14.8-dist \
  /nix/store/f934bsxrsr2mkamf2qyi01yb95svbqjw-python3.14-glymur-0.14.8-dist \
  /nix/store/5jkziqfl5d1fwzmn2mlfp375lcb8kz9k-python3.13-glymur-0.14.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xx9ya7xq7sdvpx4j0iivnhl7db57wn6-python3.14-glymur-0.14.8 \
  /nix/store/g14g5cb4mrvpn479yrlmqncc1ndjhpjd-python3.13-glymur-0.14.8 \
  /nix/store/kv196sm5914ny5jjflvjjdmx6hjf9cgm-python3.14-glymur-0.14.8-dist \
  /nix/store/nlglvnw9df4m9251nfinvp4jf9s0xg3v-python3.13-glymur-0.14.8-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 2 packages built:

- python313Packages.glymur
- python314Packages.glymur

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.sunpy
- python313Packages.sunpy

  :white_check_mark: 2 packages built:

- python313Packages.glymur
- python314Packages.glymur

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 2 packages built:

- python313Packages.glymur
- python314Packages.glymur
