From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-metrics-server: 0.6.4 -> 0.9.1
Date: Fri, 30 Oct 2026 22:18:15 +0000
Message-ID: <541472.c6534684242@nixpkgs.nixlore.dev>
In-Reply-To: <541472@nixpkgs.nixlore.dev>
References: <541472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541472#issuecomment-6534684242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 541472`
Commit: [`94f91c6050faf5fc84efc2dfcb5d2e5240846651`](https://github.com/NixOS/nixpkgs/commit/94f91c6050faf5fc84efc2dfcb5d2e5240846651) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94f91c6050faf5fc84efc2dfcb5d2e5240846651..pull/541472/head))
Merge: [`ad8216050a81090617e834307e0be71d6f1fbcc0`](https://github.com/NixOS/nixpkgs/commit/ad8216050a81090617e834307e0be71d6f1fbcc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41136050588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s3bf66j2p9r29sg8fi3fbaff10qghzm-kubernetes-metrics-server-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1w18ps3ajbaqf20n376dvmbmnmxaxbi0-kubernetes-metrics-server-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-metrics-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-metrics-server

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubernetes-metrics-server
