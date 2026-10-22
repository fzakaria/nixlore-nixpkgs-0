From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: 0.7.0 -> 0.8.0
Date: Thu, 22 Oct 2026 04:02:22 +0000
Message-ID: <566321.c6332375114@nixpkgs.nixlore.dev>
In-Reply-To: <566321@nixpkgs.nixlore.dev>
References: <566321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566321#issuecomment-6332375114
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566321`
Commit: [`3febdca87588e48779b84d1e6127ac9d3b4f0d5b`](https://github.com/NixOS/nixpkgs/commit/3febdca87588e48779b84d1e6127ac9d3b4f0d5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3febdca87588e48779b84d1e6127ac9d3b4f0d5b..pull/566321/head))
Merge: [`4eab276de8c184923c4534980d7a615f65a9e270`](https://github.com/NixOS/nixpkgs/commit/4eab276de8c184923c4534980d7a615f65a9e270)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39716285683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3sc41qjsi76da0bcbsv78f0bahf7p9g-python3.14-pygccxml-3.0.2 \
  /nix/store/i8zp3yn95f87jhrfqn0a8bzd5ssz4037-python3.13-pygccxml-3.0.2 \
  /nix/store/27nwnqa73390g4b4ggy0j9di9dac9qn1-python3.14-pygccxml-3.0.2-dist \
  /nix/store/az1ssk2cl0xsnh4lnyfh542jg13rg30a-castxml-0.8.0 \
  /nix/store/cman4z2dy1r7g5rnr104vwhj25a2d3b8-python3.13-pygccxml-3.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zna4n28imlamkflqhmkkydcg2gyaylaq-gr-bladeRF-0-unstable-2023-11-20 \
  /nix/store/7dzx745pnjysk73bfw936qgahac17knz-gr-osmosdr-0.2.6-dev \
  /nix/store/7pj7c575skzdfvs446rycz4r92jmw4p0-gr-fosphor-0-unstable-2024-03-23 \
  /nix/store/vl45a6bna0m0vc1gx0h5gkmjyqzsln78-gr-dect2-0-unstable-2025-03-16 \
  /nix/store/n1w2x44y3dv088ymh3gjx3a2fx67r3b0-gr-osmosdr-0.2.6 \
  /nix/store/rcvysrdv2b2b31kd2r5va9xwnpg4ilvf-trunk-recorder-5.2.1 \
  /nix/store/p0bbfdkbl64l1ar96m8nbm4gfdd1lhv4-qradiolink-0.10.2-1 \
  /nix/store/kl2i9cjyy6zd28j4py1r59z6k1qpjbxa-gr-difi-0-unstable-2025-08-16 \
  /nix/store/6vv392vpsh2ar322y2qv0r7g8p64i5id-gr-lora_sdr-0-unstable-2026-01-05-dev \
  /nix/store/wayw4afxk9p4c5ykq5b8ydh237a5nl0f-castxml-0.8.0 \
  /nix/store/0wim5zdi0a56m5x1z843939fcwddnc59-python3.13-pygccxml-3.0.2 \
  /nix/store/d579kkda5q5aimg8mdq5zalgvg7qf6mh-python3.14-pygccxml-3.0.2 \
  /nix/store/n7fkmiw5qca8waj63k7qkn8dymqn3ymb-gnuradio-wrapped-3.10.12.0 \
  /nix/store/kgypbxg8nz8bjplvp1xyk4jihhaxrzg9-python3.14-pygccxml-3.0.2-dist \
  /nix/store/c5kfh8m32pc0f3h0avb5d5b8r3qbpy5q-gnss-sdr-0.0.21 \
  /nix/store/7411xrp6kf06fbyzdykymxli0w59031r-gnuradio-wrapped-3.10.12.0-man \
  /nix/store/ymr9f197nqmcakci15hf92kggiccgwns-gr-lora_sdr-0-unstable-2026-01-05 \
  /nix/store/mfkix4v97lpzv0j96smfc1fwwc3gm5ag-python3.13-pygccxml-3.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3v3114fq1myjkv4hd8a3hmf63k0acl5-python3.14-pygccxml-3.0.2 \
  /nix/store/v3dmvrq6l437aw6rd8f9siy8jymsgdl3-castxml-0.8.0 \
  /nix/store/kimrmvnlfjn2qjam6c9dggnwf5y20b5g-python3.13-pygccxml-3.0.2 \
  /nix/store/6rh6k1z2sa5idynzd2qwkhjm0zifk2g9-python3.14-pygccxml-3.0.2-dist \
  /nix/store/vc1n7n1wai6vnip20rn1hpspbi7wzp2h-python3.13-pygccxml-3.0.2-dist
```
---
### `x86_64-linux`

  :x: 17 packages failed to build:

- gnss-sdr
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gnuradio
- gr-dect2
- ns-3
- gnuradioPackages.bladeRF
- python313Packages.itk
- python314Packages.itk
- python313Packages.ngff-zarr
- python314Packages.ngff-zarr
- qradiolink
- trunk-recorder
- python313Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image

  :white_check_mark: 3 packages built:

- castxml
- python313Packages.pygccxml
- python314Packages.pygccxml

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- castxml
- gnss-sdr
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gr-dect2
- python313Packages.pygccxml
- python314Packages.pygccxml
- qradiolink
- trunk-recorder
- gnuradio
- gnuradioPackages.bladeRF

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gnuradio
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- trunk-recorder

  :white_check_mark: 3 packages built:

- castxml
- python313Packages.pygccxml
- python314Packages.pygccxml
