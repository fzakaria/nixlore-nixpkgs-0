From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jjui: 0.9.9 -> 0.9.10
Date: Sun, 18 Jan 2026 08:12:27 +0000
Message-ID: <481197.c3765042031@nixpkgs.nixlore.dev>
In-Reply-To: <481197@nixpkgs.nixlore.dev>
References: <481197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481197#issuecomment-3765042031
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481197`
Commit: [`ccd12fec3b95e5dd81142e4af6f37929f8fac10c`](https://github.com/NixOS/nixpkgs/commit/ccd12fec3b95e5dd81142e4af6f37929f8fac10c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccd12fec3b95e5dd81142e4af6f37929f8fac10c..pull/481197/head))
Merge: [`c90a3d2c9e6dc39497a5484b3ec5929611f13d68`](https://github.com/NixOS/nixpkgs/commit/c90a3d2c9e6dc39497a5484b3ec5929611f13d68)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21108373174

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481197-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/hqy8gkk9ishzvz54qhyphf015p5gp7cm-jjui-0.9.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481197-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lx3kihyci46hpxvdxcqs6cqs92k0r7mq-jjui-0.9.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481197-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/01rcjdpl869ab8aqsq8qw5xq7gcjaz7s-jjui-0.9.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481197-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/i7hz9q3lmphibbz9mrs7g4p4c7bgav1j-jjui-0.9.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
