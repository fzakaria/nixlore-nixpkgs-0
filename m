From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redo: 1.4 -> 1.5, minor refactor
Date: Thu, 04 Jun 2026 10:24:43 +0000
Message-ID: <527910.c4621262963@nixpkgs.nixlore.dev>
In-Reply-To: <527910@nixpkgs.nixlore.dev>
References: <527910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527910#issuecomment-4621262963
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527910`
Commit: [`fe4fdc82213f9b1b1525dd0507ebf16eb2034452`](https://github.com/NixOS/nixpkgs/commit/fe4fdc82213f9b1b1525dd0507ebf16eb2034452) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe4fdc82213f9b1b1525dd0507ebf16eb2034452..pull/527910/head))
Merge: [`4bc0a930ba0b3ef7729aac4166c4a91c1ee5eca6`](https://github.com/NixOS/nixpkgs/commit/4bc0a930ba0b3ef7729aac4166c4a91c1ee5eca6)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26945709551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527910-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/icfzqsliqsh15ai38y5j714rgv2p48mk-redo-1.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527910-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/qjh399cvazp06qk11nh5nqxra1py97qj-redo-1.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527910-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/l802s0whkv24rx0ygzsp774svpj5fbim-redo-1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- redo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- redo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- redo
