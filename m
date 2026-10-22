From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.demetriek: 1.3.0 -> 1.4.1
Date: Thu, 22 Oct 2026 06:32:58 +0000
Message-ID: <569187.c6334390954@nixpkgs.nixlore.dev>
In-Reply-To: <569187@nixpkgs.nixlore.dev>
References: <569187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569187#issuecomment-6334390954
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569187`
Commit: [`8251949e5f9d3e40edaa68f65e2e16a0d8a68319`](https://github.com/NixOS/nixpkgs/commit/8251949e5f9d3e40edaa68f65e2e16a0d8a68319) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8251949e5f9d3e40edaa68f65e2e16a0d8a68319..pull/569187/head))
Merge: [`53cc661a60b429ff98cbf5d63090a4e8dae1b122`](https://github.com/NixOS/nixpkgs/commit/53cc661a60b429ff98cbf5d63090a4e8dae1b122)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39623064967/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gx3l5hc72kfrr2k9i052s2fjbm4d1lv3-python3.13-demetriek-1.4.1 \
  /nix/store/yfyjckj4m381qiv7r34k4m5k7hh8ksb9-python3.14-demetriek-1.4.1-dist \
  /nix/store/lp0mhl62rxhqafc9nx9717h957vkn6lm-python3.13-demetriek-1.4.1-dist \
  /nix/store/x9xrf09gppbrvblqg01hj9xrw2cr90wz-python3.14-demetriek-1.4.1 \
  /nix/store/c1gkkdbdfgdpha845hz82bwadry2q0aa-homeassistant-test-lametric-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/19956wdcsb9pzlbpppj242sqdwpf2rx2-python3.14-demetriek-1.4.1 \
  /nix/store/9962b5z1is7xmjc1zafcyxrymkly9c7y-homeassistant-test-lametric-2026.10.2 \
  /nix/store/wyxy2ywasxlh3qvi97l4zn9snfbf8gp0-python3.13-demetriek-1.4.1 \
  /nix/store/is3acxy4im3p72xnglmgmnzcfs1xf529-python3.14-demetriek-1.4.1-dist \
  /nix/store/3kldazbmfmzz6196cq5dism6llprf7v1-python3.13-demetriek-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj037z0fpaxi3yjj0zddrcisvwvbfivh-python3.13-demetriek-1.4.1-dist \
  /nix/store/ibkx4s0j0072lq3s0j4dcnksbbmchbg1-python3.14-demetriek-1.4.1-dist \
  /nix/store/m30b4f6ixwhfbxq6d7ls4ichg8l3j6ph-python3.13-demetriek-1.4.1 \
  /nix/store/655wf6bfg09g59f2w6md4jdjf4awafsp-python3.14-demetriek-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.demetriek
- python313Packages.demetriek
- tests.home-assistant-components.lametric

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.demetriek
- python313Packages.demetriek
- tests.home-assistant-components.lametric

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.demetriek
- python314Packages.demetriek
