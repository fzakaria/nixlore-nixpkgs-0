From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastapi-pagination: 0.16.2 -> 0.16.3
Date: Tue, 24 Nov 2026 07:31:31 +0000
Message-ID: <591911.c7125085829@nixpkgs.nixlore.dev>
In-Reply-To: <591911@nixpkgs.nixlore.dev>
References: <591911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591911#issuecomment-7125085829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591911`
Commit: [`d9c578e5ea583518ef8a6e3ef991da5faf766c8c`](https://github.com/NixOS/nixpkgs/commit/d9c578e5ea583518ef8a6e3ef991da5faf766c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9c578e5ea583518ef8a6e3ef991da5faf766c8c..pull/591911/head))
Merge: [`5b2bfbbde1361b8b7fe8c249b1851f440de11017`](https://github.com/NixOS/nixpkgs/commit/5b2bfbbde1361b8b7fe8c249b1851f440de11017)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45347137865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bd1w25kajjyiks8nzi85z102z5j6iqd7-python3.13-fastapi-pagination-0.16.3-dist \
  /nix/store/r24556rjv11pg57cy7ib8cgq6drdxzhn-python3.14-fastapi-pagination-0.16.3 \
  /nix/store/wvch8gfm5d2s25vgqg3w84f6vn34qh3d-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/h5ykcd6hxmhvzwhiim359jylanxhh3hg-romm-5.4.1 \
  /nix/store/8xzr0nk4mka55zgxc4jj2dqh8vcb3wdp-python3.13-fastapi-pagination-0.16.3 \
  /nix/store/yhdd0613k9f46fyzphllnc7fpyf776rs-python3.13-codecarbon-3.2.8 \
  /nix/store/56spa676wxpz6k363kqp4mff2szn15n0-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/8ky5ykdmyrr24gi1hz89y254zlljm6x4-python3.14-codecarbon-3.2.8 \
  /nix/store/knqfy10qd50vasnvccn5zzz52lvfb3kd-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/bmydwrqlpr2zhrqny880nkvi8mb2sll0-python3.14-codecarbon-3.2.8-dist \
  /nix/store/andn6681w8p47ji6b05a034haw90h1kh-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/k30lir3nawb5nqjwyn01f45a5qdkgn69-python3.13-codecarbon-3.2.8-dist \
  /nix/store/wkwahx3ax66crnh8q5pcbf85848wd6j1-python3.14-fastapi-pagination-0.16.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nq9gazb3jxrlrl9q0mjrcvdyaklz65yi-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/nh1hbdaxkc8syz162l4wrvaqayyn0pm5-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/0vwfjgpzwx4prfrw636zhni4pc8qclch-python3.13-codecarbon-3.2.8-dist \
  /nix/store/klllmlphamqvw7mn6k8liwi9xhwa64dk-python3.13-codecarbon-3.2.8 \
  /nix/store/i2f2vh8izdm0g8vw10jzpl7fb1qrcf2g-python3.14-codecarbon-3.2.8 \
  /nix/store/5gqihfn9n6cqfcca1h0mkzb13g826d7s-romm-5.4.1 \
  /nix/store/yii3fdv5aa3x69x2cyg82i676757xprd-python3.14-fastapi-pagination-0.16.3 \
  /nix/store/vdzigrg7asp0v8x91n3n3cyci3sbwqn7-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/2in1mp93z2fhhap43x64f437zq5p0alb-python3.14-codecarbon-3.2.8-dist \
  /nix/store/yg109sgpv80bi3kyb51mxn9vkvdssaa3-python3.13-fastapi-pagination-0.16.3 \
  /nix/store/jgw9ry1425sjf2m52lis04xdkdxw2kr6-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/rk6iicv5wj59ax8pblaa4z4jzyda7vhg-python3.14-fastapi-pagination-0.16.3-dist \
  /nix/store/va4h22cq24dkvw0g6gwphwpl675q2c5p-python3.13-fastapi-pagination-0.16.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pibmkdra8vq0s4ysw5krn64qcjg9sw6q-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/q5wwkd13l8wkg2xm5gv6gfy1bmy3fm6i-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/2d38zlar8sz1axvbp2651viwws89pxg4-python3.14-codecarbon-3.2.8 \
  /nix/store/ygq7sdzjxmbphndqpcn2mz60dzaiavmq-python3.13-codecarbon-3.2.8-dist \
  /nix/store/dphb064r0v4l6z7ymn20nrzycrxc8bjj-python3.13-fastapi-pagination-0.16.3-dist \
  /nix/store/0h0b5mqg6r1q9mcfdjmd6g5mg1m2k6cg-python3.14-codecarbon-3.2.8-dist \
  /nix/store/f7cq8i6v84si2g94f5cvj4yzycblb9qj-python3.13-fastapi-pagination-0.16.3 \
  /nix/store/hf8v3jmf91ps7bla1331wsfm04kqir41-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/dm00lfyrv5dsrr5a7gg3j5y57cvkjprn-python3.14-fastapi-pagination-0.16.3-dist \
  /nix/store/jd8m1pxv5xp8720vybdz8phyzd09909d-python3.14-fastapi-pagination-0.16.3 \
  /nix/store/jvnn6py5a3cbbz7fz6ivrz2vlv4d48hd-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/h48d70rng8bzxpp558lxx274xasbd3pd-python3.13-codecarbon-3.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.fastapi-pagination
- python314Packages.codecarbon
- python314Packages.fastapi-pagination
- python313Packages.codecarbon
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench
- romm

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.fastapi-pagination
- python314Packages.codecarbon
- python314Packages.fastapi-pagination
- python313Packages.codecarbon
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench
- romm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.codecarbon
- python313Packages.fastapi-pagination
- python313Packages.pytorch-bench
- python314Packages.codecarbon
- python314Packages.fastapi-pagination
- python314Packages.pytorch-bench
