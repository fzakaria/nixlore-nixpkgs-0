From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.face: 24.0.0 -> 26.0.0
Date: Sat, 31 Oct 2026 13:37:00 +0000
Message-ID: <490384.c6544076136@nixpkgs.nixlore.dev>
In-Reply-To: <490384@nixpkgs.nixlore.dev>
References: <490384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490384#issuecomment-6544076136
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 490384 --eval local`
Commit: [`6ff4be588653693885e321aab6264bd7e5d60f12`](https://github.com/NixOS/nixpkgs/commit/6ff4be588653693885e321aab6264bd7e5d60f12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ff4be588653693885e321aab6264bd7e5d60f12..pull/490384/head))
Merge: [`ae2797f60234e203114576083dda90f417c406e1`](https://github.com/NixOS/nixpkgs/commit/ae2797f60234e203114576083dda90f417c406e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41201645772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rqpwnfsan7iqxigw91l5pg6fwl2ynw9-ghdorker-0.3.2 \
  /nix/store/2h9r3xs6p0akr0cizhv464pg8k5cillj-python3.13-glom-25.12.0 \
  /nix/store/l4bahq58r0wdnkh2xnmiw77n1v26iv3j-python3.13-face-26.0.0-dist \
  /nix/store/5wn2j2ahjymr8dn94lclic4241mwh707-python3.14-face-26.0.0-dist \
  /nix/store/0akahrhbbq0imjvmkla5zv9i1ssqirwa-python3.14-dinghy-1.4.1-dist \
  /nix/store/mk626z7721wyqfg6d868cd6ndxnrpa9x-python3.13-dinghy-1.4.1-dist \
  /nix/store/7z9qdh2ramv31ijrn0r2kx3vgk1bj2cp-python3.14-glom-25.12.0 \
  /nix/store/p6qanr1gsvc1wiji2176hnk8sh7ljwqq-python3.14-dinghy-1.4.1-dist \
  /nix/store/0cl7kzxwgjjqrvirj3z8lx5d4bggm0pv-python3.14-dinghy-1.4.1 \
  /nix/store/0zyl7pw2lrgrazx8b38b05g1rz0slcz5-ghdorker-0.3.2-dist \
  /nix/store/4g6npcch9fwfybpzv9d5y9zq95jbwv4f-python3.13-glom-25.12.0-dist \
  /nix/store/mb7z3plwypydlznldhp5wf9nmr1qir6f-python3.13-dinghy-1.4.1 \
  /nix/store/kpc7fkw8fwnn1j2h0wjkdc0xpx3ldyc2-python3.14-face-26.0.0 \
  /nix/store/fzc3523ynz7vljacwz4lbpr7sfshkbcc-python3.14-glom-25.12.0-dist \
  /nix/store/vj0b3j9wd8ix8k91qfcn371sfnbzpbjy-python3.13-face-26.0.0 \
  /nix/store/z0rxkn89xj1wakr33m9v1dcgs1hrm6v9-python3.14-dinghy-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g44qqm0p58n7wkay3h61hwvz72653j4q-python3.13-dinghy-1.4.1 \
  /nix/store/gqjc0qr1bxjhm1nhmbajr9q33bbh3nb5-python3.13-face-26.0.0 \
  /nix/store/m5n8kp9g32izd5scvsydgvgdxnvk1l1i-ghdorker-0.3.2-dist \
  /nix/store/6r4wazchp1a8fl2fxmkljpil588pigbr-python3.13-glom-25.12.0 \
  /nix/store/a7wf9bsj9hsr69g4k8v7q978svmn8nfb-python3.13-glom-25.12.0-dist \
  /nix/store/yl9y008jfqz5nvklv9qq9yanhzg46c78-python3.14-dinghy-1.4.1 \
  /nix/store/dbivgb3x01jsc1z38xafqly7hs4zczzd-python3.13-dinghy-1.4.1-dist \
  /nix/store/10s2lwcfxg9zn62ksd9lf57w99ixqlym-python3.14-face-26.0.0-dist \
  /nix/store/nj4dnya74k80wdm44z8b40x7vbi919ik-python3.14-glom-25.12.0 \
  /nix/store/0xjw5dzp19hkr4c1rnbv3ypxvlbhscmp-python3.14-face-26.0.0 \
  /nix/store/kfm6l84i9rwnpklb7dkwrxb78bw2fja9-python3.14-dinghy-1.4.1-dist \
  /nix/store/pfnk13lin717jfxqf4j0qlpns8b43vxr-python3.14-dinghy-1.4.1-dist \
  /nix/store/al8rpjr6rgclqnx4yq40m4dv9y0idj4g-ghdorker-0.3.2 \
  /nix/store/qz32hvg7rsn54ry26hr2yld4krmv5sx2-python3.14-glom-25.12.0-dist \
  /nix/store/yl7x4zrxrc5cyv6p5wlkw4flcns3gj59-python3.14-dinghy-1.4.1 \
  /nix/store/1npp9dksarvkyf2pdv6ymfhgl7fdra6v-python3.13-face-26.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfnvl0dx4fpv5biaawr0daw2qlsh8qjd-python3.13-glom-25.12.0-dist \
  /nix/store/j68s92ahas4byk8kk2vb669qq6c8i74z-python3.13-face-26.0.0-dist \
  /nix/store/pf1w414rf9938bahb924jis4f2z42gg9-python3.14-face-26.0.0 \
  /nix/store/v2ks3qqxry837r5zx4ccybarrcp30nna-python3.14-face-26.0.0-dist \
  /nix/store/mv8fg2cj6avicr12jdvnznb474xq9c51-python3.14-glom-25.12.0-dist \
  /nix/store/46fmzbjgq75232dzbdj9fw20z0cixk7b-ghdorker-0.3.2-dist \
  /nix/store/d51j7zj31kjbb2kpc8zjyaf9yv56qig6-python3.14-glom-25.12.0 \
  /nix/store/sq6apzc38zlm6k9ilfv9vvgk1jxm4k5d-python3.14-dinghy-1.4.1 \
  /nix/store/cfhz5xiwqykmfi1nkn08mrd9pw0f4aax-python3.14-dinghy-1.4.1-dist \
  /nix/store/nry21hwy2a0k1q8l7rsl06mzfy96283v-python3.13-dinghy-1.4.1 \
  /nix/store/xw81ihpgvnz3vmn5w2q8zvcmr9y05kgz-python3.14-dinghy-1.4.1-dist \
  /nix/store/9ljli98dzx9l7jas6a26c0l28lj9npk4-python3.13-glom-25.12.0 \
  /nix/store/s4mli226vd76sb77vh18gd9xzz39vq1n-python3.14-dinghy-1.4.1 \
  /nix/store/c3bhh8xsmf1ligr7g5nq89ywmgpy1w4p-ghdorker-0.3.2 \
  /nix/store/3gdqvfdln2zxngy6ziz4jpwjbaq7c9hp-python3.13-face-26.0.0 \
  /nix/store/zpfh42wpi8wpa4x8g4w9gdbp82rsn6qh-python3.13-dinghy-1.4.1-dist
```
---
### `x86_64-linux`

  :x: 11 packages failed to build:

- python313Packages.semgrep
- python313Packages.whispers
- python313Packages.libsast
- python314Packages.semgrep
- python314Packages.libsast
- route-detect
- semgrep
- python314Packages.whispers
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 8 packages built:

- dinghy
- ghdorker
- python313Packages.face
- python313Packages.glom
- python313Packages.dinghy
- python314Packages.dinghy
- python314Packages.face
- python314Packages.glom

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- python313Packages.semgrep
- python313Packages.libsast
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- semgrep
- swaggerhole
- whispers
- route-detect
- mobsf

  :white_check_mark: 8 packages built:

- ghdorker
- dinghy
- python313Packages.face
- python313Packages.glom
- python313Packages.dinghy
- python314Packages.dinghy
- python314Packages.face
- python314Packages.glom

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- python313Packages.libsast
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- whispers

  :white_check_mark: 8 packages built:

- dinghy
- ghdorker
- python313Packages.dinghy
- python313Packages.face
- python313Packages.glom
- python314Packages.dinghy
- python314Packages.face
- python314Packages.glom
