From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vtherm-api: 0.10.0 -> 0.13.1
Date: Mon, 30 Nov 2026 19:47:26 +0000
Message-ID: <595617.c7289941625@nixpkgs.nixlore.dev>
In-Reply-To: <595617@nixpkgs.nixlore.dev>
References: <595617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595617#issuecomment-7289941625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595617`
Commit: [`838af62c629e90ebbb7127b7416ce9cb04ce3e26`](https://github.com/NixOS/nixpkgs/commit/838af62c629e90ebbb7127b7416ce9cb04ce3e26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/838af62c629e90ebbb7127b7416ce9cb04ce3e26..pull/595617/head))
Merge: [`f8be62a8e3ab6fc4788e9ac12605b649287dd3c5`](https://github.com/NixOS/nixpkgs/commit/f8be62a8e3ab6fc4788e9ac12605b649287dd3c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46498482474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isra0gw5zyhczgj2pxv8q0s216llyid2-python3.14-vtherm-api-0.13.1 \
  /nix/store/bmvgbfzfcwmjns8673fvdiwwzsl54v69-python3.14-jmcollin78-versatile_thermostat-10.6.5 \
  /nix/store/y9zng031dcdpc8w433npfw1c9hcnf8d4-python3.14-vtherm-api-0.13.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yvi0vksdvbviykxjns3pmb2k7bf4vr2-python3.14-jmcollin78-versatile_thermostat-10.6.5 \
  /nix/store/m6qva83z48x7862z1mwx9959r9kz5qp7-python3.14-vtherm-api-0.13.1 \
  /nix/store/ldiyzwawkssgv3gbn7y4ggq34pwmchka-python3.14-vtherm-api-0.13.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.vtherm-api
- home-assistant-custom-components.versatile_thermostat

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.vtherm-api
- home-assistant-custom-components.versatile_thermostat
