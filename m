From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: 2.63.0 -> 2.64.0
Date: Fri, 30 Oct 2026 18:06:04 +0000
Message-ID: <568596.c6529985872@nixpkgs.nixlore.dev>
In-Reply-To: <568596@nixpkgs.nixlore.dev>
References: <568596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568596#issuecomment-6529985872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 568596`
Commit: [`08952ae110c07b6f2ffdedb92eb83103f3bd29f8`](https://github.com/NixOS/nixpkgs/commit/08952ae110c07b6f2ffdedb92eb83103f3bd29f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08952ae110c07b6f2ffdedb92eb83103f3bd29f8..pull/568596/head))
Merge: [`72b276f1c488661214f05564fa948b8d74a39884`](https://github.com/NixOS/nixpkgs/commit/72b276f1c488661214f05564fa948b8d74a39884)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41102369006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qmzzkykg71lwmhcirva9z371dx4jnf9-crc-2.64.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbk80c8abf2sah2qf7rk0b8c60s6qgsi-crc-2.64.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgdfgk6az9aix7is86yg6y6vbkhfsg99-crc-2.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crc
