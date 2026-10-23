From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31
Date: Fri, 23 Oct 2026 03:30:17 +0000
Message-ID: <558705.c6356692793@nixpkgs.nixlore.dev>
In-Reply-To: <558705@nixpkgs.nixlore.dev>
References: <558705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558705#issuecomment-6356692793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558705`
Commit: [`48f59ed603f3fd4382024db1d5316619db05685a`](https://github.com/NixOS/nixpkgs/commit/48f59ed603f3fd4382024db1d5316619db05685a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48f59ed603f3fd4382024db1d5316619db05685a..pull/558705/head))
Merge: [`78cddbd314d3e6a0aaf2f9de86a0dafd5de666d2`](https://github.com/NixOS/nixpkgs/commit/78cddbd314d3e6a0aaf2f9de86a0dafd5de666d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39894991519/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bj4h4681cji8c3hyjsii6jr4w1v1l9ja-ghidra-firmware-utils-2026.08.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkvdz67wwsyd52g2bf4miakra5mlg6iv-ghidra-firmware-utils-2026.08.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-firmware-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-firmware-utils

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghidra-extensions.ghidra-firmware-utils
