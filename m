From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfmigrate: 0.4.5 -> 0.4.6
Date: Fri, 30 Oct 2026 05:29:09 +0000
Message-ID: <580637.c6515736412@nixpkgs.nixlore.dev>
In-Reply-To: <580637@nixpkgs.nixlore.dev>
References: <580637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580637#issuecomment-6515736412
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580637`
Commit: [`685316257381862bc98533a4f88a634c91384375`](https://github.com/NixOS/nixpkgs/commit/685316257381862bc98533a4f88a634c91384375) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/685316257381862bc98533a4f88a634c91384375..pull/580637/head))
Merge: [`507f4b8e89143c0a927b32c3f2b368bfcba688fc`](https://github.com/NixOS/nixpkgs/commit/507f4b8e89143c0a927b32c3f2b368bfcba688fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007409409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cd8z4xm4n6mywv90isglai7rriylwc78-tfmigrate-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bha5nc6bc76z7zrm0ij18dk5qhkqr96-tfmigrate-0.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpnwlgzr34nrav9az0djl1lg50kv0qi3-tfmigrate-0.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tfmigrate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tfmigrate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tfmigrate
