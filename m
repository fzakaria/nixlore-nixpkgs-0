From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hmcl: build from source; refactor; 3.6.18 -> 3.7.6; enable on darwin
Date: Sat, 01 Nov 2025 11:41:23 +0000
Message-ID: <457286.c3476287458@nixpkgs.nixlore.dev>
In-Reply-To: <457286@nixpkgs.nixlore.dev>
References: <457286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457286#issuecomment-3476287458
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457286`
Commit: [`bbec9fe8690bdc63376b9f2ede6c611aab38e22f`](https://github.com/NixOS/nixpkgs/commit/bbec9fe8690bdc63376b9f2ede6c611aab38e22f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbec9fe8690bdc63376b9f2ede6c611aab38e22f..pull/457286/head))
Merge: [`348b1624f4cab9bf032fc659805a1a7e5429f013`](https://github.com/NixOS/nixpkgs/commit/348b1624f4cab9bf032fc659805a1a7e5429f013)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/18995926084

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457286-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/n116zhyvdh0dj0r4nl1xqvbwpbc9jq5d-hmcl-3.7.3 \
  /nix/store/hrc4mgi2fki33fzp2qig7asy8ib9cjmf-terracotta-0.3.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457286-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/yd8lz6abv3j0092ifrlzd7q0kdp93k51-hmcl-3.7.3 \
  /nix/store/vmdz8jrxd7dfd3zdznzqglky69y4wqj1-terracotta-0.3.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457286-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/2f5xiypa32q7ibwxhw2vf8mizs3hxmqm-hmcl-3.7.3 \
  /nix/store/7llh11aipvmxpy4hsv10ya3a25kz4g8q-terracotta-0.3.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457286-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/8ab1n3fn88h37rz6nc44fbsrvvf5c8qc-hmcl-3.7.3 \
  /nix/store/4hybw19sg3fz6ypywmcp4ac0bz6lzkni-terracotta-0.3.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hmcl
- terracotta

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hmcl
- terracotta

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- hmcl
- terracotta

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- hmcl
- terracotta
