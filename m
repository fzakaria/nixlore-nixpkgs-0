From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] python3Packages.lifx-async: 7.13.1 -> 8.1.2
Date: Wed, 25 Nov 2026 13:40:07 +0000
Message-ID: <593042.c7164113611@nixpkgs.nixlore.dev>
In-Reply-To: <593042@nixpkgs.nixlore.dev>
References: <593042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593042#issuecomment-7164113611
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593042`
Commit: [`11c009e2a8ab502ac8db17296886f1a2b0e009d8`](https://github.com/NixOS/nixpkgs/commit/11c009e2a8ab502ac8db17296886f1a2b0e009d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11c009e2a8ab502ac8db17296886f1a2b0e009d8..pull/593042/head))
Merge: [`9ad7765d035a56b99b21fcb0c4dc06f69e15d39a`](https://github.com/NixOS/nixpkgs/commit/9ad7765d035a56b99b21fcb0c4dc06f69e15d39a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45623886563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/fpg9vykiw66220rc7923kn8155zsh2ab-ledfx-2.2.1-dist \
  /nix/store/5s65fpylxcfm1yxk6is4rg7k090jq5fa-homeassistant-test-lifx-2026.11.3 \
  /nix/store/8p27dxg4kbzlrzyspb401dnd2c6d9516-ledfx-2.2.1 \
  /nix/store/l874dcmibannyd9da08flbf31gvjg6wx-python3.14-lifx-async-8.1.2 \
  /nix/store/d6m13z1i7yi1lhk6psm78rc7vlh60x9i-python3.14-lifx-async-8.1.2-dist \
  /nix/store/mhav6w0dwncdf0dpgalq1si19mmnikc4-python3.13-lifx-async-8.1.2-dist \
  /nix/store/x985hy9cpr0ngnja9xs38rl4mrsqn4w5-python3.13-lifx-async-8.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.lifx-async
- python314Packages.lifx-async
- ledfx
- tests.home-assistant-components.lifx
