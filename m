From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: use structuredAttrs instead of passAsFile
Date: Tue, 10 Mar 2026 09:17:14 +0000
Message-ID: <498261.c4029834652@nixpkgs.nixlore.dev>
In-Reply-To: <498261@nixpkgs.nixlore.dev>
References: <498261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498261#issuecomment-4029834652
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498261`
Commit: [`badb2f1ad04ee4ac9430e3a1872626adb16ffdb6`](https://github.com/NixOS/nixpkgs/commit/badb2f1ad04ee4ac9430e3a1872626adb16ffdb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/badb2f1ad04ee4ac9430e3a1872626adb16ffdb6..pull/498261/head))
Merge: [`e3346c4c13fb94177b281b46f1767a96fbe73ded`](https://github.com/NixOS/nixpkgs/commit/e3346c4c13fb94177b281b46f1767a96fbe73ded)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22894005282

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498261-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/s881zlvqnknfzdbs9fcgamsx0z99fn9g-atuin-desktop-0.2.20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498261-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lxjww779jb3l222ix8w5fyqcbrzsqw5m-atuin-desktop-0.2.20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498261-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4d7fpw2s1kkx8pb44c3fzl1kwl1z1jxw-atuin-desktop-0.2.20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498261-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7b5knndnb7flpzin0qgivd45qsrfq6dj-atuin-desktop-0.2.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
