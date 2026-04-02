From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuya-device-sharing-sdk: 0.2.8 -> 0.2.9
Date: Thu, 02 Apr 2026 08:38:01 +0000
Message-ID: <505933.c4175627234@nixpkgs.nixlore.dev>
In-Reply-To: <505933@nixpkgs.nixlore.dev>
References: <505933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505933#issuecomment-4175627234
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505933`
Commit: [`6037fd8f1ca827fbac105ce65830d85f50be2c9c`](https://github.com/NixOS/nixpkgs/commit/6037fd8f1ca827fbac105ce65830d85f50be2c9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6037fd8f1ca827fbac105ce65830d85f50be2c9c..pull/505933/head))
Merge: [`1e60fe0e3c45a7f1f1a50a3c35edac05952ff224`](https://github.com/NixOS/nixpkgs/commit/1e60fe0e3c45a7f1f1a50a3c35edac05952ff224)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/23891672316

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/805zpxzymdq8acvi0a0xj1ddi3vg9y23-python3.14-make-all-tuya_local-2026.3.2 \
  /nix/store/5yb4m5bacdpnh891siszrs13pv548b0f-python3.13-tuya-device-handlers-0.0.16 \
  /nix/store/1sllx8pg28asv1anlyxy4rp2kvlpajim-python3.13-tuya-device-handlers-0.0.16-dist \
  /nix/store/dj1471wy7asbswbyg4c96gmcjr1hw3qm-python3.13-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/c70jp0xghil653wlq1ircaqf39vii0yl-python3.13-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/6h6dk11ix7ysnpqfpiy6k1dda5s8yw8c-python3.14-tuya-device-handlers-0.0.16 \
  /nix/store/ybkpwjrxl64l5hhizbi7pxgxn9vz4vlm-python3.14-tuya-device-handlers-0.0.16-dist \
  /nix/store/0654iwlfky9rn9brn3xz2024y1dqx17m-python3.14-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/317pi4h1v0jkb31nfsxkg02rrbyshrzd-python3.14-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/b1842000zs20g3izrb4z8g8f9jdgk1wi-homeassistant-test-tuya-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505933-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/6b8mmfx9q5blkb5f63aq53dsrskjdhba-python3.14-make-all-tuya_local-2026.3.2 \
  /nix/store/4f93c5hcfd0w81jhiakgnds67v2yammf-python3.13-tuya-device-handlers-0.0.16 \
  /nix/store/zmg06yvyqsj5yllkcif2qryl5bnh7y0p-python3.13-tuya-device-handlers-0.0.16-dist \
  /nix/store/jnwwigkc4vdkfh70gcws6wr9r8vhprxa-python3.13-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/yz6wxypb99s3vw9b6ngjqpr8qg7hnwic-python3.13-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/5mb49qmf97w4mf1fdvibgy4dsrd4awp6-python3.14-tuya-device-handlers-0.0.16 \
  /nix/store/z0dmx24hxkjqxa6sxsw9knknd64cjb07-python3.14-tuya-device-handlers-0.0.16-dist \
  /nix/store/p014gg70dk7y5gsrspk1n27nx28z93rq-python3.14-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/bgvgxhiqcbl3rss1yzqsfdmsxiaxvqvc-python3.14-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/a32dsnl827nx2zjghp1j3hap4pr6zjb1-homeassistant-test-tuya-2026.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505933-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/20vc8lz640dibk27y14a5cyn9f8n7ahq-python3.13-tuya-device-handlers-0.0.16 \
  /nix/store/y0li0wmprqw2h7zknzcrgbhzljdr73zi-python3.13-tuya-device-handlers-0.0.16-dist \
  /nix/store/51vdf6b5dhhnbdc3hpjdadjsmhqqgdgy-python3.13-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/azqwbhm1d2zajli4cifxkm7rwviaqca0-python3.13-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/l4kw0ajkhsmbhk5jba85sx62m5yp9h19-python3.14-tuya-device-handlers-0.0.16 \
  /nix/store/j947li1rgvzrz53k5qzyrs5ng5qinxmb-python3.14-tuya-device-handlers-0.0.16-dist \
  /nix/store/mnslqmq6kb7ywrspacmhsr4rvgnp5y82-python3.14-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/g4ijjl08xbamb0y83361yyhb5r0jzgqf-python3.14-tuya-device-sharing-sdk-0.2.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505933-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/y2qxmi9qci7zwf4f37w39nv0mc934zgz-python3.13-tuya-device-handlers-0.0.16 \
  /nix/store/zv5pk2vsc3rimgikxsdg9zpsc9lsr907-python3.13-tuya-device-handlers-0.0.16-dist \
  /nix/store/alfsr54hc9w4gg222rvf08y92iicvlqd-python3.13-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/rlvaljwc633hr67xgk714fxzb7pwis09-python3.13-tuya-device-sharing-sdk-0.2.9-dist \
  /nix/store/41wxf1dp99rb6cd5a9dbl22nqmzbfky7-python3.14-tuya-device-handlers-0.0.16 \
  /nix/store/iv688ri3siy25b10bcpam6b2i6038g4x-python3.14-tuya-device-handlers-0.0.16-dist \
  /nix/store/nmgn3fhawxdjaiqzrqxdl2pwr59i02qq-python3.14-tuya-device-sharing-sdk-0.2.9 \
  /nix/store/8r8v8da8zp9av1a8l8zla92w4p0ggrjd-python3.14-tuya-device-sharing-sdk-0.2.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- home-assistant-custom-components.tuya_local
- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python313Packages.tuya-device-sharing-sdk
- python313Packages.tuya-device-sharing-sdk.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-sharing-sdk
- python314Packages.tuya-device-sharing-sdk.dist
- tests.home-assistant-component-tests.tuya

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- home-assistant-custom-components.tuya_local
- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python313Packages.tuya-device-sharing-sdk
- python313Packages.tuya-device-sharing-sdk.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-sharing-sdk
- python314Packages.tuya-device-sharing-sdk.dist
- tests.home-assistant-component-tests.tuya

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python313Packages.tuya-device-sharing-sdk
- python313Packages.tuya-device-sharing-sdk.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-sharing-sdk
- python314Packages.tuya-device-sharing-sdk.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python313Packages.tuya-device-sharing-sdk
- python313Packages.tuya-device-sharing-sdk.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-sharing-sdk
- python314Packages.tuya-device-sharing-sdk.dist
