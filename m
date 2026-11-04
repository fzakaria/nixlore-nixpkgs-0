From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mqtt-vacuum-camera: init at 2026.10.0
Date: Wed, 04 Nov 2026 16:47:49 +0000
Message-ID: <582498.c6636466156@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498#issuecomment-6636466156
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 582498`
Commit: [`377cd4492bafdc99d3485820f03eee3cf10a8c3e`](https://github.com/NixOS/nixpkgs/commit/377cd4492bafdc99d3485820f03eee3cf10a8c3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/377cd4492bafdc99d3485820f03eee3cf10a8c3e..pull/582498/head))
Merge: [`70f08e50cbef881d1f7bb87458eac71d79b816a8`](https://github.com/NixOS/nixpkgs/commit/70f08e50cbef881d1f7bb87458eac71d79b816a8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41869187419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/xvywh9paw7afjii3vmlvdrp2h0fqsmv1-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
  /nix/store/anq48wwcnxfw5949lyyq5yhhrcmxz50k-python3.14-mvcrender-0.2.5 \
  /nix/store/l32iiipi253aylifq4lhk1hyxbisyq7a-python3.13-mvcrender-0.2.5 \
  /nix/store/r6qnr4j11y7c1pqr7kfday1xn8929f1z-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/dlpjcn2mlcr67fhdlq0gpnhqdjiwzhxd-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/yc2si31nnj6naapm9jwqhfxidqsdi1wd-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/gy64f3jzhlpvx6l28a5931s6v2qbblgk-python3.13-valetudo-map-parser-0.3.5-dist \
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
  /nix/store/8y89s706nwjs8jbdjq1jqi77038zj0xl-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/lfakgsxdvwq3xa54irqxkywdd2jjihq1-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/b1h1abyqrmcqw30qqh6b81w4idb6azxb-python3.14-mvcrender-0.2.5 \
  /nix/store/7wwiiqm1vihnnivdv80zqa2wk3q5q1fc-python3.13-mvcrender-0.2.5-dist \
  /nix/store/xg6hgdh35kg9b9svq80d3r9y4q13baf8-python3.13-mvcrender-0.2.5 \
  /nix/store/9brvz401zxddx9adgkzchs4fh7zf1h34-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/7vmbvs4ic0shpa2b2dm27s19wb7rhs15-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/apya367b4jmrd6n0sfap4jin10lfy1vc-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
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
  /nix/store/dzzlfwd2gl825wswkzvfqjnka4zqgvs4-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/vbmpxypdxvkjq99pmvbp2nj24z7a812g-python3.13-mvcrender-0.2.5-dist \
  /nix/store/8jramxxzy678lljjw1iyznyiydzfi9fz-python3.14-mvcrender-0.2.5-dist \
  /nix/store/4d9axsbilsj0xlh7igg1jagkd7hhax7j-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/r3ll997wkpnjcj9wckkn37hi9wnqn15m-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/4wm15lzmyhmdi7998awl3s8javs5f2j8-python3.14-mvcrender-0.2.5 \
  /nix/store/h8ml2sc92j68ncaz12g0j6a1jx0x9yd3-python3.13-valetudo-map-parser-0.3.5 \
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
