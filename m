From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfaidx: 0.9.2.2 -> 0.9.2.3
Date: Sat, 21 Nov 2026 23:38:44 +0000
Message-ID: <591154.c7071010242@nixpkgs.nixlore.dev>
In-Reply-To: <591154@nixpkgs.nixlore.dev>
References: <591154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591154#issuecomment-7071010242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591154`
Commit: [`fee346fa1636db3b1ef359fe9ecdd87951012bf3`](https://github.com/NixOS/nixpkgs/commit/fee346fa1636db3b1ef359fe9ecdd87951012bf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee346fa1636db3b1ef359fe9ecdd87951012bf3..pull/591154/head))
Merge: [`b6824db165e2b7e69707459dec34aa51509a51a7`](https://github.com/NixOS/nixpkgs/commit/b6824db165e2b7e69707459dec34aa51509a51a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960498277/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8yfl0iyf7shwmfawqk2a4i8w4dmpngig-python3.13-pyfaidx-0.9.2.3-dist \
  /nix/store/flz3hkl01d4c3hx9gnfdsgbm2nq2f9g8-python3.14-pyfaidx-0.9.2.3 \
  /nix/store/4g1y70kcpg2612rkmcv40vd32qsd7q63-python3.13-cnvkit-0.9.13-dist \
  /nix/store/02gacvb57wrwq3ca1zpy8rz3rxfjvh9n-python3.13-pyfaidx-0.9.2.3 \
  /nix/store/sh0ylqql62rff2gnbnnbgklq03d4dgjz-python3.14-pyfaidx-0.9.2.3-dist \
  /nix/store/6awn7qk38jn9fngrnid4bcf7k58slixq-python3.13-cnvkit-0.9.13 \
  /nix/store/y9mzbnn1zjnwawqgkh15jl5wi1p3vynr-python3.14-cnvkit-0.9.13 \
  /nix/store/2pi1xk6a1yip2rndwchg37vx24835bhn-python3.14-cnvkit-0.9.13-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wkd4hnv9xddaa8ssq37291i8i5zyqhcx-python3.14-pyfaidx-0.9.2.3 \
  /nix/store/aab98ibmcxwaz0nynfl8h0jyprzcafzy-python3.14-pyfaidx-0.9.2.3-dist \
  /nix/store/h89kc987q9achz99k60i65qsyqkd23n4-python3.13-pyfaidx-0.9.2.3-dist \
  /nix/store/zarj7rik7mwy1hkbj2x82baxlixf2kiq-python3.13-pyfaidx-0.9.2.3 \
  /nix/store/wbv3y1rj9k11js6shn0qx42my46272ni-python3.14-cnvkit-0.9.13-dist \
  /nix/store/zh69341wkxa20p7j2rk55pmif8hxi9dh-python3.14-cnvkit-0.9.13 \
  /nix/store/gpkkhxa42cpwbym11faxmkmm8cqmk56z-python3.13-cnvkit-0.9.13-dist \
  /nix/store/rx6ijz91czmlll8jy9gfab6q7g2blh8z-python3.13-cnvkit-0.9.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9sl9dbbv7d46v5fs0lfw3xpp0507g7w-python3.13-pyfaidx-0.9.2.3-dist \
  /nix/store/1zchzg8ir1zf45015rmicymgx2chiisc-python3.14-pyfaidx-0.9.2.3 \
  /nix/store/cbmxxvgn6cisspb3q0v7cpiwzp07dz84-python3.13-pyfaidx-0.9.2.3 \
  /nix/store/ygr3q0p48qn9pjd0mz9fc00lvg2xbgd0-python3.13-cnvkit-0.9.13 \
  /nix/store/960rcrvi93sp47iq7k4ray58g47yaq1z-python3.13-cnvkit-0.9.13-dist \
  /nix/store/wmpk81ii59ll3rf9hxxg9lyacyjk890n-python3.14-cnvkit-0.9.13 \
  /nix/store/frpr28kp3qqfx2h9p6w1lxml8mj481pj-python3.14-pyfaidx-0.9.2.3-dist \
  /nix/store/nw7b4nw11r877klbxkhs89whbjia1zs0-python3.14-cnvkit-0.9.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python314Packages.pyfaidx
- python313Packages.cnvkit
- python314Packages.cnvkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python314Packages.pyfaidx
- python314Packages.cnvkit
- python313Packages.cnvkit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.cnvkit
- python313Packages.pyfaidx
- python314Packages.cnvkit
- python314Packages.pyfaidx
