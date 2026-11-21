From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.enamlx: 0.6.4 -> 0.6.6
Date: Sat, 21 Nov 2026 23:56:02 +0000
Message-ID: <591042.c7071199549@nixpkgs.nixlore.dev>
In-Reply-To: <591042@nixpkgs.nixlore.dev>
References: <591042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591042#issuecomment-7071199549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591042`
Commit: [`1e664e0782759240affed970127703f068016f37`](https://github.com/NixOS/nixpkgs/commit/1e664e0782759240affed970127703f068016f37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e664e0782759240affed970127703f068016f37..pull/591042/head))
Merge: [`85bec15a20e946fbdd24768a443e6a53dd85e883`](https://github.com/NixOS/nixpkgs/commit/85bec15a20e946fbdd24768a443e6a53dd85e883)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963344874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvk4kbk6j31hm0y2gbg1f3c04rfhax4g-inkcut-inkscape-plugin \
  /nix/store/jznc701ivdjkii703mvw03nx9akzcyhj-python3.13-enamlx-0.6.6-dist \
  /nix/store/nnm01fmxps86k68h2rs84m8400rsn2vz-python3.14-enamlx-0.6.6 \
  /nix/store/5jiydin6z2fzan336qrqyx0zaryi15b4-python3.13-enamlx-0.6.6 \
  /nix/store/k61yhi1i71rmvfpwlcj9j077prl4dyqd-python3.14-enamlx-0.6.6-dist \
  /nix/store/wwkgsgsi05fb2m5hz0wn32m3spaagskd-inkcut-2.1.8 \
  /nix/store/52z9qdvxkmf2i47hxd95ai7sp3ggp16i-inkcut-2.1.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33z9fix18kwji57pq57ksqb13i6jzl5d-inkcut-2.1.8 \
  /nix/store/5pbc34j0g4ajjq3rds65xlfnj5wd6121-python3.13-enamlx-0.6.6 \
  /nix/store/mqxim1z4gdq4pilmcnqinx47simn0zxs-python3.14-enamlx-0.6.6-dist \
  /nix/store/lxf6w67an3rh7l9fhlcgwa5rvrp7xzzz-python3.13-enamlx-0.6.6-dist \
  /nix/store/gh97a5ccp4yy4ipx56l28jav08jmdp16-inkcut-inkscape-plugin \
  /nix/store/g06c823v9gvr9r46yhjiyxcjxjbhc2zd-inkcut-2.1.8-dist \
  /nix/store/givg1k2ywqcgz4albyhy9v1qbzighx17-python3.14-enamlx-0.6.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0f4h0gcmfr46c4g7z1nz27jlm0l6y8f-python3.13-enamlx-0.6.6 \
  /nix/store/gwb89r9a3xvkv18f3cfhfxqk5zyiyjqd-inkcut-2.1.8 \
  /nix/store/ilcjv6b9dv3m6dfmwn98djsdxm67gc87-inkcut-2.1.8-dist \
  /nix/store/0f5s29924a5rlzdqbl51055698rn1d20-python3.14-enamlx-0.6.6 \
  /nix/store/fmq3f8hks5llj5zsbzf8251f6jsxxs4q-python3.14-enamlx-0.6.6-dist \
  /nix/store/9q7wh3ln4n0wswrdlwskd50cj1682apx-inkcut-inkscape-plugin \
  /nix/store/d8fmcvwx4pizb3csvc0w8g2zpfg1ym46-python3.13-enamlx-0.6.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.enamlx
- python314Packages.enamlx
- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.enamlx
- python314Packages.enamlx
- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- inkcut
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python314Packages.enamlx
