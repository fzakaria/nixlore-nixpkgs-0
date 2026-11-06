From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ha-mcp: 9.0.0 -> 9.1.0
Date: Fri, 06 Nov 2026 16:40:15 +0000
Message-ID: <583835.c6690094026@nixpkgs.nixlore.dev>
In-Reply-To: <583835@nixpkgs.nixlore.dev>
References: <583835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583835#issuecomment-6690094026
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583835`
Commit: [`15127f298b32a2f291c0e9c998753ab86aa51108`](https://github.com/NixOS/nixpkgs/commit/15127f298b32a2f291c0e9c998753ab86aa51108) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15127f298b32a2f291c0e9c998753ab86aa51108..pull/583835/head))
Merge: [`4e0c6b540c207ed1d94eaa2097d6feef79dc805c`](https://github.com/NixOS/nixpkgs/commit/4e0c6b540c207ed1d94eaa2097d6feef79dc805c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42254025092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zb0bj5q152qw494ih6m7sjj60y9wa0nb-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/mwbg2vkrikivcji3ncc9p5rpvh70m7r2-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0 \
  /nix/store/k1zsa65hp1mcgcbzlzfcbbx2r0jfgp4s-python3.14-ha-mcp-9.1.0 \
  /nix/store/0k8lzaaz7qs1i4gh2ysmh0bzbgcc4rj9-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/5ff3jchams2wd1gk2lx5zz7gaj2phi0l-python3.14-ha-mcp-9.1.0 \
  /nix/store/9qdmji2xa90yvnc95nk23i1mq08zpnrx-python3.13-ha-mcp-9.1.0 \
  /nix/store/4566ji8bzylwpaa6xvv005kv572i85p6-python3.13-ha-mcp-9.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/p2z18hz2fbp17k4kz20l08lymk39r0rp-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/9yc7q78a091n07sd3bkwp57xnb2hmdpl-python3.13-ha-mcp-9.1.0 \
  /nix/store/5rsdnnkfyfxjq764fi7giq9ny5ppyx8j-python3.14-ha-mcp-9.1.0 \
  /nix/store/jb5216367fhwb1d07k6njs0v8c6r64pv-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/483csln1lbai1q0dn25hq84xz1qlwf8i-python3.13-ha-mcp-9.1.0-dist \
  /nix/store/n5v862pxs6cclrdna3vdj8a9nrn9ymhz-python3.14-ha-mcp-9.1.0 \
  /nix/store/rqv0b9452m83hz4s23d656kdcmyci5b8-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- python314Packages.ha-mcp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp
