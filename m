From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 5.49.0 -> 5.57.2
Date: Sun, 25 Oct 2026 14:59:34 +0000
Message-ID: <521902.c6399207937@nixpkgs.nixlore.dev>
In-Reply-To: <521902@nixpkgs.nixlore.dev>
References: <521902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521902#issuecomment-6399207937
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 521902`
Commit: [`7d6d09ead24062ca5c92fb6c2275a2b3c5eea087`](https://github.com/NixOS/nixpkgs/commit/7d6d09ead24062ca5c92fb6c2275a2b3c5eea087) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d6d09ead24062ca5c92fb6c2275a2b3c5eea087..pull/521902/head))
Merge: [`c44a37fed0014c3f4f163379e1d5728360a1ff2a`](https://github.com/NixOS/nixpkgs/commit/c44a37fed0014c3f4f163379e1d5728360a1ff2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40204280748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xavh9ng02gxv6f2xa4rps5iygr0ryjs9-ivpn-ui-3.16.1 \
  /nix/store/2ad4bp48vcp0v1mgwgjiy1zqc4dgsdjh-ivpn-service-3.16.1 \
  /nix/store/mprdyn4i870w56c4vg6dbnzsld7jr90b-v2raya-2.2.7.5 \
  /nix/store/6mr78c75skky9sk2h46zybapjq7ylnfh-v2ray-core-5.54.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7frgrfa6fgnfall05ppaa5a3zjqk2zy-ivpn-service-3.16.1 \
  /nix/store/92yz9vbwa8z4g300ns8ql36mnmra1z6s-v2raya-2.2.7.5 \
  /nix/store/kzlvhnkb5d1qyzbxl47m8njb7d2hw0zk-v2ray-core-5.54.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06r02cfaidyykr8ryw7nza59akdvipgx-v2ray-core-5.54.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- v2ray
- v2raya
- ivpn-service
- ivpn-ui

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- v2ray
- v2raya
- ivpn-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- v2ray
