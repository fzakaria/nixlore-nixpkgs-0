From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubeb: 0-unstable-2026-10-22 -> 0-unstable-2026-11-25
Date: Sat, 28 Nov 2026 16:03:49 +0000
Message-ID: <594522.c7241945452@nixpkgs.nixlore.dev>
In-Reply-To: <594522@nixpkgs.nixlore.dev>
References: <594522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594522#issuecomment-7241945452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594522`
Commit: [`6cfb98e396869013f9d1dbfa7de170f92e99c9ee`](https://github.com/NixOS/nixpkgs/commit/6cfb98e396869013f9d1dbfa7de170f92e99c9ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cfb98e396869013f9d1dbfa7de170f92e99c9ee..pull/594522/head))
Merge: [`1fd1a902dfb16b9c621c386a2bbc885e1e4abe8a`](https://github.com/NixOS/nixpkgs/commit/1fd1a902dfb16b9c621c386a2bbc885e1e4abe8a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143887072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1mvzyfdddppv2jk9rh0hfc7rk6pg0y2-dolphin-emu-primehack-1.0.9 \
  /nix/store/cgmarmd2xqmj0wzzn9dnvk6q7rw5b0gm-oxyromon-0.25.0 \
  /nix/store/mil0s76s8q7wfpdjmmhf806ff5cdzpvb-cubeb-0-unstable-2026-11-25-dev \
  /nix/store/kqimfr1lhac77pd4xpcbpl5midyyzq1g-cemu-2.6 \
  /nix/store/dn7j2qzkcxz6m6kvrqr9isdk9f9yr9kp-rpcs3-0.0.43-unstable-2026-11-25 \
  /nix/store/9fr5cwaxpj792r4vgzbxdmiskmc5a1ln-eden-0.2.1 \
  /nix/store/ckznadnxgj33alpsj93b2gx48nqn1c35-signal-desktop-8.36.0 \
  /nix/store/hw6rwbq8q2d94qbbzb7icfjpkg19lsz2-azahar-2126.2 \
  /nix/store/qvm0y528j7ns9sr9v9srv3353p0ryspz-pcsx2-2.8.2 \
  /nix/store/mhjzwjyk6pcwjxl5p17rp76h2mpf0ga1-cubeb-0-unstable-2026-11-25-lib \
  /nix/store/5q6rjxl1jmh570r6ypv4s7p63qabbka7-dolphin-emu-2609b \
  /nix/store/badjmjm3nlyr0ym0fjg170c7wzmyxnka-cubeb-0-unstable-2026-11-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bxlnrf6k07mpjl9qh3ry74kpq951jc3-dolphin-emu-2609b \
  /nix/store/r0s3k0qx2w2s7fl5rl0q85a0j1xjxl0h-cubeb-0-unstable-2026-11-25 \
  /nix/store/6zzvr8q0gpx7d51dbwcpf4ya0nndfiy6-signal-desktop-8.36.0 \
  /nix/store/b4pxqimrb05jjzf6ia0kw2w4aa23qzpm-cubeb-0-unstable-2026-11-25-dev \
  /nix/store/mxxncd0bnmpg36ldm1wib39rfmgv5x1y-oxyromon-0.25.0 \
  /nix/store/p7zw09lxqrw226hjfjkzl72fmnriyprc-dolphin-emu-primehack-1.0.9 \
  /nix/store/plc7jpi4vqfsvx3fkkg7bin3m7f82nm6-cubeb-0-unstable-2026-11-25-lib \
  /nix/store/z2nd2sqxdksk3lna63zghj4gi865hjz7-eden-0.2.1 \
  /nix/store/zql265z4g6y36rdkfysqpfn8bqc5qnb1-cemu-2.6 \
  /nix/store/1xmqzfngvf1r2iww79124nkj2grygw5a-rpcs3-0.0.43-unstable-2026-11-25 \
  /nix/store/mb6g5n1ysmj5pmnczmspa0kqs6p2nhrk-azahar-2126.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8l6dqfky557b1f3bhf5apf53vfmph45x-cubeb-0-unstable-2026-11-25-lib \
  /nix/store/143slkd08j8wfrfqkycymi5dw85m6r0j-signal-desktop-8.36.0 \
  /nix/store/95acndayf6cjzq10f49704g2kr7dfn0n-cubeb-0-unstable-2026-11-25-dev \
  /nix/store/mafxxf4fkadri02aqzfi9fygzskpf9kg-oxyromon-0.25.0 \
  /nix/store/v1hc57z2aksvdmzy073zyvcbyb4zb5qb-cubeb-0-unstable-2026-11-25 \
  /nix/store/c03hfljwbixdl5hkm5a7lrmzwgb7fmpz-dolphin-emu-2609b \
  /nix/store/9y2ffycf8j51w39n724a3yzd7kqbyy51-dolphin-emu-primehack-1.0.9 \
  /nix/store/pwadlgqx571z6pcks2znc83d1w7isvay-azahar-2126.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- qcm

  :white_check_mark: 10 packages built:

- cubeb
- dolphin-emu
- dolphin-emu-primehack
- eden
- azahar
- pcsx2
- rpcs3
- oxyromon
- cemu
- signal-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- qcm

  :white_check_mark: 9 packages built:

- cubeb
- dolphin-emu
- dolphin-emu-primehack
- azahar
- oxyromon
- eden
- rpcs3
- signal-desktop
- cemu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- azahar
- cubeb
- dolphin-emu
- dolphin-emu-primehack
- oxyromon
- signal-desktop
