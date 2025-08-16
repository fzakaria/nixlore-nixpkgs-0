From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-plumbing: init at 0.0.3
Date: Sat, 16 Aug 2025 13:03:22 +0000
Message-ID: <434177.c3193657909@nixpkgs.nixlore.dev>
In-Reply-To: <434177@nixpkgs.nixlore.dev>
References: <434177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434177#issuecomment-3193657909
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434177`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17008509795

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434177-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6az353sg33fxapd23z6n7h6rx7y02lp-cargo-plumbing-0.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434177-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld6cqaq05z1yinscqzypb49phb937w0n-cargo-plumbing-0.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434177-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wij36vicnr0ycs30yfmwdfrap014dk3-cargo-plumbing-0.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434177-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z66fznpw81p7zq9mvxyanf7ngxykc19x-cargo-plumbing-0.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-plumbing

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-plumbing

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-plumbing

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-plumbing
