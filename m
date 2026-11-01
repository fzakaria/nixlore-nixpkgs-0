From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jellyfin-mpv-shim: 3.1.0 -> 3.3.0, python3Packages.python-mpv-jsonipc: 1.4.0 -> 1.5.0
Date: Sun, 01 Nov 2026 22:39:53 +0000
Message-ID: <581026.c6564954635@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026#issuecomment-6564954635
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 581026`
Commit: [`f8aa4ccef371a034cf3b2f3c1200b9f4bd22f161`](https://github.com/NixOS/nixpkgs/commit/f8aa4ccef371a034cf3b2f3c1200b9f4bd22f161) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8aa4ccef371a034cf3b2f3c1200b9f4bd22f161..pull/581026/head))
Merge: [`115b26f24c1f9cf21ae1b1eb683331e5a33578e1`](https://github.com/NixOS/nixpkgs/commit/115b26f24c1f9cf21ae1b1eb683331e5a33578e1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41357923933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zxlsykf7srd4zx6mgibv5riyhzgn5gh5-python3.13-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/9588pl6i3p1qixv4n3i7awcx70nnfxq6-python3.14-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/a91qzl89ihyy93z3g9vdzar19xibr23b-plex-mpv-shim-1.11.0-unstable-2025-03-17-dist \
  /nix/store/0kfxq4j6mvfck10p7k18w6d37mkxjm5s-jellyfin-mpv-shim-3.3.0 \
  /nix/store/r0h358pabmg1jbqlfyln2w4fabc2kb46-python3.14-python-mpv-jsonipc-1.5.0 \
  /nix/store/344m13j0a2iqxrq20m2wxs82m9vq5kdx-jellyfin-mpv-shim-3.3.0-dist \
  /nix/store/fyzfh9xy9ah11ifv2r1imiv0vb79zzpf-plex-mpv-shim-1.11.0-unstable-2025-03-17 \
  /nix/store/dxz9230vr7hkzps6hq6ix5bc1x8kp0rf-python3.13-python-mpv-jsonipc-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/3bl6j1yrrf7yyijv0mhvlm3qcrrixg31-python3.14-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/7nc9pw0lh3c3hgwya5kj0pgzyspx3v95-python3.14-python-mpv-jsonipc-1.5.0 \
  /nix/store/y4lrd227mn6vn4c2lhk52dzp2bxzwdz5-python3.13-python-mpv-jsonipc-1.5.0 \
  /nix/store/ds211yc04l8p9iki39zanldcsch07vq1-python3.13-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/xypfclcskg24ah1px06r97ks1fxr9hcy-plex-mpv-shim-1.11.0-unstable-2025-03-17 \
  /nix/store/vfdik3bgzxdw5n30scgxas2dnwmbkzx3-jellyfin-mpv-shim-3.3.0 \
  /nix/store/8n92x9aqiaw80gqmya220w57d2z71j9a-plex-mpv-shim-1.11.0-unstable-2025-03-17-dist \
  /nix/store/1hpkgbp2i4xgjhpyvscxvhgl6mwys3vz-jellyfin-mpv-shim-3.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/186r3ys8cv9a0jbnqlw1wiyj3jvdjbba-python3.13-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/zdpkdkadyqk8rps33lk62a4bb0afwb3x-python3.14-python-mpv-jsonipc-1.5.0-dist \
  /nix/store/pp4w2gdavb8981mnxa0p5730rz608jdf-python3.13-python-mpv-jsonipc-1.5.0 \
  /nix/store/zz9q4809jrqz6j7grd7qnxx1ag9p3wv0-python3.14-python-mpv-jsonipc-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-mpv-jsonipc
- python314Packages.python-mpv-jsonipc
- plex-mpv-shim
- jellyfin-mpv-shim

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-mpv-jsonipc
- python314Packages.python-mpv-jsonipc
- plex-mpv-shim
- jellyfin-mpv-shim

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.python-mpv-jsonipc
- python314Packages.python-mpv-jsonipc
