From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyswitchbot: 3.8.1 -> 3.15.1
Date: Sun, 22 Nov 2026 20:00:07 +0000
Message-ID: <591791.c7084856694@nixpkgs.nixlore.dev>
In-Reply-To: <591791@nixpkgs.nixlore.dev>
References: <591791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591791#issuecomment-7084856694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591791`
Commit: [`3b8c0bc4206cb92a86a4250ab142212e5c6d9bdd`](https://github.com/NixOS/nixpkgs/commit/3b8c0bc4206cb92a86a4250ab142212e5c6d9bdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b8c0bc4206cb92a86a4250ab142212e5c6d9bdd..pull/591791/head))
Merge: [`65501991240359ae015eaa964ce33a84b0e3d082`](https://github.com/NixOS/nixpkgs/commit/65501991240359ae015eaa964ce33a84b0e3d082)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063515753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w07j2gjkb2gws59sql1pl913wvp42m9-homeassistant-test-shelly-2026.11.2 \
  /nix/store/nqqmjrwjmdzgw2p4szbb7xv6jqc5ffz3-homeassistant-test-switchbot-2026.11.2 \
  /nix/store/xax75r70vj2fa7c6a5ghyw8fr65wan7a-homeassistant-test-bluetooth-2026.11.2 \
  /nix/store/zll7rabr7gxvsmmidn80qb7blmr7mf7k-python3.14-pyswitchbot-3.15.1-dist \
  /nix/store/8bx540chxghvz2zgbacbrd178b60gzmv-python3.13-pyswitchbot-3.15.1-dist \
  /nix/store/fajs828rz6pkhp4hg822bxc7bjihnv01-homeassistant-test-mopeka-2026.11.2 \
  /nix/store/8ji257p9i0yz36r7gdv472z7igwm17d1-python3.14-pyswitchbot-3.15.1 \
  /nix/store/fbs3lisv5qx30nvxxnvn47xs7nk01hj1-python3.13-pyswitchbot-3.15.1 \
  /nix/store/qq234c41dk6mz5ryakwsd61g2hn3p40p-homeassistant-test-bthome-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbb8faaq9jbinm1imvs80pj7cjpnnyyb-homeassistant-test-bluetooth-2026.11.2 \
  /nix/store/cx71pj48z9adyajifwgibf093z9x2fs7-python3.14-pyswitchbot-3.15.1-dist \
  /nix/store/571186y76mjs2g1y00nyw6b0bd0z1lla-python3.13-pyswitchbot-3.15.1-dist \
  /nix/store/ibkma5z0qwvl533dym29117iy0v0fn2r-homeassistant-test-shelly-2026.11.2 \
  /nix/store/mrwlxp0w32ys4ky8m12x7gzk3m0a5g55-python3.13-pyswitchbot-3.15.1 \
  /nix/store/whp2pxayfbvyarqbkg7mi33r7xr6v393-homeassistant-test-bthome-2026.11.2 \
  /nix/store/qrh6y7wgh7fpjav54pafp54xxnm5f2gk-python3.14-pyswitchbot-3.15.1 \
  /nix/store/n838niy234ib0pi8pk4jfy6jv3s87qjf-homeassistant-test-switchbot-2026.11.2 \
  /nix/store/md2rmynp8635gh46z019yq4jx4rz2f4k-homeassistant-test-mopeka-2026.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.pyswitchbot
- python314Packages.pyswitchbot
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.shelly
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.bthome
- tests.home-assistant-components.mopeka

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.pyswitchbot
- python314Packages.pyswitchbot
- tests.home-assistant-components.bthome
- tests.home-assistant-components.shelly
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.mopeka
