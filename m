From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Wed, 18 Mar 2026 10:26:21 +0000
Message-ID: <487195.c4081368561@nixpkgs.nixlore.dev>
In-Reply-To: <487195@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#issuecomment-4081368561
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487195`
Commit: [`11ba0a3685bf88dea3ce38b9505d550392a5777a`](https://github.com/NixOS/nixpkgs/commit/11ba0a3685bf88dea3ce38b9505d550392a5777a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11ba0a3685bf88dea3ce38b9505d550392a5777a..pull/487195/head))
Merge: [`8e625052dd47186346bd000d48b70d6b0e85e276`](https://github.com/NixOS/nixpkgs/commit/8e625052dd47186346bd000d48b70d6b0e85e276)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23239884637

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487195-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cyrmcb7z33wczbwf6ws020pxpd37i9as-browser-sync-3.0.3 \
  /nix/store/qv3vw8w5hl11ij10gx22rypszwc2999a-nixpkgs-manual-26.05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487195-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/50c27xff0ghkjiqvqywvcx5zfx56wp24-browser-sync-3.0.3 \
  /nix/store/w6nhv7nnalll8n275wwlybglsl7ns4fm-nixpkgs-manual-26.05
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487195-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y6cl2wwvzz59zijdajmci3d2v80hl448-browser-sync-3.0.3 \
  /nix/store/f1dfxbww90764sbimc30xdjnkdn9qrrl-nixpkgs-manual-26.05
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487195-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cqjjybn5bpvm5y2lp1aaf9f8g78r9y8k-browser-sync-3.0.3 \
  /nix/store/hr1mzbg8xffd3mplk7h8avzv0c08hb9g-nixpkgs-manual-26.05
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- browser-sync
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- browser-sync
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- browser-sync
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- browser-sync
- nixpkgs-manual
