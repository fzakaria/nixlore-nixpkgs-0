From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.61 -> 0.10.62
Date: Thu, 22 Oct 2026 04:17:08 +0000
Message-ID: <566093.c6332565366@nixpkgs.nixlore.dev>
In-Reply-To: <566093@nixpkgs.nixlore.dev>
References: <566093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566093#issuecomment-6332565366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566093`
Commit: [`5b29da56e81c03b153d1d82ae73ef766a981cd2b`](https://github.com/NixOS/nixpkgs/commit/5b29da56e81c03b153d1d82ae73ef766a981cd2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b29da56e81c03b153d1d82ae73ef766a981cd2b..pull/566093/head))
Merge: [`2f47ea12c96d57561d7888bb8aa5ef212991fa64`](https://github.com/NixOS/nixpkgs/commit/2f47ea12c96d57561d7888bb8aa5ef212991fa64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39720199865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3g88my7r7jnc2ij9xazlqhw922dnh4r-goffice-0.10.62 \
  /nix/store/kmjdadsb8y30z2a2cg08lkw8gzggipr5-abiword-3.0.8 \
  /nix/store/40scyx2r02i1fasfrmav3rngcpkdwyaf-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/8gazbx4z16q6wk6ylq2hcn4vf480acng-goffice-0.10.62-dev \
  /nix/store/zw4smwvvafi8q9prl8ykadpzg8lpa4n5-diffoscope-333-man \
  /nix/store/nqd2b99jy1fzj03ifdc09yjdsq88b7vy-diffoscope-333-dist \
  /nix/store/m2j5pgz254hjfh8mapnpy77v1lz3dwaa-gnumeric-1.12.62 \
  /nix/store/lq81i69rsy98cm7hk3bml9v73dd8lqyr-diffoscope-333 \
  /nix/store/138nzip9yn4dh3bhxpgmgljldx91syr7-goffice-0.10.62-devdoc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjvch93k51ykyhd9p6hjbw6ziq4wcrd8-gnumeric-1.12.62 \
  /nix/store/ynnfjrkp61pjsjg70npifi528jilfdd4-goffice-0.10.62-devdoc \
  /nix/store/yl0rmmqyvr6fywyfgpfssbj3amb7nshw-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/m54ckjx5vazijg3avbrn0v05vz9fxs5s-goffice-0.10.62-dev \
  /nix/store/qk95zcrxqb340aaz06kzbqg9a23lvh64-diffoscope-333 \
  /nix/store/562kal1fgls8bd6388b3q1fgv27gss6y-diffoscope-333-man \
  /nix/store/z36ry127znqgyc2iy7l134g88jk3vaiy-goffice-0.10.62 \
  /nix/store/mnd2v2iqzm6imhszc9iwlf4grhg6jfw8-abiword-3.0.8 \
  /nix/store/m77912srdjzd2fhkplyhhalzda6grm0d-diffoscope-333-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pvi9yzp340yyngwx4ix9anll5h34vv1-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/r71wp96dzd437f2yl5ps1qwdldpx4hnv-goffice-0.10.62-devdoc \
  /nix/store/cfiw82z39fwkyhvi4s7hxk785rpw0nxx-goffice-0.10.62 \
  /nix/store/26d0g30hfg7lci1xz0vlcpzfsgqmpanm-goffice-0.10.62-dev \
  /nix/store/wiygv0ssl1ipvjx1cm8sfx9ap8191cdm-gnumeric-1.12.62
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- abiword
- gnumeric
- goffice
- fzf-preview
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- abiword
- gnumeric
- goffice
- fzf-preview
- diffoscope

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- diffoscope

  :white_check_mark: 3 packages built:

- fzf-preview
- gnumeric
- goffice
