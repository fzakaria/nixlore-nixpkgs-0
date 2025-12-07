From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcurse: 4.8.1 -> 4.8.2
Date: Sun, 07 Dec 2025 22:15:56 +0000
Message-ID: <457746.c3623580810@nixpkgs.nixlore.dev>
In-Reply-To: <457746@nixpkgs.nixlore.dev>
References: <457746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457746#issuecomment-3623580810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457746`
Commit: [`007a15fd10f11e7c04fba1d0e542bdbf2ce6342c`](https://github.com/NixOS/nixpkgs/commit/007a15fd10f11e7c04fba1d0e542bdbf2ce6342c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/007a15fd10f11e7c04fba1d0e542bdbf2ce6342c..pull/457746/head))
Merge: [`00f080bab5d89f8176b7dc3f94963ea22dc4d81e`](https://github.com/NixOS/nixpkgs/commit/00f080bab5d89f8176b7dc3f94963ea22dc4d81e)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20011009516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457746-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/6v1fyhwahigk167jqzh2za59li9j6yf2-calcurse-4.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457746-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wrcmm9qgm5kcmmnzx9pa9mczxfaw6qyl-calcurse-4.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457746-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/0rd9ycbfrbk7n7d67cihvzmf505bmbp6-calcurse-4.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457746-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wy5i4fpjfrcjin62v5i0vb93kx2vgl0v-calcurse-4.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- calcurse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- calcurse

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- calcurse

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- calcurse
