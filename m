From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyside6-qtads: 5.0.0 -> 5.1.1.1
Date: Fri, 23 Oct 2026 13:05:46 +0000
Message-ID: <550020.c6365561830@nixpkgs.nixlore.dev>
In-Reply-To: <550020@nixpkgs.nixlore.dev>
References: <550020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550020#issuecomment-6365561830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550020`
Commit: [`9fa1e6924dfddf736df1d1ba33f6c761f1bce155`](https://github.com/NixOS/nixpkgs/commit/9fa1e6924dfddf736df1d1ba33f6c761f1bce155) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fa1e6924dfddf736df1d1ba33f6c761f1bce155..pull/550020/head))
Merge: [`61198a38d3703c80226ad37cf749a38d19ac8d00`](https://github.com/NixOS/nixpkgs/commit/61198a38d3703c80226ad37cf749a38d19ac8d00)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39957370532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnxsn4zfns3gblzf4cnpwayarcz2n0qq-python3.13-pyside6-qtads-5.1.1 \
  /nix/store/vl0aqcrfaxdl2r4bkg71588l0f9cllf2-python3.14-pyside6-qtads-5.1.1 \
  /nix/store/hf2ix1iivajp7pkw0l06v9xh97n81r8f-python3.13-pyside6-qtads-5.1.1-dist \
  /nix/store/45zpwy4jkkgd9qrwm65xj7yph7q11in4-angr-management-10.0.4-dist \
  /nix/store/mr177s2hi9ymdyvn5ysjdgbjijv7pkzw-python3.14-pyside6-qtads-5.1.1-dist \
  /nix/store/7gmsnkm44pmrawc3viib004zas8yp0aq-angr-management-10.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9g87f21qka5445fw48y02ihqqnycyai5-angr-management-10.0.4-dist \
  /nix/store/9cq5kyhna0k4h9c4j7nmysv8z8x7acz1-python3.13-pyside6-qtads-5.1.1 \
  /nix/store/whpshz7xfw9qs08ph1hs62xpv0i7b29k-python3.14-pyside6-qtads-5.1.1 \
  /nix/store/cgj35jfgjsz30n7ab7w2h3n7jx5ziwkp-angr-management-10.0.4 \
  /nix/store/y68kivv0s27jj6wh58fyvdhp5w1r0shy-python3.13-pyside6-qtads-5.1.1-dist \
  /nix/store/kfhwz4ygb8pndbx8y0qdkw8gh1fm54x1-python3.14-pyside6-qtads-5.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/is0bqrg27bp43xs9w50g5agmcqwc5kjf-python3.13-pyside6-qtads-5.1.1 \
  /nix/store/y64vvjx1cbgvijlszsd0xqn2f8kh924r-python3.14-pyside6-qtads-5.1.1 \
  /nix/store/ybrgk6y9hpi8d7mm1ifmvwdw9d91ifdj-python3.13-pyside6-qtads-5.1.1-dist \
  /nix/store/xksakagyjr1jhx2fd1ciffysmh9f7zxy-python3.14-pyside6-qtads-5.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyside6-qtads
- python313Packages.pyside6-qtads
- angr-management

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyside6-qtads
- python313Packages.pyside6-qtads
- angr-management

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyside6-qtads
- python314Packages.pyside6-qtads
