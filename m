From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystiebeleltron: 0.10.1 -> 0.11.0
Date: Fri, 27 Nov 2026 04:02:31 +0000
Message-ID: <593688.c7209471264@nixpkgs.nixlore.dev>
In-Reply-To: <593688@nixpkgs.nixlore.dev>
References: <593688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593688#issuecomment-7209471264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593688`
Commit: [`231e01e23009c0ccafc0503c9910eb03504667ed`](https://github.com/NixOS/nixpkgs/commit/231e01e23009c0ccafc0503c9910eb03504667ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/231e01e23009c0ccafc0503c9910eb03504667ed..pull/593688/head))
Merge: [`76436ae6a757a60326f045994e4260463d99a23c`](https://github.com/NixOS/nixpkgs/commit/76436ae6a757a60326f045994e4260463d99a23c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937323185/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79vfa61qcgnlrc1cm4gmjdzvany8bsch-homeassistant-test-stiebel_eltron-2026.11.3 \
  /nix/store/6yrfyv1nk0drgn6k6s1jqmhczkadwf73-python3.14-pystiebeleltron-0.11.0-dist \
  /nix/store/gv3lpg3z386vn41l8q3bwb4x03s8wqc7-python3.14-pystiebeleltron-0.11.0 \
  /nix/store/19dys6zw3m2124m6kck9rl3d7mfpqqk7-python3.13-pystiebeleltron-0.11.0-dist \
  /nix/store/7djk3mlra8v5z29w6n3nxkb1gy5i026r-python3.13-pystiebeleltron-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqqha35s6fl85ay5pcbidm6klfwz3in2-python3.14-pystiebeleltron-0.11.0 \
  /nix/store/1rfkj5jc4g43jj78r2yy6zgrki3n00x5-python3.13-pystiebeleltron-0.11.0 \
  /nix/store/pi16gdv3zkai3i7ws70qb479w29kmjsi-python3.13-pystiebeleltron-0.11.0-dist \
  /nix/store/li1fq0xkazig5kschy3pqvmmycdmn7bp-homeassistant-test-stiebel_eltron-2026.11.3 \
  /nix/store/spqj9vwff4ic1hk81jjky034zcqliw6x-python3.14-pystiebeleltron-0.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pystiebeleltron
- python314Packages.pystiebeleltron
- tests.home-assistant-components.stiebel_eltron

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pystiebeleltron
- python314Packages.pystiebeleltron
- tests.home-assistant-components.stiebel_eltron
