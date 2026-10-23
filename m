From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalnodejs: 25.2.4 -> 25.6.5.1
Date: Fri, 23 Oct 2026 01:57:33 +0000
Message-ID: <559728.c6355544304@nixpkgs.nixlore.dev>
In-Reply-To: <559728@nixpkgs.nixlore.dev>
References: <559728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559728#issuecomment-6355544304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559728`
Commit: [`691876b0e5a9b8bbd046ee4a0771b866fa322687`](https://github.com/NixOS/nixpkgs/commit/691876b0e5a9b8bbd046ee4a0771b866fa322687) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/691876b0e5a9b8bbd046ee4a0771b866fa322687..pull/559728/head))
Merge: [`5944e5c945a9fce24453f70533dc1191dd162b8c`](https://github.com/NixOS/nixpkgs/commit/5944e5c945a9fce24453f70533dc1191dd162b8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886582248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svdi8qmjzfvicf93rywlx0jjyh46vcck-graalnodejs-25.4.4.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lqihqw084k507ggban3a03vvyfzismc-graalnodejs-25.4.4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalnodejs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalnodejs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- graalvmPackages.graalnodejs
