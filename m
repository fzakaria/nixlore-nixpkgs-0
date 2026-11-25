From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] usearch: patch cmake instead of installing files manually
Date: Wed, 25 Nov 2026 16:53:20 +0000
Message-ID: <593139.c7168683333@nixpkgs.nixlore.dev>
In-Reply-To: <593139@nixpkgs.nixlore.dev>
References: <593139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593139#issuecomment-7168683333
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593139`
Commit: [`cc322d612c8da8441530ac7e3b01dda2fa10ab7e`](https://github.com/NixOS/nixpkgs/commit/cc322d612c8da8441530ac7e3b01dda2fa10ab7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc322d612c8da8441530ac7e3b01dda2fa10ab7e..pull/593139/head))
Merge: [`a32d591572b451713ff520a1632d3de49be76389`](https://github.com/NixOS/nixpkgs/commit/a32d591572b451713ff520a1632d3de49be76389)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45657654290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/bbvgjzj49b4q36202dspnp4rnl6z52jv-usearch-2.26.0-lib \
  /nix/store/c1lkjk4p116fjghf7m7faabkvzk2r049-python3.14-usearch-2.26.0 \
  /nix/store/4w80rmnkd96a0jv10dllr7hvz5gvgkis-usearch-2.26.0-dev \
  /nix/store/pjiskwvxhv1fnvy1xhqi4acrsakhixdk-python3.13-usearch-2.26.0 \
  /nix/store/bzkgxm42r9zyk9bnw75ky7f5k0r4ra7k-python3.14-usearch-2.26.0-dist \
  /nix/store/3hk9hkg7pzqmkw0lr7k3pl6d0dgd5naf-python3.13-usearch-2.26.0-dist \
  /nix/store/yl81vr1rlciqvmrdx9wplaixp1wwm3ib-usearch-2.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/p7qddb7ydnql4kipw4q82ydiqz16y1vb-usearch-2.26.0-lib \
  /nix/store/ncs3j8858ni2kpwpbh5i3d561bisc7hn-python3.13-usearch-2.26.0-dist \
  /nix/store/lxwbxdr43n25nhsjg4w8mgibrj7hn8v7-python3.14-usearch-2.26.0-dist \
  /nix/store/2wfhsfy5vyzq20dnk9y0f4cllkcmlxsb-usearch-2.26.0 \
  /nix/store/n0qrfx0jj4szj2avb75ynv6i014s7lgv-usearch-2.26.0-dev \
  /nix/store/67rpkgw58vkjkv9gyjdhks3nyp0ay67d-python3.13-usearch-2.26.0 \
  /nix/store/dwmkimd8syxlz6p3iy6ircj0wwdimrcm-python3.14-usearch-2.26.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 3 packages built:

- python314Packages.usearch
- usearch
- python313Packages.usearch

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 3 packages built:

- python314Packages.usearch
- usearch
- python313Packages.usearch
