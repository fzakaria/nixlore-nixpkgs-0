From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xonsh: 0.24.2 -> 0.25.0
Date: Sat, 31 Oct 2026 14:08:12 +0000
Message-ID: <580562.c6544450890@nixpkgs.nixlore.dev>
In-Reply-To: <580562@nixpkgs.nixlore.dev>
References: <580562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580562#issuecomment-6544450890
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580562`
Commit: [`4d191f1cd06ff320b5ead1aa1a54a06289f9d98e`](https://github.com/NixOS/nixpkgs/commit/4d191f1cd06ff320b5ead1aa1a54a06289f9d98e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d191f1cd06ff320b5ead1aa1a54a06289f9d98e..pull/580562/head))
Merge: [`00cfed76e9a93bc4f1d9d1e95285991789d60e3c`](https://github.com/NixOS/nixpkgs/commit/00cfed76e9a93bc4f1d9d1e95285991789d60e3c)

Triggered by @SamLukeYes (12882091)
Logs: https://github.com/SamLukeYes/nixpkgs-review-gha/actions/runs/41203501610/attempts/2

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/6846bqykplnyn6l7c68dk8ch0hm4nzyh-python3.13-xonsh-0.25.0-dist \
  /nix/store/nhg7lxww2vnqfxpn7rn996zi12a57rqg-python3.14-xonsh-0.25.0 \
  /nix/store/px5f12i9j1cqpilpivbm42m2igcy46ma-xonsh-0.25.0 \
  /nix/store/x226x63n43a7yspx3gck0hzv3qxw32cw-python3.14-xonsh-0.25.0-dist \
  /nix/store/dy2c0f0hgf1xr0jn0ksymim46hq9v2mh-python3.13-xonsh-0.25.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
