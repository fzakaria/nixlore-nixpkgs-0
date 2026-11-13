From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc-health-probe: 0.4.61 -> 0.4.62
Date: Fri, 13 Nov 2026 07:24:10 +0000
Message-ID: <587468.c6846858373@nixpkgs.nixlore.dev>
In-Reply-To: <587468@nixpkgs.nixlore.dev>
References: <587468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587468#issuecomment-6846858373
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587468`
Commit: [`8a2a76838374bbca44da0c69d640c3bcb3f993bb`](https://github.com/NixOS/nixpkgs/commit/8a2a76838374bbca44da0c69d640c3bcb3f993bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a2a76838374bbca44da0c69d640c3bcb3f993bb..pull/587468/head))
Merge: [`ad70ec512571c5f2325324972168afca91919ab4`](https://github.com/NixOS/nixpkgs/commit/ad70ec512571c5f2325324972168afca91919ab4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43384277082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxdnbip2phdwyy0bpa3g4v75ay00szgr-grpc-health-probe-0.4.62
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8nwjjg9fx0ajz9vfw58xw0zngx8zyppz-grpc-health-probe-0.4.62
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grpc-health-probe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grpc-health-probe

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- grpc-health-probe
