From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioengiebelgium: 0.8.2 -> 0.14.0
Date: Fri, 27 Nov 2026 23:16:05 +0000
Message-ID: <594084.c7230006991@nixpkgs.nixlore.dev>
In-Reply-To: <594084@nixpkgs.nixlore.dev>
References: <594084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594084#issuecomment-7230006991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594084`
Commit: [`a5f811638729d484a7246b559fcabab58ac99d37`](https://github.com/NixOS/nixpkgs/commit/a5f811638729d484a7246b559fcabab58ac99d37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5f811638729d484a7246b559fcabab58ac99d37..pull/594084/head))
Merge: [`7ba767cd66d6cbff022282391ace6098370d83c2`](https://github.com/NixOS/nixpkgs/commit/7ba767cd66d6cbff022282391ace6098370d83c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46080026117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ssgyghwj39nb3hag764hrzblwv2ncfgi-homeassistant-test-engie_be-2026.11.3 \
  /nix/store/92fs5i0qzj80yq8v535rakfv575h459j-python3.14-aioengiebelgium-0.14.0-dist \
  /nix/store/fvs3ms297gj24vwvdqsa85mddwvfm65d-python3.14-aioengiebelgium-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5aifgl7bysjz040yw6hw9nifbjb4x2a-python3.14-aioengiebelgium-0.14.0 \
  /nix/store/8wp1nrigyqjksqa0nzwkli32dgbn70ar-python3.14-aioengiebelgium-0.14.0-dist \
  /nix/store/ijr2z295n18jq4kk69g5r3wyd2386gl8-homeassistant-test-engie_be-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5p9z2radn8v7lpc0kmfnd63zqnwjsppx-python3.14-aioengiebelgium-0.14.0-dist \
  /nix/store/p9g9a3wh1c0nvm9q82csmpmi26msyc7k-python3.14-aioengiebelgium-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.aioengiebelgium
- tests.home-assistant-components.engie_be

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.aioengiebelgium
- tests.home-assistant-components.engie_be

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.aioengiebelgium
