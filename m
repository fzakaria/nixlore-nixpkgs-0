From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-tools: use postFixup
Date: Fri, 06 Nov 2026 14:52:46 +0000
Message-ID: <583957.c6687717824@nixpkgs.nixlore.dev>
In-Reply-To: <583957@nixpkgs.nixlore.dev>
References: <583957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583957#issuecomment-6687717824
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583957`
Commit: [`69e92d9b9615cf9ea4a103591ad71ff2d6b5079f`](https://github.com/NixOS/nixpkgs/commit/69e92d9b9615cf9ea4a103591ad71ff2d6b5079f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69e92d9b9615cf9ea4a103591ad71ff2d6b5079f..pull/583957/head))
Merge: [`39c0cae0a8391c3bf0e1b74fbada79c734a044ea`](https://github.com/NixOS/nixpkgs/commit/39c0cae0a8391c3bf0e1b74fbada79c734a044ea)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42221861078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/9wpl1fcb5bdbsl4zmvycbyj74rg68f4z-bespokesynth-1.3.0 \
  /nix/store/2ca9zdh86x1xd8lkaqw3lnfipr9n030x-bespokesynth-1.3.0 \
  /nix/store/f0j98qclvglib8gdrx1akn5ki0byh7kf-alsa-tools-1.2.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/xnm7vihribzl8z1m3bbczkywg0yx3wzb-alsa-tools-1.2.15 \
  /nix/store/1cp7qs4dlfxz39dxz40wizdcbq2235pb-bespokesynth-1.3.0 \
  /nix/store/0jl6xsps627pbfv8vli1v9fif1vm8xnf-bespokesynth-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- alsa-tools
- bespokesynth
- bespokesynth-with-vst2

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- alsa-tools
- bespokesynth
- bespokesynth-with-vst2
