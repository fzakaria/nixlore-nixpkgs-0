From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scaleway: 2.13.0 -> 2.14.0
Date: Sat, 05 Dec 2026 14:46:04 +0000
Message-ID: <597905.c7439847615@nixpkgs.nixlore.dev>
In-Reply-To: <597905@nixpkgs.nixlore.dev>
References: <597905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597905#issuecomment-7439847615
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 597905`
Commit: [`7a119ece1aff91ccf1216b16d70f50ac8876c89f`](https://github.com/NixOS/nixpkgs/commit/7a119ece1aff91ccf1216b16d70f50ac8876c89f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a119ece1aff91ccf1216b16d70f50ac8876c89f..pull/597905/head))
Merge: [`84052799f45f2d744d9f35758280a9c78a34176f`](https://github.com/NixOS/nixpkgs/commit/84052799f45f2d744d9f35758280a9c78a34176f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47530206504/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9mz2rl2hndn8g1qxqs9s2kxp92mdsbs-python3.14-scaleway-2.14.0 \
  /nix/store/67p2146rnr7nk8ihpd1v6icjw99w0jwa-python3.14-scaleway-2.14.0-dist \
  /nix/store/4wyams0cm5s5y4537gc0s5ripz0lmf0y-python3.13-scaleway-2.14.0-dist \
  /nix/store/z89sn9x8q5qzva5xz1w1c0marklqkj18-prowler-5.53.0-dist \
  /nix/store/85prvf0yyzsk4mfvfpasjdkmrvr5qwil-prowler-5.53.0 \
  /nix/store/hxw39b4sjgwmvfsbgih174n7ijspiq02-python3.13-scaleway-2.14.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.scaleway
- python314Packages.scaleway
