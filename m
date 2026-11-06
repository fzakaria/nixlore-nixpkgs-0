From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libplacebo: fix replace deprecation warning
Date: Fri, 06 Nov 2026 13:36:34 +0000
Message-ID: <583898.c6686108663@nixpkgs.nixlore.dev>
In-Reply-To: <583898@nixpkgs.nixlore.dev>
References: <583898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583898#issuecomment-6686108663
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583898 -p libplacebo -p libplacebo_5`
Commit: [`23c298425d5cb1a5efe0bcdc579571bf3b275aa2`](https://github.com/NixOS/nixpkgs/commit/23c298425d5cb1a5efe0bcdc579571bf3b275aa2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23c298425d5cb1a5efe0bcdc579571bf3b275aa2..pull/583898/head))
Merge: [`a18976487ea99357e59ead4f745412f8d403a581`](https://github.com/NixOS/nixpkgs/commit/a18976487ea99357e59ead4f745412f8d403a581)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42223829905/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/kwgvkk2iyki2cksy5gy270a1yxlsqw6k-libplacebo-7.387.0 \
  /nix/store/fyqp88ljz96j0kdf1dssl4jbnyjad93h-libplacebo-5.264.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/qj85mywyh56lgysh2srrdzjh99a36qv4-libplacebo-7.387.0 \
  /nix/store/yfcnrg14lmnnfqfzvfkw7153rk3hy8qw-libplacebo-5.264.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/1ix90sh8ki36wf1qksd0550bq8azll38-libplacebo-5.264.1 \
  /nix/store/81l404crxl3dff1nnch6q01gzm23mi6b-libplacebo-7.387.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libplacebo
- libplacebo_5

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libplacebo
- libplacebo_5

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libplacebo
- libplacebo_5
