From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jjui: 0.9.8 -> 0.9.9
Date: Mon, 12 Jan 2026 16:41:43 +0000
Message-ID: <479406.c3739477193@nixpkgs.nixlore.dev>
In-Reply-To: <479406@nixpkgs.nixlore.dev>
References: <479406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479406#issuecomment-3739477193
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479406`
Commit: [`fdc84df87f6d786241b7554e54626fdfdb6c08ca`](https://github.com/NixOS/nixpkgs/commit/fdc84df87f6d786241b7554e54626fdfdb6c08ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdc84df87f6d786241b7554e54626fdfdb6c08ca..pull/479406/head))
Merge: [`2569e72ffcde834183ed2d8486acb64336a2782d`](https://github.com/NixOS/nixpkgs/commit/2569e72ffcde834183ed2d8486acb64336a2782d)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20926358382

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479406-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sgc3iidx6vxii9jmj7n3r8dmcysasnj6-jjui-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479406-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1s5fqj5ccqkgv41y2bjyi0n5fqw6hqfc-jjui-0.9.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479406-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yvxq7byhdzdfwpbcblnlspmixy167biz-jjui-0.9.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479406-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3vz98ldcnlac14bg8w5hks3n1fz25dk7-jjui-0.9.9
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
