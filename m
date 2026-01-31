From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Sat, 31 Jan 2026 12:17:20 +0000
Message-ID: <479590.c3828329619@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3828329619
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479590`
Commit: [`c162090b09c391b33aa9fe583661fb7399d71f39`](https://github.com/NixOS/nixpkgs/commit/c162090b09c391b33aa9fe583661fb7399d71f39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c162090b09c391b33aa9fe583661fb7399d71f39..pull/479590/head))
Merge: [`450c719c3a007d847527eda5029894d60de3b959`](https://github.com/NixOS/nixpkgs/commit/450c719c3a007d847527eda5029894d60de3b959)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21543972618

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/pkjy4kc9yq22arrhmgkamvapqciwc0bn-atuin-desktop-0.2.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/s10nbnbbldrp47gz20vi63mw8h3cvf1w-atuin-desktop-0.2.19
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

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `x86_64-darwin`

atuin-desktop
<pre>/nix/store/1f5l63h09c7ny3gn1mkxmhfrnl0h1bkj-tauri-hook/nix-support/setup-hook: line 110: syntax error near unexpected token `}&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `aarch64-darwin`

atuin-desktop
<pre>/nix/store/hb7a7mc8yhnrmada9qr7mxs9jic8jk48-tauri-hook/nix-support/setup-hook: line 110: syntax error near unexpected token `}&#x27;</pre>
