From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupp: init at 0-unstable-2026-07-17
Date: Sun, 18 Jan 2026 22:58:09 +0000
Message-ID: <481453.c3765841981@nixpkgs.nixlore.dev>
In-Reply-To: <481453@nixpkgs.nixlore.dev>
References: <481453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481453#issuecomment-3765841981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481453`
Commit: [`24391ad1821892fee4530a41b13812c90c8fe9f1`](https://github.com/NixOS/nixpkgs/commit/24391ad1821892fee4530a41b13812c90c8fe9f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24391ad1821892fee4530a41b13812c90c8fe9f1..pull/481453/head))
Merge: [`6e241fd0945b9c52f8aa8ecb07c45d76a29aa23c`](https://github.com/NixOS/nixpkgs/commit/6e241fd0945b9c52f8aa8ecb07c45d76a29aa23c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21119884538

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481453-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h522x863wl2fc71zk8379b29sf8180wh-cupp-0-unstable-2025-12-26
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481453-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1nl2kmmkpgn67nkm2r8yjfkhil6gc07-cupp-0-unstable-2025-12-26
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481453-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsv0ilyvr5v6qvzhdm4k8bzpqdkdwy0r-cupp-0-unstable-2025-12-26
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481453-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3z9pbillr10m1d3rrax3zhkdbd20nxqb-cupp-0-unstable-2025-12-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cupp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cupp

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cupp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cupp
