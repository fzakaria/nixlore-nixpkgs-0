From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mqtt-vacuum-camera: init at 2026.10.0
Date: Wed, 04 Nov 2026 01:50:20 +0000
Message-ID: <582498.c6620351716@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498#issuecomment-6620351716
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582498`
Commit: [`db52993a7dee26b903d449175d4c9ad03cd3593a`](https://github.com/NixOS/nixpkgs/commit/db52993a7dee26b903d449175d4c9ad03cd3593a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db52993a7dee26b903d449175d4c9ad03cd3593a..pull/582498/head))
Merge: [`36582e7938896a89f271d1d996a42824a03db1a2`](https://github.com/NixOS/nixpkgs/commit/36582e7938896a89f271d1d996a42824a03db1a2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41753025435/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/bwdki2424ag9pkddbiq41dfp9vlxh8gs-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
  /nix/store/anq48wwcnxfw5949lyyq5yhhrcmxz50k-python3.14-mvcrender-0.2.5 \
  /nix/store/l32iiipi253aylifq4lhk1hyxbisyq7a-python3.13-mvcrender-0.2.5 \
  /nix/store/spjkzasjwpzg2khjan60qqwj6sq1xjpb-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/mk3iv7gphqx3xn0mm2z87n4c1jwy50z0-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/0x46jl4b82029bfcbv0ck8r5ga3xw4yw-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/5bljv79b8c7q1k5s3saq0gyavfwbn0qs-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/mwsgv808wvf89m51zhrhacj40ym8m7yb-python3.14-mvcrender-0.2.5-dist \
  /nix/store/72p5mx48ysqldjxzc5zaql27vf6f2d94-python3.13-mvcrender-0.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2g8lwjwvgbksad9dbyvwa2dl9z079c9f-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/p6pyhnzw4vdlc4jd0a8a182y0sf61djs-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/b1h1abyqrmcqw30qqh6b81w4idb6azxb-python3.14-mvcrender-0.2.5 \
  /nix/store/7wwiiqm1vihnnivdv80zqa2wk3q5q1fc-python3.13-mvcrender-0.2.5-dist \
  /nix/store/xg6hgdh35kg9b9svq80d3r9y4q13baf8-python3.13-mvcrender-0.2.5 \
  /nix/store/w0npy63n5j7hccvgyvxsp3jzyyw517pp-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/kwac2w58nyyn7dr3m6gnz8kamscyry9i-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/wk6pr1272n2sykbww54cqf0awfz6i7cf-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
  /nix/store/02kz96vc1z0kb5zmbq23piwbjw05j2xg-python3.14-mvcrender-0.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/jabszx9qxp9wc7901sf1nay4jba5zw86-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/vbmpxypdxvkjq99pmvbp2nj24z7a812g-python3.13-mvcrender-0.2.5-dist \
  /nix/store/8jramxxzy678lljjw1iyznyiydzfi9fz-python3.14-mvcrender-0.2.5-dist \
  /nix/store/v6k8zs8s13xmwv0hcgwv497pp5pmn30k-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/g3n8gdz6v41ymgalw17h48c163v11cd6-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/4wm15lzmyhmdi7998awl3s8javs5f2j8-python3.14-mvcrender-0.2.5 \
  /nix/store/7bmgaf52w16wbnhimirxbbin7byixpd4-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/kpx5mrshkx776p2sws5fkqd1ixfrbri4-python3.13-mvcrender-0.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.mvcrender
- python314Packages.mvcrender
- python314Packages.valetudo-map-parser
- home-assistant-custom-components.mqtt-vacuum-camera
- python313Packages.valetudo-map-parser

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.mvcrender
- python314Packages.mvcrender
- python314Packages.valetudo-map-parser
- home-assistant-custom-components.mqtt-vacuum-camera
- python313Packages.valetudo-map-parser

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.mvcrender
- python313Packages.valetudo-map-parser
- python314Packages.mvcrender
- python314Packages.valetudo-map-parser
