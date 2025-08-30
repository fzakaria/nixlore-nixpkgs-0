From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.2 -> 0.9.3
Date: Sat, 30 Aug 2025 20:09:03 +0000
Message-ID: <438706.c3239515877@nixpkgs.nixlore.dev>
In-Reply-To: <438706@nixpkgs.nixlore.dev>
References: <438706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438706#issuecomment-3239515877
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438706`
Commit: [`f2849b3234c0e8bb90797cc78e1488922c698576`](https://github.com/NixOS/nixpkgs/commit/f2849b3234c0e8bb90797cc78e1488922c698576) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2849b3234c0e8bb90797cc78e1488922c698576..pull/438706/head))
Merge: [`82838d287b7414ebc746a5bd502b11de42057a23`](https://github.com/NixOS/nixpkgs/commit/82838d287b7414ebc746a5bd502b11de42057a23)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17347952082

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438706-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ng1fi4znyqx41ayv0mliwh8qp9pyzmb7-jjui-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438706-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lqih5n876x7gh6y1zxypszgrf0rd15h2-jjui-0.9.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438706-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ck36hzm90kgzjj28v0s6yl9r9alx50x4-jjui-0.9.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438706-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2py6gqpf3jh1j53wyzg58lx88d602j5w-jjui-0.9.3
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui
