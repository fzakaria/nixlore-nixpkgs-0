From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zigpy-ziggurat: 1.2.1 -> 1.2.2
Date: Fri, 20 Nov 2026 21:04:03 +0000
Message-ID: <590360.c7050571157@nixpkgs.nixlore.dev>
In-Reply-To: <590360@nixpkgs.nixlore.dev>
References: <590360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590360#issuecomment-7050571157
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590360`
Commit: [`a9dc3815d557d6ac562400149c1a2fd6423c0df2`](https://github.com/NixOS/nixpkgs/commit/a9dc3815d557d6ac562400149c1a2fd6423c0df2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9dc3815d557d6ac562400149c1a2fd6423c0df2..pull/590360/head))
Merge: [`0d8804879e28ed57f9108b5052c39ae0ff168b7a`](https://github.com/NixOS/nixpkgs/commit/0d8804879e28ed57f9108b5052c39ae0ff168b7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816537857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fakzwjdcw7vh9a0lpms7sa2d1qk6pmnm-python3.14-zigpy-ziggurat-1.2.2 \
  /nix/store/w84kjpi6x2qzq1xnkgwyqb1p5fz3vklq-python3.13-zigpy-ziggurat-1.2.2-dist \
  /nix/store/9v9jxy9p3cwdhzqph89rldbkz28mv9l0-python3.14-zigpy-ziggurat-1.2.2-dist \
  /nix/store/gw4g45h18l8w2gndxv261v3935fkgiry-python3.13-zigpy-ziggurat-1.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flflqqhq6jhchb2mn0bmnh77gxq1hanf-python3.13-zigpy-ziggurat-1.2.2-dist \
  /nix/store/h55frzppdgvcflys4qs88f6r1w4nki1g-python3.13-zigpy-ziggurat-1.2.2 \
  /nix/store/nfp6k2gs9kpwlj771pr5xagbisca7av5-python3.14-zigpy-ziggurat-1.2.2-dist \
  /nix/store/qabrgdmxxhl391xdpqp7szi9drmarkfm-python3.14-zigpy-ziggurat-1.2.2
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.zha-quirks
- python314Packages.zha
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.otbr
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.zha

  :white_check_mark: 2 packages built:

- python313Packages.zigpy-ziggurat
- python314Packages.zigpy-ziggurat

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.zha
- python314Packages.zha-quirks
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.otbr
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.zha

  :white_check_mark: 2 packages built:

- python313Packages.zigpy-ziggurat
- python314Packages.zigpy-ziggurat
