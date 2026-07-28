From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype: 0.55.5 -> 0.56.0
Date: Tue, 28 Jul 2026 08:20:27 +0000
Message-ID: <546209.c5101700847@nixpkgs.nixlore.dev>
In-Reply-To: <546209@nixpkgs.nixlore.dev>
References: <546209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546209#issuecomment-5101700847
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546209`
Commit: [`6e68f9495aa07ea8bee3f9f8d103fd86e969450e`](https://github.com/NixOS/nixpkgs/commit/6e68f9495aa07ea8bee3f9f8d103fd86e969450e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e68f9495aa07ea8bee3f9f8d103fd86e969450e..pull/546209/head))
Merge: [`cebea2090b86091a0f7a634fd65674614f1dd38b`](https://github.com/NixOS/nixpkgs/commit/cebea2090b86091a0f7a634fd65674614f1dd38b)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/30341362242/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6wi3zd27kll5mr8kvpy5ii999yxbq2zb-anytype-0.56.0 \
  /nix/store/d2c3sccb6mwh39kp8qyi4nnzppp0wmly-anytype-heart-0.50.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sg40b8x9pjjwyl18zhpfca15avr2gjwy-anytype-heart-0.50.17 \
  /nix/store/k8c8wbsi8wkm73k3m8557qf5s0hr3s7w-anytype-0.56.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
