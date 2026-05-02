From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugm: 1.8.0 -> 1.9.0
Date: Sat, 02 May 2026 05:17:46 +0000
Message-ID: <515749.c4363033657@nixpkgs.nixlore.dev>
In-Reply-To: <515749@nixpkgs.nixlore.dev>
References: <515749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515749#issuecomment-4363033657
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515749`
Commit: [`c4ba4d4e8629cb1749cbf8e5aebaf2fbf7fb3a3a`](https://github.com/NixOS/nixpkgs/commit/c4ba4d4e8629cb1749cbf8e5aebaf2fbf7fb3a3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4ba4d4e8629cb1749cbf8e5aebaf2fbf7fb3a3a..pull/515749/head))
Merge: [`859c9776e7b1c8574140ddc789c1d3df7b109e5e`](https://github.com/NixOS/nixpkgs/commit/859c9776e7b1c8574140ddc789c1d3df7b109e5e)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25244507067

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515749-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yf1rnswzmj3qprpip01fvdjxk2ahqffh-ugm-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515749-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iwq2ydmsivy8nd05ymsp8by62cgjzcbq-ugm-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ugm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ugm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
