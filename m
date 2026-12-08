From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mhcgnomes: 3.103.2 -> 3.103.4
Date: Tue, 08 Dec 2026 07:01:48 +0000
Message-ID: <598991.c7508995695@nixpkgs.nixlore.dev>
In-Reply-To: <598991@nixpkgs.nixlore.dev>
References: <598991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598991#issuecomment-7508995695
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598991`
Commit: [`c9fbe43d603b000bd0f6251c7d4d7f7cbbde4b05`](https://github.com/NixOS/nixpkgs/commit/c9fbe43d603b000bd0f6251c7d4d7f7cbbde4b05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9fbe43d603b000bd0f6251c7d4d7f7cbbde4b05..pull/598991/head))
Merge: [`e7797592c929415ed91cf1a619d9058a3d3e131b`](https://github.com/NixOS/nixpkgs/commit/e7797592c929415ed91cf1a619d9058a3d3e131b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48004313273/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxrkkvg5mdcchgws7kghmzjya4allfwb-python3.14-mhcgnomes-3.103.4-dist \
  /nix/store/l3017nqp70d6nm6lai0bigp7b1b7qijp-python3.13-mhcgnomes-3.103.4-dist \
  /nix/store/dsqa2a9gkn2wvdyydhcpxwfacbj24inl-python3.14-mhcgnomes-3.103.4 \
  /nix/store/ms2z27fhqcivmw5069bvsy5j0wdx12xx-python3.13-mhcgnomes-3.103.4
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mhcflurry
- python314Packages.mhcflurry

  :white_check_mark: 2 packages built:

- python313Packages.mhcgnomes
- python314Packages.mhcgnomes
