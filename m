From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sockseek: 3.0.6 -> 3.1.0
Date: Sat, 21 Nov 2026 01:44:31 +0000
Message-ID: <590290.c7055355042@nixpkgs.nixlore.dev>
In-Reply-To: <590290@nixpkgs.nixlore.dev>
References: <590290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590290#issuecomment-7055355042
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590290`
Commit: [`1ace81803fbcf14269fb169cba85ab91545dde13`](https://github.com/NixOS/nixpkgs/commit/1ace81803fbcf14269fb169cba85ab91545dde13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ace81803fbcf14269fb169cba85ab91545dde13..pull/590290/head))
Merge: [`f976b0c435048429d759c91a283875b38b90e68c`](https://github.com/NixOS/nixpkgs/commit/f976b0c435048429d759c91a283875b38b90e68c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44831974050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpj0k65aqagy003066fmz7i2sfi2kbln-sockseek-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0g35g6vsh71n2jh40bma7shayiq3gzbi-sockseek-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sockseek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sockseek

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sockseek
