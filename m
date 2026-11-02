From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ha-mcp: 8.7.0 -> 9.0.0
Date: Mon, 02 Nov 2026 01:17:58 +0000
Message-ID: <582035.c6566778576@nixpkgs.nixlore.dev>
In-Reply-To: <582035@nixpkgs.nixlore.dev>
References: <582035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582035#issuecomment-6566778576
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582035`
Commit: [`8e413831c2e8cf958fde4313e3a72eb659ba3214`](https://github.com/NixOS/nixpkgs/commit/8e413831c2e8cf958fde4313e3a72eb659ba3214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e413831c2e8cf958fde4313e3a72eb659ba3214..pull/582035/head))
Merge: [`b079c7e0128ca4731f47efbca4faf177b688c4d3`](https://github.com/NixOS/nixpkgs/commit/b079c7e0128ca4731f47efbca4faf177b688c4d3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41371113417/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ywb2sfb0s0prdlz50417v4xw6zmgjpkp-python3.13-ha-mcp-9.0.0-dist \
  /nix/store/qwzyy2hzrsraddgv6mfcq8sc57k9fczs-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/982klnfl660gs1l4wjry67rlgcwbfjca-python3.14-ha-mcp-9.0.0 \
  /nix/store/d38wglvpc5pxfaqb89aih1rlmk6w9b3j-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/jkghv2q6v5xifnkjcglb4dlgh98amkzf-python3.13-ha-mcp-9.0.0 \
  /nix/store/ixmhh2m1p0d7z3p5mzq7wsyn6wb6mq1c-python3.14-ha-mcp-9.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/m1nzk54bv311v5n6p0nzwr3idq1mqjgs-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/z62zqqifvd7z0750mn46vpbv0lcrbb5g-python3.13-ha-mcp-9.0.0 \
  /nix/store/p91a4xn4fh3y5j9kj84pbwaiqhs63zw9-python3.14-ha-mcp-9.0.0 \
  /nix/store/1fcaf3k4111d7cfarx4svlr3rkxwvk7h-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/q1kv8rghsjykiixvy5lg7pd8czn0rn45-python3.13-ha-mcp-9.0.0-dist \
  /nix/store/qpygryi1mmmd6kkkbfz4ssj74m54l2q0-python3.14-ha-mcp-9.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/f0j68s2rnnpjahqkq75g82w9d63pp0bk-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/vwv2s11nr5wfppp5bwzglvpqi274ajr9-python3.14-ha-mcp-9.0.0 \
  /nix/store/njvzr6x94jrrn3mjlsr7jmpp34xn653z-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/mrdnpws7675sjlmy95y4r74j9c5kw70g-python3.14-ha-mcp-9.0.0 \
  /nix/store/8advp1h4rjhxy7xjnkavsbaah919n64l-python3.13-ha-mcp-9.0.0 \
  /nix/store/8064p2mhfmkp22322zvaw2g8c2l06wq3-python3.13-ha-mcp-9.0.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.ha_mcp_tools

  :white_check_mark: 3 packages built:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.ha_mcp_tools

  :white_check_mark: 3 packages built:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp
