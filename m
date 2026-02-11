From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.pytest-resource-path: 1.4.0 -> 1.4.1
Date: Wed, 11 Feb 2026 20:51:54 +0000
Message-ID: <489465.c3887135875@nixpkgs.nixlore.dev>
In-Reply-To: <489465@nixpkgs.nixlore.dev>
References: <489465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489465#issuecomment-3887135875
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489465`
Commit: [`8b553d74531035db9eec6100df353e6e0fecb53e`](https://github.com/NixOS/nixpkgs/commit/8b553d74531035db9eec6100df353e6e0fecb53e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b553d74531035db9eec6100df353e6e0fecb53e..pull/489465/head))
Merge: [`64d98408ec8134da0632455ccfb94b9a2b48fa78`](https://github.com/NixOS/nixpkgs/commit/64d98408ec8134da0632455ccfb94b9a2b48fa78)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922087095

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bc7p7l4d5wa7i0z0240pva807cyzkdvs-python3.13-aioswitcher-6.1.0 \
  /nix/store/wip5p14z4lbix9in4ah8clnv8s47ags5-python3.13-aioswitcher-6.1.0-dist \
  /nix/store/bqlh2vhnfzi7cs5zbfdyfmwkpnibcn23-python3.13-pytest-resource-path-1.4.1 \
  /nix/store/fsg91ka4z3yda86dhc3zaczpna3mzvcz-python3.13-pytest-resource-path-1.4.1-dist \
  /nix/store/lmn5y2rr1835qa7vq8649c9q3yk97ff2-python3.14-aioswitcher-6.1.0 \
  /nix/store/kmfrqvqhmvpyfw4mr2v65v6zajnda45s-python3.14-aioswitcher-6.1.0-dist \
  /nix/store/m8g9n48hfrmmn7yrspbjkp3z2pw717r0-python3.14-pytest-resource-path-1.4.1 \
  /nix/store/by7i64065h8795dvz27fyjg65l1215h0-python3.14-pytest-resource-path-1.4.1-dist \
  /nix/store/z2iq4wljadizna3cvbkpy7rda9n78jc8-homeassistant-test-switcher_kis-2026.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8jyfybq61zn3nwb3s6bb0ki2dapx98ha-python3.13-aioswitcher-6.1.0 \
  /nix/store/ixdxzb07bzgcz79nv4mwia2rv18gjsnl-python3.13-aioswitcher-6.1.0-dist \
  /nix/store/ikdjssk8wldmkk15mwwj5z45vx04bswv-python3.13-pytest-resource-path-1.4.1 \
  /nix/store/slsj00c1zpc999qs0hmybvq3ck0hkqlp-python3.13-pytest-resource-path-1.4.1-dist \
  /nix/store/wr49ls183fwqkhrlbkzwd7rg7yvrhigz-python3.14-aioswitcher-6.1.0 \
  /nix/store/hx46fi88c7lzqlsyhdi2h58d7p4bp1vv-python3.14-aioswitcher-6.1.0-dist \
  /nix/store/ps4h3qq4a5k0yl6da1rc17d7y7v112xh-python3.14-pytest-resource-path-1.4.1 \
  /nix/store/a07gz92a5d1cggs3gvflwmz6d24lsw75-python3.14-pytest-resource-path-1.4.1-dist \
  /nix/store/989g7lmhwhg6ms7kzfmw56bzx86wcrpp-homeassistant-test-switcher_kis-2026.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489465-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hs7q9pls5rryhqa96my5h2q0bc8m81d4-python3.13-aioswitcher-6.1.0 \
  /nix/store/vppm9phsm4rvip5v9hgvgcxd52j5nab6-python3.13-aioswitcher-6.1.0-dist \
  /nix/store/dhnfrisi3sdhzid13y9p5hfp2x91w346-python3.13-pytest-resource-path-1.4.1 \
  /nix/store/r2h2rn2jjb3sc5afwdpdxk185pm5wmfs-python3.13-pytest-resource-path-1.4.1-dist \
  /nix/store/z170522dr64p5mss0d6ipakwfhbdmgdq-python3.14-aioswitcher-6.1.0 \
  /nix/store/isdzcjb6iy2hmkfjqbjm8a5f2gnaw73f-python3.14-aioswitcher-6.1.0-dist \
  /nix/store/c09p4m4kqdi1f3f6jsl5wfm7c80pp4cx-python3.14-pytest-resource-path-1.4.1 \
  /nix/store/rzmz8g0fi915hg8qv9mcd0mdz4v4cb7x-python3.14-pytest-resource-path-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489465-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a72dadkgysvqjhm0y9dam9b26drsrs5r-python3.13-aioswitcher-6.1.0 \
  /nix/store/vsynhvb79h2r84lfikhkyqd6cy8x0lh6-python3.13-aioswitcher-6.1.0-dist \
  /nix/store/cxslr8gs0j3nvcl1nhq17qmahc75yd3r-python3.13-pytest-resource-path-1.4.1 \
  /nix/store/nw12h6xp5xp43bcg0fbwypj1rcbflm4z-python3.13-pytest-resource-path-1.4.1-dist \
  /nix/store/ksskzyfwcsaf13riggxw0zv9bxf8cgdh-python3.14-aioswitcher-6.1.0 \
  /nix/store/l8f0cpf01yrbx4j9b1slxbl4n8piy6wi-python3.14-aioswitcher-6.1.0-dist \
  /nix/store/39r5myf66blczr9yxnr756nlr88bl2vr-python3.14-pytest-resource-path-1.4.1 \
  /nix/store/slp09wv0i31xfk6mswvkdnvvm0byvzn4-python3.14-pytest-resource-path-1.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.pytest-resource-path
- python313Packages.pytest-resource-path.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.pytest-resource-path
- python314Packages.pytest-resource-path.dist
- tests.home-assistant-component-tests.switcher_kis

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.pytest-resource-path
- python313Packages.pytest-resource-path.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.pytest-resource-path
- python314Packages.pytest-resource-path.dist
- tests.home-assistant-component-tests.switcher_kis

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.pytest-resource-path
- python313Packages.pytest-resource-path.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.pytest-resource-path
- python314Packages.pytest-resource-path.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.pytest-resource-path
- python313Packages.pytest-resource-path.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.pytest-resource-path
- python314Packages.pytest-resource-path.dist
