From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubeb: 0-unstable-2026-09-16 -> 0-unstable-2026-10-22
Date: Sun, 25 Oct 2026 01:58:42 +0000
Message-ID: <578010.c6392207040@nixpkgs.nixlore.dev>
In-Reply-To: <578010@nixpkgs.nixlore.dev>
References: <578010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578010#issuecomment-6392207040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578010`
Commit: [`52335c3020de81688c757d983500b64a1123d850`](https://github.com/NixOS/nixpkgs/commit/52335c3020de81688c757d983500b64a1123d850) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52335c3020de81688c757d983500b64a1123d850..pull/578010/head))
Merge: [`add0402051a92c4aa394638acfc138b41b4b99b4`](https://github.com/NixOS/nixpkgs/commit/add0402051a92c4aa394638acfc138b41b4b99b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143430615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlnrzygrmckpkvl6c6kyhyi3lvfvn7dz-cemu-2.6 \
  /nix/store/da9yjxw71qf09qfbndfj30aj8yi7iw2m-rpcs3-0.0.42-unstable-2026-08-15 \
  /nix/store/ahkvahldgx640ib2f66bqxjjwihk7xa9-cubeb-0-unstable-2026-10-22-lib \
  /nix/store/z1a9vcbx23812xkdm9an6j1svdhgzziw-cubeb-0-unstable-2026-10-22-dev \
  /nix/store/gz936yx3fvm5gad9c2439vn795ix0cv7-pcsx2-2.8.2 \
  /nix/store/9m50bfbf0rysjad1dmscp4rjm7n8bqi3-cubeb-0-unstable-2026-10-22 \
  /nix/store/5bza8vr27r4h6k4zw8gy6qrmwmvm2r07-eden-0.2.1 \
  /nix/store/swfsfm2gfi7k13z3lvbmasnjbvwn8wds-dolphin-emu-2609a \
  /nix/store/7rlw5idhjs4dyrlg7dkviw0rgg7il06n-signal-desktop-8.31.0 \
  /nix/store/60rg9nlgjg6awdx1fbx3ax2vgpvkxgjw-azahar-2126.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nym3brab65zg14gjcxy54z1x6zgmmqi7-cemu-2.6 \
  /nix/store/9c872xgw2yharas5mglm5af9vk3hvyxl-rpcs3-0.0.42-unstable-2026-08-15 \
  /nix/store/46slimg5sd3dx1lfhx58kh2wbam210q3-cubeb-0-unstable-2026-10-22-dev \
  /nix/store/lxnn00mwjfz5iwfxz44szcbp96haqpnw-signal-desktop-8.31.0 \
  /nix/store/1p5mabgjhs47q1c0qyxjx79papin1n2g-cubeb-0-unstable-2026-10-22 \
  /nix/store/z13hhx0cl030b6qd537ly8kviss79b32-dolphin-emu-2609a \
  /nix/store/0wbwxaijrcxf7nql6fw3l25wqgnxw1a3-cubeb-0-unstable-2026-10-22-lib \
  /nix/store/4iziy4nz3ybi6ig1npsqrxsv5bxav6qi-eden-0.2.1 \
  /nix/store/qdnr41apgczcrw38gih89jzn4z1yr7h8-azahar-2126.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dc1ks9fmsjpxaawqasjsyhbd15yd4pw0-cubeb-0-unstable-2026-10-22-lib \
  /nix/store/gmb8amwm1ll362baim3xxa3z831ldb62-signal-desktop-8.31.0 \
  /nix/store/qsh6216gm39yv7q888s3a7y0crl04wyk-cubeb-0-unstable-2026-10-22-dev \
  /nix/store/6zvmrri8gzq5bklslmixd18lkpflfgxr-cubeb-0-unstable-2026-10-22 \
  /nix/store/zh0rx986iv96fb7j9jjhnm134clhl2bc-dolphin-emu-2609a
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- qcm

  :white_check_mark: 8 packages built:

- cubeb
- dolphin-emu
- cemu
- azahar
- rpcs3
- eden
- pcsx2
- signal-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- qcm

  :white_check_mark: 7 packages built:

- cubeb
- azahar
- dolphin-emu
- cemu
- rpcs3
- eden
- signal-desktop

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

  :white_check_mark: 3 packages built:

- cubeb
- dolphin-emu
- signal-desktop
