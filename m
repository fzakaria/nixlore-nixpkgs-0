From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] Revert "zellij: 0.43.1 -> 0.44.1"
Date: Thu, 23 Apr 2026 02:51:22 +0000
Message-ID: <512626.c4301416732@nixpkgs.nixlore.dev>
In-Reply-To: <512626@nixpkgs.nixlore.dev>
References: <512626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512626#issuecomment-4301416732
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512626`
Commit: [`67090792bbfe5e1ab76b485da692649cc2df1141`](https://github.com/NixOS/nixpkgs/commit/67090792bbfe5e1ab76b485da692649cc2df1141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67090792bbfe5e1ab76b485da692649cc2df1141..pull/512626/head))
Merge: [`0b81fdc525d97ead4eeb7605c43859cec0435ac8`](https://github.com/NixOS/nixpkgs/commit/0b81fdc525d97ead4eeb7605c43859cec0435ac8)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24813886099

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/j44vrr15yzljpkfz9qfbp2rv3p1z9a1f-zellij-0.43.1 \
  /nix/store/fgvk2anpl90s3zfzzqqksrv04hmc9h5a-zmate-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/f6p4xbdwrcypidnlnf8w4ri4pq0fq2gb-zellij-0.43.1 \
  /nix/store/fx5km21kg8y5axg85gbfv39k445148n6-zmate-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3vm13sfsxmca0bpjykb2h5gpnv6lr96r-zellij-0.43.1 \
  /nix/store/0sq2w5gihz8jhd3wpnffwwwga4pgy18y-zmate-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512626-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/kk3ibq50q4vymhw8kd3fwfild6ifbaxa-zellij-0.43.1 \
  /nix/store/99mrzgszwrn0pq5873x29mzzid9hgjdn-zmate-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zellij
- zmate

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zellij
- zmate

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- zellij
- zmate

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- zellij
- zmate
