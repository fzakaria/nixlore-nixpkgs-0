From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: revert 0.9.9 -> 0.9.10
Date: Fri, 30 Jan 2026 17:03:35 +0000
Message-ID: <485399.c3824747799@nixpkgs.nixlore.dev>
In-Reply-To: <485399@nixpkgs.nixlore.dev>
References: <485399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485399#issuecomment-3824747799
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485399`
Commit: [`399d77d6990b69feb6e183427c432c515e386b41`](https://github.com/NixOS/nixpkgs/commit/399d77d6990b69feb6e183427c432c515e386b41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/399d77d6990b69feb6e183427c432c515e386b41..pull/485399/head))
Merge: [`0a8b2d3dfdba20c2478063fa6deec99593634699`](https://github.com/NixOS/nixpkgs/commit/0a8b2d3dfdba20c2478063fa6deec99593634699)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21523720875

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485399-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sgc3iidx6vxii9jmj7n3r8dmcysasnj6-jjui-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485399-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1s5fqj5ccqkgv41y2bjyi0n5fqw6hqfc-jjui-0.9.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485399-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yvxq7byhdzdfwpbcblnlspmixy167biz-jjui-0.9.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485399-aarch64-darwin \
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
