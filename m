From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-cli: 2.18.8 -> 2.19.2
Date: Fri, 30 Oct 2026 15:38:34 +0000
Message-ID: <574982.c6526763960@nixpkgs.nixlore.dev>
In-Reply-To: <574982@nixpkgs.nixlore.dev>
References: <574982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574982#issuecomment-6526763960
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574982`
Commit: [`abf3eaac7f168c57e4d9b11fa652fe2c91fa4a8c`](https://github.com/NixOS/nixpkgs/commit/abf3eaac7f168c57e4d9b11fa652fe2c91fa4a8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abf3eaac7f168c57e4d9b11fa652fe2c91fa4a8c..pull/574982/head))
Merge: [`3e8b72b7917c2c02a0856251869eea04b5dde813`](https://github.com/NixOS/nixpkgs/commit/3e8b72b7917c2c02a0856251869eea04b5dde813)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41080351942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bqb0f6ry4a12hskkq15nc9c6c2qfdx9-livekit-cli-2.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi0vd95rlr7r1dwwa66vq77xcvl0n7hm-livekit-cli-2.19.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymijv6yz3j8l8v6w5cbr98w2hw7m4dxw-livekit-cli-2.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livekit-cli
