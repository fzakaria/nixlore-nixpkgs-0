From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvista: fix python 3.14 compatibility
Date: Thu, 15 Jan 2026 10:15:35 +0000
Message-ID: <480298.c3754001111@nixpkgs.nixlore.dev>
In-Reply-To: <480298@nixpkgs.nixlore.dev>
References: <480298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480298#issuecomment-3754001111
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480298`
Commit: [`8b73f8f2d735251a9d9631aa4cb91396c2e3652d`](https://github.com/NixOS/nixpkgs/commit/8b73f8f2d735251a9d9631aa4cb91396c2e3652d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b73f8f2d735251a9d9631aa4cb91396c2e3652d..pull/480298/head))
Merge: [`ff92d9a86928b3f01e50f65e59b2c3cc18461e13`](https://github.com/NixOS/nixpkgs/commit/ff92d9a86928b3f01e50f65e59b2c3cc18461e13)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21025564867

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qhql9snnjq6nqk9w6idkx1rljl3qfrqg-python3.13-fast-simplification-0.1.13 \
  /nix/store/2yzldvx9hlwdgkcpjxmpqw6bg2d5wjkq-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/c81r1j2d9azakqw0pm3prf4gjprcrx7g-python3.13-gstools-1.7.0 \
  /nix/store/98agz5q91mffx87kbwbx0yf913dv85kk-python3.13-gstools-1.7.0-dist \
  /nix/store/lskrsvmvq4i2k7i8qw80vk7zi0ry2ha6-python3.13-pykrige-1.7.3 \
  /nix/store/a7nnaxxy1k0br3dqsy8vs4mdrc0g9hjw-python3.13-pykrige-1.7.3-dist \
  /nix/store/1caiyw5d0hhvim2z1wjmnnn2zwr1f52f-python3.13-pyvista-0.46.4 \
  /nix/store/zj8y6xfzznj6whv0phvb4ql723vkjv2r-python3.13-pyvista-0.46.4-dist \
  /nix/store/2j78ly5lv86wxvacyqxcm8al7i0m0sv8-python3.14-fast-simplification-0.1.13 \
  /nix/store/xnwrlsqckr383qkwp8r0d92fdnhhgxrs-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/wginyrqq0hi1j7wxqz0j79ki9vnz9nck-python3.14-gstools-1.7.0 \
  /nix/store/7qyqiqa0h25vg6pb2s0cyqrs3f6db0sb-python3.14-gstools-1.7.0-dist \
  /nix/store/dkw1yy9jcm80jwjqgks6ms5djycrkrqb-python3.14-pykrige-1.7.3 \
  /nix/store/xhma2bw1jzi0r7kw0kx89061g4b89h87-python3.14-pykrige-1.7.3-dist \
  /nix/store/kcq2dch32vyc1f8g2i40qm6q9r95lp4g-python3.14-pyvista-0.46.4 \
  /nix/store/3v864cgx5vm4xwjh1dmb29r914y4sgas-python3.14-pyvista-0.46.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480298-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/59w2qp810m1yy4624fkjw2j1nbljlsyh-python3.13-fast-simplification-0.1.13 \
  /nix/store/1rk33ayna8jmwwgbx37m3vplcf5dzz21-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/bsslx931s15x3bmr26606xgpkqgrsnhq-python3.13-gstools-1.7.0 \
  /nix/store/jnc1x4ssxqpi9djjva3fij51yswwbnsj-python3.13-gstools-1.7.0-dist \
  /nix/store/sjgv72wk0bcnnf8pdgfbpcjki1fxxksd-python3.13-pykrige-1.7.3 \
  /nix/store/by4pakl7d0lzi5ly0qhqvp5n4v09l9vr-python3.13-pykrige-1.7.3-dist \
  /nix/store/59v9a1ygr3jl6pqlsddsdjf83rf1i09x-python3.13-pyvista-0.46.4 \
  /nix/store/6bvxlkkxlnbrcpgvd2pl5sily6zs8ya8-python3.13-pyvista-0.46.4-dist \
  /nix/store/sp7mb603y5zcbjz834v2z0hwj0rhhp0r-python3.14-fast-simplification-0.1.13 \
  /nix/store/qm36wcpcbml5piyr36paf7zbsi4nqn2r-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/mm2fv344afr18a8ryyiahy7ln22xy34c-python3.14-gstools-1.7.0 \
  /nix/store/blpnf64ggsh4s0gamk6zfki1q212c1m0-python3.14-gstools-1.7.0-dist \
  /nix/store/1ghhil5ykd6jg3pz7186qc6007cmzyvg-python3.14-pykrige-1.7.3 \
  /nix/store/ah8pb8hjqc7zvszymnml50vz1ygs79zm-python3.14-pykrige-1.7.3-dist \
  /nix/store/axydmwh4mvy966hkvgdffffinwxnij0k-python3.14-pyvista-0.46.4 \
  /nix/store/3pvnb09bf9r6x18wpzharn2vd6ixcnss-python3.14-pyvista-0.46.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/5janssqsbmmvn4qj1zhy7cja8dy2gnvw-python3.13-fast-simplification-0.1.13 \
  /nix/store/8jnvyw4ymm36klds8kwqj8ny4pch2irf-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/wa76r20wwsrwr37hrknhrsw7h7c82wsb-python3.13-gstools-1.7.0 \
  /nix/store/yqrsa9nvd55syfm516arzbbyvwb63z10-python3.13-gstools-1.7.0-dist \
  /nix/store/nmfack8g3mwza3vbhmnafw9npxy68i8n-python3.13-pykrige-1.7.3 \
  /nix/store/9fjfbmwmbh4l3klhp93akcwnh6gxcsc0-python3.13-pykrige-1.7.3-dist \
  /nix/store/cgsbca7gbxbsbahx0wfkjfdi9jgnhf08-python3.13-pyvista-0.46.4 \
  /nix/store/16w6dqii1r62y76vwnqmicnp1g6ps7dh-python3.13-pyvista-0.46.4-dist \
  /nix/store/05i1glc7z4svq85z0g049pyf2a4w7pjm-python3.14-fast-simplification-0.1.13 \
  /nix/store/5r2d8bmafy62s3xlhb20vmkmjq6gsqlj-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/2yg3cn7wjw7cnishsj10992szrlpxn6x-python3.14-gstools-1.7.0 \
  /nix/store/xipj9x40n03hkspjl797446jyjm5lwv4-python3.14-gstools-1.7.0-dist \
  /nix/store/512nwlvk0727pvb0xqagbcc4kb801nhq-python3.14-pykrige-1.7.3 \
  /nix/store/iinmvm0935h6xna5r8izr37lbbpcghd9-python3.14-pykrige-1.7.3-dist \
  /nix/store/rl84psvg8l03a603fric7wnh2ip584zh-python3.14-pyvista-0.46.4 \
  /nix/store/bbrrdrf4v3c8dyn4bki27m9kp8rflgm3-python3.14-pyvista-0.46.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
