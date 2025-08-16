From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orb: init at 0-unstable-2025-08-09
Date: Sat, 16 Aug 2025 07:07:42 +0000
Message-ID: <434150.c3193458000@nixpkgs.nixlore.dev>
In-Reply-To: <434150@nixpkgs.nixlore.dev>
References: <434150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434150#issuecomment-3193458000
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434150`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17005633041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434150-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2l8jbjwg0bkpqr5ql24qfc57s2f57cc-orb-0-unstable-2025-08-09
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434150-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/252sl8wln2qn67j53xclfg2np6vpimix-orb-0-unstable-2025-08-09
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434150-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cb8n0qia0a4vmhxdva8dsdag3rnny5a-orb-0-unstable-2025-08-09
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434150-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqi6307m2ngvpc6x7d0d49ba480458y6-orb-0-unstable-2025-08-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- orb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- orb

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orb
