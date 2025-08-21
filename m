From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.1 -> 0.9.2
Date: Thu, 21 Aug 2025 15:36:58 +0000
Message-ID: <435584.c3211134394@nixpkgs.nixlore.dev>
In-Reply-To: <435584@nixpkgs.nixlore.dev>
References: <435584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435584#issuecomment-3211134394
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435584`
Commit: [`197757abe880654f623df25c567468582a6d97ea`](https://github.com/NixOS/nixpkgs/commit/197757abe880654f623df25c567468582a6d97ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/197757abe880654f623df25c567468582a6d97ea..pull/435584/head))
Merge: [`04848a32956011bf5d327d55397a0d7a7e300b99`](https://github.com/NixOS/nixpkgs/commit/04848a32956011bf5d327d55397a0d7a7e300b99)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17131509899

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435584-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yxfwdvmfmxhf202gmb0dazcvl5aq1pv7-jjui-0.9.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435584-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ysyaf6h9ivh7hn7h2b13vvnwfkwpmsv5-jjui-0.9.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435584-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/37immykcaagwdmwnc5ikiyv3rdfy3xck-jjui-0.9.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435584-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mpk11qjx0yjvahh13bn0zr03rsa5pwy1-jjui-0.9.2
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
