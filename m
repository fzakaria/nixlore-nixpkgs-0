From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.83.2 -> 0.84.1
Date: Tue, 17 Nov 2026 13:45:45 +0000
Message-ID: <589389.c6949841950@nixpkgs.nixlore.dev>
In-Reply-To: <589389@nixpkgs.nixlore.dev>
References: <589389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589389#issuecomment-6949841950
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589389`
Commit: [`c2846a9c9322f874bef5de9553f347cbff45cd64`](https://github.com/NixOS/nixpkgs/commit/c2846a9c9322f874bef5de9553f347cbff45cd64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2846a9c9322f874bef5de9553f347cbff45cd64..pull/589389/head))
Merge: [`6e314a1d56fa298b6d4de8931bb05b04d4154cb0`](https://github.com/NixOS/nixpkgs/commit/6e314a1d56fa298b6d4de8931bb05b04d4154cb0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44091900773/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/5mq39jjqfh515kp81rg5r4kdlf8dqss5-netbird-signal-0.83.1 \
  /nix/store/7y3kzh6ziizs1n9sjd6967sldwwf40b7-netbird-combined-0.83.1 \
  /nix/store/xk6hhq4mwknjf1lqqlq1dgx5dy2vbms6-netbird-management-0.83.1 \
  /nix/store/nixsxshsabzjgqg090dah7v2kpccldgl-netbird-relay-0.83.1 \
  /nix/store/swppfw1fpfgc7nxbbblfq4ql09k1ghhm-netbird-proxy-0.83.1 \
  /nix/store/7h9m2pvhqv92y81d32d9wr5yzzr756qj-netbird-upload-0.83.1 \
  /nix/store/k8vl29igycipbiidn61pblw0rwffkdlv-netbird-ui-0.83.1 \
  /nix/store/zs791zg9l7zqvf18na6aa1lwi1xa1qf3-netbird-client-0.83.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/95xw48yrkhkshz89fck43kz4p1k0wiy6-netbird-combined-0.83.1 \
  /nix/store/y6q88gwxkyrff08nriw7hvj064dgcxbz-netbird-relay-0.83.1 \
  /nix/store/j980h0mhfwbzgilnrkwax22ryfagawbl-netbird-upload-0.83.1 \
  /nix/store/5d5nqh8ycj6yjh484r5wign6xg9agjwi-netbird-client-0.83.1 \
  /nix/store/b7milyiysfaj0y6gdcjylcdbkmgpnwyp-netbird-proxy-0.83.1 \
  /nix/store/4dl3h2znjnw33j22d9a7z01kg3l7b8s5-netbird-management-0.83.1 \
  /nix/store/c3bczcdpnj57dxzi03m9widmph38pd7s-netbird-ui-0.83.1 \
  /nix/store/904j9cfjcsphqbs8hwlsa2pn1fn7700r-netbird-signal-0.83.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- netbird-combined
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird
- netbird-upload
- netbird-management
- netbird-ui

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-combined
- netbird-upload
- netbird
- netbird-ui
