From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.arpscan_tracker: init at 2.1.8
Date: Fri, 06 Nov 2026 14:24:22 +0000
Message-ID: <582911.c6687095544@nixpkgs.nixlore.dev>
In-Reply-To: <582911@nixpkgs.nixlore.dev>
References: <582911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582911#issuecomment-6687095544
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 582911`
Commit: [`019290776a5b4898733f30f0dd17dc5b9a17dbed`](https://github.com/NixOS/nixpkgs/commit/019290776a5b4898733f30f0dd17dc5b9a17dbed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/019290776a5b4898733f30f0dd17dc5b9a17dbed..pull/582911/head))
Merge: [`285e05d55476747173232ae3c1924ef68a94d413`](https://github.com/NixOS/nixpkgs/commit/285e05d55476747173232ae3c1924ef68a94d413)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42230248933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/rlvmb5xm2kplf5si5rdhsd5jn05r2gjg-python3.13-ouilookup-0.3.1-dist \
  /nix/store/2iqp2w80arn65rwjz50q89qq5xk40gfz-python3.14-cyberjunky-arpscan_tracker-2.1.8 \
  /nix/store/pdiapq8am10n8ay0pdj324wzclswzzfi-python3.14-ouilookup-0.3.1 \
  /nix/store/n50ca51ld5d8i5zpli25wr3gs4bfzliq-python3.14-ouilookup-0.3.1-dist \
  /nix/store/wxy5css8frvf41wb4bni0mg96rbrvalh-python3.13-ouilookup-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6x9l267a0jv6cl1f8az4bmrmcg62g2wl-python3.13-ouilookup-0.3.1 \
  /nix/store/yvjzhxib9bll85kr50zy117hx7xkr7hg-python3.14-ouilookup-0.3.1 \
  /nix/store/05dag3inb51lsxxll4nagf5kl763k0qd-python3.14-ouilookup-0.3.1-dist \
  /nix/store/yfghd940j3wwklgim3ybfpv4p0pjfq74-python3.13-ouilookup-0.3.1-dist \
  /nix/store/b6w17ifbdkxlmvw3zk9xn4cc5vvh21r5-python3.14-cyberjunky-arpscan_tracker-2.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4a2mlf8rm295b7gnif7zjgal2dbs23d5-python3.14-ouilookup-0.3.1 \
  /nix/store/caddjwz3kzkn3ka5lxlvzxd80a9bkcc1-python3.13-ouilookup-0.3.1 \
  /nix/store/3qp88rjrq9f9pk8g5bpgkby1lqwzc278-python3.14-ouilookup-0.3.1-dist \
  /nix/store/hxsa4bcjqfnky046wrb1iiy99z6jg3gy-python3.13-ouilookup-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ouilookup
- python313Packages.ouilookup
- home-assistant-custom-components.arpscan_tracker

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.ouilookup
- python313Packages.ouilookup
- home-assistant-custom-components.arpscan_tracker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.ouilookup
- python314Packages.ouilookup
