From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.9.0 -> 1.10.0
Date: Thu, 26 Nov 2026 02:57:26 +0000
Message-ID: <593052.c7181267245@nixpkgs.nixlore.dev>
In-Reply-To: <593052@nixpkgs.nixlore.dev>
References: <593052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593052#issuecomment-7181267245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593052`
Commit: [`837cfb1374fcbbb162ed34480f3fa1cb4b3f6b8f`](https://github.com/NixOS/nixpkgs/commit/837cfb1374fcbbb162ed34480f3fa1cb4b3f6b8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/837cfb1374fcbbb162ed34480f3fa1cb4b3f6b8f..pull/593052/head))
Merge: [`d49884f465ff25c3071ccf827f1e6e7cf101dba9`](https://github.com/NixOS/nixpkgs/commit/d49884f465ff25c3071ccf827f1e6e7cf101dba9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45744305098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wx2wzllpyxfb5fklwvyhgw2cz4mgwig-sngrep-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0i3ii9qyqhn7w78g9bidqy86879i5dar-sngrep-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dc8psii7hw3wi0z1c3z9k72dy0vp50wh-sngrep-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sngrep
