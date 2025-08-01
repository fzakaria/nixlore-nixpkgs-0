From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.16.14 -> 3.16.14.2
Date: Fri, 01 Aug 2025 18:26:15 +0000
Message-ID: <430181.c3145408971@nixpkgs.nixlore.dev>
In-Reply-To: <430181@nixpkgs.nixlore.dev>
References: <430181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430181#issuecomment-3145408971
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430181`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16682033699

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430181-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/9z6l8jcaf9snivv542550jcg8fdaa1ij-bottles-unwrapped-51.24 \
  /nix/store/i5yhcsw50aqjcwmpnkfk8xl8fbglh2d3-bottles \
  /nix/store/304g6x3bx5ag1wxmzj7xzm7dnkpdama7-gamescope-3.16.14.2 \
  /nix/store/656pi3i6ysjyhw3c0g4p7q0xyp2c2504-gamescope-3.16.14.2 \
  /nix/store/clga0qmi0vfxp33a5s6vlj1l3gq4z3fx-nero-umu-1.1.3 \
  /nix/store/i1mm917yv6rhc39n04yian2hi82xdvxg-opengamepadui-0.40.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430181-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/qz3yqw6sszc58hwc2khsvkcwsc5nf2nd-bottles \
  /nix/store/hxrrf0vkbilzz4hmmvwb4bd8x6f7v7xn-bottles-unwrapped-51.24 \
  /nix/store/959kd2y308hzkph807x6jpsm14hx198p-gamescope-3.16.14.2 \
  /nix/store/45dpga2lla7larjmpxk88qsn6wx372x3-gamescope-3.16.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- bottles
- bottles-unwrapped
- gamescope
- gamescope-wsi
- nero-umu
- opengamepadui

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- bottles
- bottles-unwrapped
- gamescope
- gamescope-wsi
