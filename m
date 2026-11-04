From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mqtt-vacuum-camera: init at 2026.10.0
Date: Wed, 04 Nov 2026 17:42:35 +0000
Message-ID: <582498.c6637684991@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498#issuecomment-6637684991
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 582498`
Commit: [`dde4c5f3f9a688ca5c4aafea28dff2bb271fb30e`](https://github.com/NixOS/nixpkgs/commit/dde4c5f3f9a688ca5c4aafea28dff2bb271fb30e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dde4c5f3f9a688ca5c4aafea28dff2bb271fb30e..pull/582498/head))
Merge: [`e27759904dc322707ece252631b305412ef9eb16`](https://github.com/NixOS/nixpkgs/commit/e27759904dc322707ece252631b305412ef9eb16)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41875974921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/0vdsdrglrd12idc66dpvzzypqd3r26h6-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
  /nix/store/0sw4724f3vqpwmsjk5mfj1psskwrna4j-python3.14-mvcrender-0.2.5 \
  /nix/store/12w2948gyar5i7kslpwzzpvw7m7zxvf0-python3.13-mvcrender-0.2.5 \
  /nix/store/bl125yfgddp5pj9bb1fdivr61d8l51jn-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/a9izng47c06z9xdnq703fj9qxdpb6c30-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/ar1scp31pg31dvnpi4ny616p9viy7ff5-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/hh15mdsq3wlc6flj47px48fmr2d4yq8n-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/zf3lihck40w4yz9j5mrd6h7vhdczgjh9-python3.14-mvcrender-0.2.5-dist \
  /nix/store/mk5mv941lpq3knv0xhkrdxgw3dh4rywp-python3.13-mvcrender-0.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/rdspqlld4vypas0v50dyrbr07k6s8apv-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/g6c780393c7c6a4chg5fn4ww0wjncxdc-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/gacw83lsyhj89in6rqqa12j6cjw5hh26-python3.14-mvcrender-0.2.5 \
  /nix/store/b6d1dnjkh65knj8r80446jnpizxsf0f1-python3.13-mvcrender-0.2.5-dist \
  /nix/store/9riz7hd8wgh28a71ib9idmrrijb3qgyi-python3.13-mvcrender-0.2.5 \
  /nix/store/ba7a730fcw025ndfhgdc3kffwaydydsq-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/xggm5dmml356yb9qwajgndjyw9r9rjm7-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/n3l4ynhmz96j81ndns2r8hb1irgag6as-python3.14-sca075-mqtt_vacuum_camera-2026.10.0 \
  /nix/store/gdbnwdrdddc9s6i71fr2h1bg4gm412c2-python3.14-mvcrender-0.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4s626nbfgr0i9fx6v53lsv7iblvkgffb-python3.14-valetudo-map-parser-0.3.5-dist \
  /nix/store/bqg2z7lbl8xxzl4dkr5fxi0jrslbi88d-python3.13-mvcrender-0.2.5-dist \
  /nix/store/92il3v109yfiip7i2chl8skhx98vnc41-python3.14-mvcrender-0.2.5-dist \
  /nix/store/4sc10bz2hwffz0xihpw0a33fcygsiq5m-python3.14-valetudo-map-parser-0.3.5 \
  /nix/store/4lpghvln9dad494qv85adx49q7vr0c0p-python3.13-valetudo-map-parser-0.3.5-dist \
  /nix/store/6gayiv7wlkys0aqmws9absq3zqza56wz-python3.14-mvcrender-0.2.5 \
  /nix/store/mms7zb7m641j2y4c99803a7rqr50vw75-python3.13-valetudo-map-parser-0.3.5 \
  /nix/store/5a32zabqqhl88sxd7pjywgc89h3ksym8-python3.13-mvcrender-0.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-custom-components.mqtt-vacuum-camera
- python314Packages.mvcrender
- python314Packages.valetudo-map-parser
- python313Packages.mvcrender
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
