From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-retry: 0.9.9.20260408 -> 0.9.9.20261122
Date: Thu, 26 Nov 2026 03:17:13 +0000
Message-ID: <592988.c7181572523@nixpkgs.nixlore.dev>
In-Reply-To: <592988@nixpkgs.nixlore.dev>
References: <592988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592988#issuecomment-7181572523
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592988`
Commit: [`74e07515b087e73561dbac4f95ebac15a19b63c3`](https://github.com/NixOS/nixpkgs/commit/74e07515b087e73561dbac4f95ebac15a19b63c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74e07515b087e73561dbac4f95ebac15a19b63c3..pull/592988/head))
Merge: [`b85f580701e7bc8a7add0436b7ea1189d8d50d6a`](https://github.com/NixOS/nixpkgs/commit/b85f580701e7bc8a7add0436b7ea1189d8d50d6a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45746687064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0cdwfhb17gjyrjnk8yrfy0kakhylbmx-python3.13-types-retry-0.9.9.20261122 \
  /nix/store/5nllbpwnrysp9phd6i780jn4p7sysscc-python3.14-types-retry-0.9.9.20261122-dist \
  /nix/store/5fn8ymr6dhp9w1bphashadbm23avby8d-python3.14-types-retry-0.9.9.20261122 \
  /nix/store/vm5gpydzf5ijjy9dgf618wn66s1jaf47-python3.13-types-retry-0.9.9.20261122-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/miaddzihzdn4d2pv79q2d3snm4mpirky-python3.14-types-retry-0.9.9.20261122-dist \
  /nix/store/vpa5qyfyk57i5kbdz78pyx1z9pw8cwn2-python3.14-types-retry-0.9.9.20261122 \
  /nix/store/acxczhb656q3xw3l5sfk5wfh2lblg9iy-python3.13-types-retry-0.9.9.20261122-dist \
  /nix/store/m2krri7q59xy5m4ansziccgbpmqlddx0-python3.13-types-retry-0.9.9.20261122
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8bmyn1vj6wqqhj0kr6sg5cc4fhz6r7d0-python3.13-types-retry-0.9.9.20261122-dist \
  /nix/store/q95h5jz2lzgl4j0pbsj3n0ms35bhnkia-python3.14-types-retry-0.9.9.20261122 \
  /nix/store/plx02i2m6hhyc1va2lqzc4l1jmpi78hd-python3.14-types-retry-0.9.9.20261122-dist \
  /nix/store/51kzccvqg1sfqi33cs6gjwjza7az4v4b-python3.13-types-retry-0.9.9.20261122
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.types-retry
- python313Packages.types-retry

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.types-retry
- python314Packages.types-retry

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.types-retry
- python314Packages.types-retry
