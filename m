From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: 1.4.13 -> 1.5.0
Date: Fri, 23 Oct 2026 12:34:00 +0000
Message-ID: <551484.c6364978079@nixpkgs.nixlore.dev>
In-Reply-To: <551484@nixpkgs.nixlore.dev>
References: <551484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551484#issuecomment-6364978079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551484`
Commit: [`1574640f75251c9a3a9851b86cbf74445a1b43d6`](https://github.com/NixOS/nixpkgs/commit/1574640f75251c9a3a9851b86cbf74445a1b43d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1574640f75251c9a3a9851b86cbf74445a1b43d6..pull/551484/head))
Merge: [`474cc1a12d0407ce5f2e41a546ea1f94d3d00b29`](https://github.com/NixOS/nixpkgs/commit/474cc1a12d0407ce5f2e41a546ea1f94d3d00b29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953789959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/annk500csbsnz2pvfwh8l3yprvrhni1s-spoofer-1.5.0 \
  /nix/store/w8vx1syzfz47rmawdn0g00lsn1a3vzis-spoofer-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6jdwzgfbwrq3a1w9b9ag3b749aa1iak-spoofer-1.5.0 \
  /nix/store/inpmp420m787vvj8xavqfiaabgl7i40c-spoofer-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- spoofer
- spoofer-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- spoofer
- spoofer-gui

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
