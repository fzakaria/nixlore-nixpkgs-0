From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kddockwidgets: 2.4.1 -> 2.5.0
Date: Mon, 19 Oct 2026 11:44:22 +0000
Message-ID: <575739.c6266418770@nixpkgs.nixlore.dev>
In-Reply-To: <575739@nixpkgs.nixlore.dev>
References: <575739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575739#issuecomment-6266418770
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575739`
Commit: [`1d15a7a4cb83bce10886578469426af65928f98c`](https://github.com/NixOS/nixpkgs/commit/1d15a7a4cb83bce10886578469426af65928f98c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d15a7a4cb83bce10886578469426af65928f98c..pull/575739/head))
Merge: [`f70bcbe4e3831939236ee2aae66f903b7136d3c8`](https://github.com/NixOS/nixpkgs/commit/f70bcbe4e3831939236ee2aae66f903b7136d3c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39241134901/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmzbj9xc75117qs7pxx4wfv4zzlaj08s-KDDockWidgets-2.5.0 \
  /nix/store/s1q1xg6y8xqxm8r7y9qzxikpq0vjhzdf-lokalize-26.08.2 \
  /nix/store/vr4bv7fbbdnq7assx2ihcfgspvqic910-hotspot-1.6.0 \
  /nix/store/z1zdjvasx76dy45a1pay9fw9vjpvr4k4-pcsx2-2.8.2 \
  /nix/store/y1hbsv7c9c07l4grz0gdbr53b9qgmni3-kdenlive-26.08.2-debug \
  /nix/store/5zck8iqxl2pc4r6bdn96nl644126p8dw-kdenlive-26.08.2-dev \
  /nix/store/hsgnrs7h15117mm32qbzrjv26aihh1lj-kdenlive-26.08.2 \
  /nix/store/30m5fdqdb7adgifa4z3lpqsvcl2b97ak-lokalize-26.08.2-debug \
  /nix/store/lhsddqgaqx9i4g5rsr9i6ic975a4dmmy-kdenlive-26.08.2-devtools \
  /nix/store/bbpvipfmpz0q0ymvml5k8di2agmfva8y-lokalize-26.08.2-dev \
  /nix/store/cclnk8rgl4dvg7rjs4b17rqzs4iij003-lokalize-26.08.2-devtools
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wib45k7mcg659p6m557v4qj6vvf68kk-kdenlive-26.08.2 \
  /nix/store/10gvziq6k40q8l3hpy03m0ar2v26pprb-kdenlive-26.08.2-debug \
  /nix/store/brsaz64hpnmk7vzxxw4q89wfj3ms6mlc-lokalize-26.08.2-dev \
  /nix/store/avnsyrpj9yb9f2nc1v8gwd78ma90b97q-lokalize-26.08.2-debug \
  /nix/store/rh38yga1x88a3i4h71038hphnhxriqy5-lokalize-26.08.2 \
  /nix/store/m4nr93qcw2pv8w5yw68qcjqa9gcdcl8q-kdenlive-26.08.2-dev \
  /nix/store/g4w007vai0g5dsik0ydh14x04awphp3a-hotspot-1.6.0 \
  /nix/store/8hi09jm9mym0z5gvlrijmnyrdral3g0k-kdenlive-26.08.2-devtools \
  /nix/store/2lwvy7fa9cy0mi9lkrlcvrkxkcxpa2mx-lokalize-26.08.2-devtools \
  /nix/store/470z5j14xnhwffrc3vv7nci3rpdqcj6w-KDDockWidgets-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xamwwvlm87b85hk37iwp06d4cavjc3a2-KDDockWidgets-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- kddockwidgets
- kdePackages.lokalize
- hotspot
- pcsx2
- kdePackages.kdenlive

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kddockwidgets
- kdePackages.lokalize
- hotspot
- kdePackages.kdenlive

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kddockwidgets
