From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ios-webkit-debug-proxy: 1.9.2 -> 1.9.3
Date: Fri, 20 Nov 2026 21:24:21 +0000
Message-ID: <590722.c7050974574@nixpkgs.nixlore.dev>
In-Reply-To: <590722@nixpkgs.nixlore.dev>
References: <590722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590722#issuecomment-7050974574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590722`
Commit: [`31e41369f4a72e320807f172e5e2282fe49c49a0`](https://github.com/NixOS/nixpkgs/commit/31e41369f4a72e320807f172e5e2282fe49c49a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31e41369f4a72e320807f172e5e2282fe49c49a0..pull/590722/head))
Merge: [`27c3beb0c8a9108641c0284b7a0300dba37ec9a6`](https://github.com/NixOS/nixpkgs/commit/27c3beb0c8a9108641c0284b7a0300dba37ec9a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44819332173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rskzrjnl77jv8dnc5xdn9cbqkps58nms-ios-webkit-debug-proxy-1.9.3-dev \
  /nix/store/mgd8bbwrpcldgw74hb18ha6hr04d4n91-ios-webkit-debug-proxy-1.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns8blhv0hwhwz98gp0n9p8f86c578klj-ios-webkit-debug-proxy-1.9.3-dev \
  /nix/store/qggfaqivqg0caxxwg3minr3jnzaah806-ios-webkit-debug-proxy-1.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/302r669n3sbpxzvwyqrdkdpv5lp4inkw-ios-webkit-debug-proxy-1.9.3-dev \
  /nix/store/b4n3jccy5zxyj3mb1x4qr582fzgw5sq0-ios-webkit-debug-proxy-1.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ios-webkit-debug-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ios-webkit-debug-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ios-webkit-debug-proxy
