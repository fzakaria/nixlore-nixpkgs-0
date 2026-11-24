From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfibaro: 0.8.5 -> 0.8.6
Date: Tue, 24 Nov 2026 04:23:06 +0000
Message-ID: <592386.c7121968970@nixpkgs.nixlore.dev>
In-Reply-To: <592386@nixpkgs.nixlore.dev>
References: <592386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592386#issuecomment-7121968970
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592386`
Commit: [`bf1d7d31e3d25f10ff44ecb10a4a68ea7980b3ad`](https://github.com/NixOS/nixpkgs/commit/bf1d7d31e3d25f10ff44ecb10a4a68ea7980b3ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf1d7d31e3d25f10ff44ecb10a4a68ea7980b3ad..pull/592386/head))
Merge: [`adb3a5d6b729be12ad90a540ad960c5d25bcc0a1`](https://github.com/NixOS/nixpkgs/commit/adb3a5d6b729be12ad90a540ad960c5d25bcc0a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325319003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmgz108xaa527zdbm93b3997qwv6zvvf-python3.13-pyfibaro-0.8.6 \
  /nix/store/q676bdbs2n09lh76z0r732hx2vnfilrb-python3.14-pyfibaro-0.8.6-dist \
  /nix/store/i4gv1jf0psgaq1v5d0x3r28kjiiqapr7-python3.14-pyfibaro-0.8.6 \
  /nix/store/h16xa3wfvnqca0iamx423msn2jdk5mpq-homeassistant-test-fibaro-2026.11.3 \
  /nix/store/3gl0lkdgkg264nqlci9xmbq38r33fnac-python3.13-pyfibaro-0.8.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggks771pbj3vmyddrgyqig7avkndlyb1-python3.14-pyfibaro-0.8.6 \
  /nix/store/143s43mi9h80n2w84fcnx9mw632qc71p-python3.14-pyfibaro-0.8.6-dist \
  /nix/store/4vxb4qwv3r2n1mckzaccavjr2xs05syj-python3.13-pyfibaro-0.8.6-dist \
  /nix/store/mfjgz2lw5p3kk86f9ff2vfk6qmnhknvr-homeassistant-test-fibaro-2026.11.3 \
  /nix/store/l0arpvj123sjgzl4h44a7514crks87xz-python3.13-pyfibaro-0.8.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ai698pcl8zq1dfj233p8s2abgvc0ddx9-python3.14-pyfibaro-0.8.6-dist \
  /nix/store/84pr39f22bsv70zp8acb3fdi5vbqr81d-python3.14-pyfibaro-0.8.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyfibaro
- python313Packages.pyfibaro
- tests.home-assistant-components.fibaro

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyfibaro
- python313Packages.pyfibaro
- tests.home-assistant-components.fibaro

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.pyfibaro

  :white_check_mark: 1 package built:

- python314Packages.pyfibaro
