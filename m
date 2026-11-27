From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydropeak-opendata: 0.3.0 -> 0.4.1
Date: Fri, 27 Nov 2026 23:17:06 +0000
Message-ID: <594082.c7230021018@nixpkgs.nixlore.dev>
In-Reply-To: <594082@nixpkgs.nixlore.dev>
References: <594082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594082#issuecomment-7230021018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594082`
Commit: [`e9bb7e15155aebb31f1a2479faa4ebd0d56021d9`](https://github.com/NixOS/nixpkgs/commit/e9bb7e15155aebb31f1a2479faa4ebd0d56021d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9bb7e15155aebb31f1a2479faa4ebd0d56021d9..pull/594082/head))
Merge: [`8140c4b31df7e02fc76c8300c0a1084e961c0cb7`](https://github.com/NixOS/nixpkgs/commit/8140c4b31df7e02fc76c8300c0a1084e961c0cb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46080305387/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qihxfab623sidkmk168n2735vxxjvlb-homeassistant-test-hydroquebec_peak-2026.11.3 \
  /nix/store/8ly8pkqf9n6ab2mpwmvflpx593pjbsyi-python3.13-hydropeak-opendata-0.4.1-dist \
  /nix/store/7da9zhpmxkzyhgkpqcvhyscxarb15j11-python3.13-hydropeak-opendata-0.4.1 \
  /nix/store/sxwhkd02hz91xvzgqvm0azq8n5c54mcf-python3.14-hydropeak-opendata-0.4.1 \
  /nix/store/cvbjv24y0gyz5awzm8wc6r2fxpysqp1g-python3.14-hydropeak-opendata-0.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlc14jpbg9ripf1n7j106d54l58fdcrm-python3.13-hydropeak-opendata-0.4.1-dist \
  /nix/store/3srlwwr5za87yr9x9hfadvkwhsdqbq93-python3.14-hydropeak-opendata-0.4.1 \
  /nix/store/49jvxg0y9rdw60j0g42gxq7ryjnv7w82-homeassistant-test-hydroquebec_peak-2026.11.3 \
  /nix/store/r41pckig5r2frmg80864y38jdra6lfan-python3.14-hydropeak-opendata-0.4.1-dist \
  /nix/store/vcaa1k03bn2043ynr8ib0xa2kg072984-python3.13-hydropeak-opendata-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hj1qk50qaj5r4kb5a1yqf7vh61dzyylq-python3.14-hydropeak-opendata-0.4.1 \
  /nix/store/glrxcv4va14hkn21jdj4mf2fw5yyi7ir-python3.13-hydropeak-opendata-0.4.1 \
  /nix/store/q4ib6cnbcn7bv6pjp2pvmlp2zr354y3p-python3.14-hydropeak-opendata-0.4.1-dist \
  /nix/store/2khsmkj9wsjzqag5kg8z7xlw117790ad-python3.13-hydropeak-opendata-0.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.hydropeak-opendata
- python314Packages.hydropeak-opendata
- tests.home-assistant-components.hydroquebec_peak

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.hydropeak-opendata
- python313Packages.hydropeak-opendata
- tests.home-assistant-components.hydroquebec_peak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.hydropeak-opendata
- python314Packages.hydropeak-opendata
