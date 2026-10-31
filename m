From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: 1.25.15 -> 1.25.20
Date: Sat, 31 Oct 2026 05:35:10 +0000
Message-ID: <535062.c6539622705@nixpkgs.nixlore.dev>
In-Reply-To: <535062@nixpkgs.nixlore.dev>
References: <535062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535062#issuecomment-6539622705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535062`
Commit: [`18dbbedfea5524b55a25232cdf088a8670b5da2f`](https://github.com/NixOS/nixpkgs/commit/18dbbedfea5524b55a25232cdf088a8670b5da2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18dbbedfea5524b55a25232cdf088a8670b5da2f..pull/535062/head))
Merge: [`bef0f710128c7b35c07d4d8f452b981e5d692dfe`](https://github.com/NixOS/nixpkgs/commit/bef0f710128c7b35c07d4d8f452b981e5d692dfe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172907798/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30rcbb9wmx2846fh43dqnvwwac8jwyhr-kaniko-1.25.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16p7mkbjgmkynv52hmh9w3fsz1c5dkhh-kaniko-1.25.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaniko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaniko
