From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apycula: 0.34 -> 0.35
Date: Sun, 25 Oct 2026 04:20:19 +0000
Message-ID: <577258.c6393373187@nixpkgs.nixlore.dev>
In-Reply-To: <577258@nixpkgs.nixlore.dev>
References: <577258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577258#issuecomment-6393373187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577258`
Commit: [`2ed65ab43df7f200b25ed5eafb42b86e211c1c88`](https://github.com/NixOS/nixpkgs/commit/2ed65ab43df7f200b25ed5eafb42b86e211c1c88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ed65ab43df7f200b25ed5eafb42b86e211c1c88..pull/577258/head))
Merge: [`64048ab65e2e5b7b820d1bfe5a9689818320ae75`](https://github.com/NixOS/nixpkgs/commit/64048ab65e2e5b7b820d1bfe5a9689818320ae75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155977674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cn2hvr5viihy6dmbi3fmyk0ancvnc2jr-nextpnr-0.11.1 \
  /nix/store/m7lf7009y180mwvrxwzcmhi4xpdb5lir-python3.14-apycula-0.35-dist \
  /nix/store/gw167bzqb5kykqb8b45c9y21rpwravib-python3.14-apycula-0.35 \
  /nix/store/igbq8wk93phc6nvspl8shc9ksah4r2n4-python3.13-apycula-0.35-dist \
  /nix/store/xf5v86d4dw8dxz9bdbflvyy5jw01sxnn-python3.13-apycula-0.35 \
  /nix/store/kx033jjr3h20i0wyx11byp8rkrwmczhq-nextpnr-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gacx4jady4vqv3c5ina742avp54da016-nextpnr-0.11.1 \
  /nix/store/px9vw07sdhck2q51li6k4k3zc6xd3wh0-python3.13-apycula-0.35-dist \
  /nix/store/xlg56cc6p0jcdw1rywr3a15vhwbhgx6v-python3.14-apycula-0.35 \
  /nix/store/jbwrwdr260ygc8i60g7qh05zhwa62d6b-python3.13-apycula-0.35 \
  /nix/store/1n44hz187vl413sjpp3yqvqsyxpac1xy-python3.14-apycula-0.35-dist \
  /nix/store/lmvj94dk3sz553vq6pywxgflf1xz1a24-nextpnr-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isnnmzdj31rgmvgc2j70asqm9divnxvc-python3.14-apycula-0.35 \
  /nix/store/80m7pm74mnp6lzq5pxf0sxgchgrkhagf-python3.14-apycula-0.35-dist \
  /nix/store/mk7hbsfbn8i5d0bjydd3r005g53yax02-python3.13-apycula-0.35 \
  /nix/store/1mvc55indlrgikwaz147rrszi4s5vliz-nextpnr-0.11.1 \
  /nix/store/5cjdpivmyxn2qgvhqna41s1f3lvar249-python3.13-apycula-0.35-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- glasgow
- cynthion
- python313Packages.cynthion
- python314Packages.cynthion

  :white_check_mark: 4 packages built:

- nextpnr
- nextpnrWithGui
- python314Packages.apycula
- python313Packages.apycula

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- glasgow
- cynthion
- python313Packages.cynthion
- python314Packages.cynthion

  :white_check_mark: 4 packages built:

- nextpnr
- python313Packages.apycula
- python314Packages.apycula
- nextpnrWithGui

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- cynthion
- glasgow
- python313Packages.cynthion
- python314Packages.cynthion

  :white_check_mark: 3 packages built:

- nextpnr
- python313Packages.apycula
- python314Packages.apycula
