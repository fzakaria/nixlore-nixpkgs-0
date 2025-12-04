From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cargo-*: start maintaining and migrate to `finalAttrs`
Date: Thu, 04 Dec 2025 23:33:32 +0000
Message-ID: <466878.c3614734955@nixpkgs.nixlore.dev>
In-Reply-To: <466878@nixpkgs.nixlore.dev>
References: <466878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466878#issuecomment-3614734955
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466878`
Commit: [`7b5ab1da3deb81d23bb6db7eead3e11966815601`](https://github.com/NixOS/nixpkgs/commit/7b5ab1da3deb81d23bb6db7eead3e11966815601) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b5ab1da3deb81d23bb6db7eead3e11966815601..pull/466878/head))
Merge: [`9b4b8bd0f0f4a8444617edc3f2fbe4fee80a8737`](https://github.com/NixOS/nixpkgs/commit/9b4b8bd0f0f4a8444617edc3f2fbe4fee80a8737)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19946320418

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466878-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zk6skfwqjrl8mpvdza3kb3rx06328zvs-cargo-component-0.21.1 \
  /nix/store/bzmk1k3kmjkjfig008qqwp4slb9f25g3-cargo-local-registry-0.2.9 \
  /nix/store/blamfdzbggi18wr8rc6sgzlwcb7fp7aq-cargo-play-0.5.1 \
  /nix/store/vmg5mq3rlgyi7l49qyisn8jpnk5i31wp-cargo-shuttle-0.57.3 \
  /nix/store/6kx9cq4dh6m6cbf0cy6iny2m6izvsr2l-cargo-tarpaulin-0.34.1 \
  /nix/store/454bk31y7vq3wx4yig65ffnrr77zb6cx-cargo-zigbuild-0.20.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466878-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1mw8hjbpjpj7jl7siw2393az4anrahbf-cargo-component-0.21.1 \
  /nix/store/h6z2a7lzl4saxl87g45kp64jaj3fc06k-cargo-local-registry-0.2.9 \
  /nix/store/wly9zipjvsxghiygiqvyixwgliji6dwq-cargo-play-0.5.1 \
  /nix/store/mz23wnhq42j150xkx6sqq5gjkz4wa8xx-cargo-shuttle-0.57.3 \
  /nix/store/dvc7z4w3nnxs6wv3kqg9fxdjr06l4f3k-cargo-tarpaulin-0.34.1 \
  /nix/store/7vs4ay6ccmg8w2gkf867wii6brqvilvn-cargo-zigbuild-0.20.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466878-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mapch87xgh2qpi5jldd6jgd0pmi9inb9-cargo-component-0.21.1 \
  /nix/store/plx3mnawcsc7aypjski5ayk4aa9jclcb-cargo-local-registry-0.2.9 \
  /nix/store/9bgvf0zrvj3bbin9zmfnv70jhghx5v3y-cargo-play-0.5.1 \
  /nix/store/1p5arq4ghk8f3zc5va7i4bv383wjp6hn-cargo-shuttle-0.57.3 \
  /nix/store/d0nq56wm85h8bngph76gxwhshqb0sq1p-cargo-tarpaulin-0.34.1 \
  /nix/store/ha8hwlyrbm1k4cwfh9d683jnrlsvd3sg-cargo-zigbuild-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466878-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wczb1pc8ycsdvikcgij2h9s5p1dgnp6x-cargo-component-0.21.1 \
  /nix/store/fw6wj1xnw9q38gdqdac590z7df29z5sr-cargo-local-registry-0.2.9 \
  /nix/store/zvwyr5ihvyb1k4gd3c0kidj66d061658-cargo-play-0.5.1 \
  /nix/store/3jdn80w07s1kf271kga3gcbbm1164dil-cargo-shuttle-0.57.3 \
  /nix/store/89i2s60cb597z0b6c56c16p7bpdvy92s-cargo-tarpaulin-0.34.1 \
  /nix/store/jlxzr7gl45hib2wmza41qhqcc6n022ip-cargo-zigbuild-0.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cargo-component
- cargo-local-registry
- cargo-play
- cargo-shuttle
- cargo-tarpaulin
- cargo-zigbuild

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- cargo-component
- cargo-local-registry
- cargo-play
- cargo-shuttle
- cargo-tarpaulin
- cargo-zigbuild

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- cargo-component
- cargo-local-registry
- cargo-play
- cargo-shuttle
- cargo-tarpaulin
- cargo-zigbuild

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- cargo-component
- cargo-local-registry
- cargo-play
- cargo-shuttle
- cargo-tarpaulin
- cargo-zigbuild
