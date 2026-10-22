From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.demetriek: 1.3.0 -> 1.4.1
Date: Thu, 22 Oct 2026 18:42:39 +0000
Message-ID: <562528.c6348508908@nixpkgs.nixlore.dev>
In-Reply-To: <562528@nixpkgs.nixlore.dev>
References: <562528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562528#issuecomment-6348508908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562528`
Commit: [`f65b876efc382ad07ba201100d68ac32d8afb22f`](https://github.com/NixOS/nixpkgs/commit/f65b876efc382ad07ba201100d68ac32d8afb22f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f65b876efc382ad07ba201100d68ac32d8afb22f..pull/562528/head))
Merge: [`ad090908ce682cea7d65f9ea251dba196599fef8`](https://github.com/NixOS/nixpkgs/commit/ad090908ce682cea7d65f9ea251dba196599fef8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39832738452/attempts/1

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

- python313Packages.demetriek
- python314Packages.demetriek
- tests.home-assistant-components.lametric

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.demetriek
- python314Packages.demetriek
- tests.home-assistant-components.lametric

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.demetriek
- python314Packages.demetriek
