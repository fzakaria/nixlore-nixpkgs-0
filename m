From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 4.1.1 -> 4.2.0
Date: Sun, 07 Dec 2025 23:08:52 +0000
Message-ID: <457466.c3623718132@nixpkgs.nixlore.dev>
In-Reply-To: <457466@nixpkgs.nixlore.dev>
References: <457466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457466#issuecomment-3623718132
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457466`
Commit: [`6c3a9bdefba22a9035b0bf2acdf376cef28159e1`](https://github.com/NixOS/nixpkgs/commit/6c3a9bdefba22a9035b0bf2acdf376cef28159e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c3a9bdefba22a9035b0bf2acdf376cef28159e1..pull/457466/head))
Merge: [`759ce16c66c5f66411e2494bce287e121110b43b`](https://github.com/NixOS/nixpkgs/commit/759ce16c66c5f66411e2494bce287e121110b43b)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20011516653

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457466-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/zq45p4piyw0plfnyf179bj4kzdciyx70-fluent-bit-4.2.0 \
  /nix/store/ddyxfk6c3clnjv1a9v3g10jhjxxflfxl-fluent-bit-4.2.0-dev
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457466-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/gk95licpxvpqn36rmk425a1xacl959xh-fluent-bit-4.2.0 \
  /nix/store/smvsmy2z2cks090kpla9jlrd3l6hw8kk-fluent-bit-4.2.0-dev
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457466-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/rh89sx4vcrgzf6rd26h869v40gjlvxfc-fluent-bit-4.2.0 \
  /nix/store/2lp7rc264kg0d2y4vz92sckghwy6i6hq-fluent-bit-4.2.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457466-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/dfmjq2jjfnlrd7hv51a4crmq0wdp5p64-fluent-bit-4.2.0 \
  /nix/store/sslf7shypx8bwinxh296wd5pchxnn5k7-fluent-bit-4.2.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fluent-bit
- fluent-bit.dev

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fluent-bit
- fluent-bit.dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fluent-bit
- fluent-bit.dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fluent-bit
- fluent-bit.dev
