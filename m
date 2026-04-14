From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-tuwunel: 1.5.1 -> 1.6.0
Date: Tue, 14 Apr 2026 18:52:55 +0000
Message-ID: <510007.c4246364209@nixpkgs.nixlore.dev>
In-Reply-To: <510007@nixpkgs.nixlore.dev>
References: <510007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510007#issuecomment-4246364209
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510007`
Commit: [`607995a506a80871fc64a51574694622df8cf7dc`](https://github.com/NixOS/nixpkgs/commit/607995a506a80871fc64a51574694622df8cf7dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/607995a506a80871fc64a51574694622df8cf7dc..pull/510007/head))
Merge: [`ac4ea678543952598ce7914a27a732e15101220e`](https://github.com/NixOS/nixpkgs/commit/ac4ea678543952598ce7914a27a732e15101220e)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/24409602420

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/7z6zazzd3li8r12nibdbmijil95rphkr-matrix-tuwunel-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/9zi9hgkci0gbq8nizv6lwscyksfg3gvi-matrix-tuwunel-1.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510007-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/g7aa6l6cwizfpvzqyy9l0n63qiyrxfqm-matrix-tuwunel-1.6.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- matrix-tuwunel

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- matrix-tuwunel

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- matrix-tuwunel

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- matrix-tuwunel
