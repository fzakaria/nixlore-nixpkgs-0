From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surelog: fix tcmalloc segfaulting on darwin
Date: Sun, 17 May 2026 08:22:20 +0000
Message-ID: <521190.c4469892426@nixpkgs.nixlore.dev>
In-Reply-To: <521190@nixpkgs.nixlore.dev>
References: <521190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521190#issuecomment-4469892426
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521190`
Commit: [`f4ee2a10de4cc3836798814a34d99373ebcb99df`](https://github.com/NixOS/nixpkgs/commit/f4ee2a10de4cc3836798814a34d99373ebcb99df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4ee2a10de4cc3836798814a34d99373ebcb99df..pull/521190/head))
Merge: [`20257019cb68878ab265e8840189bcc249d8981a`](https://github.com/NixOS/nixpkgs/commit/20257019cb68878ab265e8840189bcc249d8981a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25985490649

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521190-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0w05a87hrpbgmpm99v8krl39cj861d58-surelog-1.86
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521190-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pvbkij00pj4hh8ax1bc8jddq9p89a90w-surelog-1.86
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521190-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/32q9vi8znn2x28w025895slv8z765ps6-surelog-1.86
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521190-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j2jd1z9bbivh98xi1w656hrnx0d9b11f-surelog-1.86
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surelog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surelog

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- surelog

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- surelog
