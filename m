From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nengo-gui: 0.4.9 -> 0.6.0
Date: Sat, 31 Oct 2026 02:31:05 +0000
Message-ID: <526618.c6537822659@nixpkgs.nixlore.dev>
In-Reply-To: <526618@nixpkgs.nixlore.dev>
References: <526618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526618#issuecomment-6537822659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 526618 --eval local`
Commit: [`28e92484ee914b3f0405c020c3f7bf9f69a4f354`](https://github.com/NixOS/nixpkgs/commit/28e92484ee914b3f0405c020c3f7bf9f69a4f354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28e92484ee914b3f0405c020c3f7bf9f69a4f354..pull/526618/head))
Merge: [`c2e8416dc55f01f6a10a2bfc5d55649d58d89c52`](https://github.com/NixOS/nixpkgs/commit/c2e8416dc55f01f6a10a2bfc5d55649d58d89c52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41157961832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax7xvxdsimxxxhjynrj17qr1612hspdr-python3.14-nengo-gui-0.6.0-dist \
  /nix/store/nypj7k0m1sa26d0nhw4763ddwjq8ziv4-python3.14-nengo-gui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71k800diq21vlvdb5gbm27iqf0xdhrci-python3.14-nengo-gui-0.6.0-dist \
  /nix/store/aydva0lk7r47bb6zj0nzky4ldqmg4z3b-python3.14-nengo-gui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hicqjbpppqfxlxaips7sg5rzgkcx27rd-python3.14-nengo-gui-0.6.0 \
  /nix/store/i9drlmwcfmsc5yskdbyzf4mq9z9ag7pq-python3.14-nengo-gui-0.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nengo-gui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nengo-gui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nengo-gui
