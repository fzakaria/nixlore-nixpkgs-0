From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hullcaster: 0.2.0 -> 0.3.0
Date: Sun, 10 May 2026 12:40:25 +0000
Message-ID: <518681.c4415307226@nixpkgs.nixlore.dev>
In-Reply-To: <518681@nixpkgs.nixlore.dev>
References: <518681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518681#issuecomment-4415307226
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518681`
Commit: [`22e73ceb2bd340a745ab156ce820a4cbd634eb43`](https://github.com/NixOS/nixpkgs/commit/22e73ceb2bd340a745ab156ce820a4cbd634eb43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22e73ceb2bd340a745ab156ce820a4cbd634eb43..pull/518681/head))
Merge: [`e5f9e8aabac87e1e1f6e3215784e9b9887f7e0c6`](https://github.com/NixOS/nixpkgs/commit/e5f9e8aabac87e1e1f6e3215784e9b9887f7e0c6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25628731301

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518681-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v495n4426abzgyrf25d8fh5bhs8ak0w7-hullcaster-0.3.0 \
  /nix/store/kn754dszkgxv5pm1ylz7cyzyisy91qxi-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518681-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k0rid4qq5jhhcbhyyrky085ah7qa8qhb-hullcaster-0.3.0 \
  /nix/store/8wz50r1fql4i6d25jnchivadxszjfsba-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518681-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m5d81s4yl03yh665crnnacszqkxlagyc-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518681-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r7k474qbl329i6nq083qrfql2129hz8q-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hullcaster
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hullcaster
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
