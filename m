From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: change 'format = "other"' to 'pyproject = false'
Date: Wed, 14 Jan 2026 21:53:03 +0000
Message-ID: <479880.c3751885146@nixpkgs.nixlore.dev>
In-Reply-To: <479880@nixpkgs.nixlore.dev>
References: <479880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479880#issuecomment-3751885146
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479880`
Commit: [`d9c920a2d96ed37a26880c9cd5de5814568aac1f`](https://github.com/NixOS/nixpkgs/commit/d9c920a2d96ed37a26880c9cd5de5814568aac1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9c920a2d96ed37a26880c9cd5de5814568aac1f..pull/479880/head))
Merge: [`fbee227de841bfea5ec667496000d6240ac0f07c`](https://github.com/NixOS/nixpkgs/commit/fbee227de841bfea5ec667496000d6240ac0f07c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21011067401

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zvw18j8dpknwzq7w0m0m01c6s5p5hgl5-vim-plugins-updater-0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9h72zsdbzd51ns2a94qj0d0y7jmyfjxx-vim-plugins-updater-0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479880-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j0qmdv05h1mwhsdchmq6c98s4a0v53sk-vim-plugins-updater-0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479880-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5qn8qs7bmgq83qp2caqvgdnpp2gywa49-vim-plugins-updater-0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vimPluginsUpdater

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vimPluginsUpdater

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vimPluginsUpdater

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vimPluginsUpdater
