From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lark-cli: 1.0.88 -> 1.0.98; fix update script
Date: Thu, 22 Oct 2026 11:06:32 +0000
Message-ID: <577280.c6339228453@nixpkgs.nixlore.dev>
In-Reply-To: <577280@nixpkgs.nixlore.dev>
References: <577280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577280#issuecomment-6339228453
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 577280`
Commit: [`ba9827b0e37f985654acd8de852c4a9312c11a9c`](https://github.com/NixOS/nixpkgs/commit/ba9827b0e37f985654acd8de852c4a9312c11a9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba9827b0e37f985654acd8de852c4a9312c11a9c..pull/577280/head))
Merge: [`c9ba248bdc1cf4e16dd94da85233f55a39e2ff54`](https://github.com/NixOS/nixpkgs/commit/c9ba248bdc1cf4e16dd94da85233f55a39e2ff54)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/39767118771/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y74211yvsvnfhfzlvpzlqmc4carjfhn0-lark-cli-1.0.98
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/apsid3a097w118szi6x37m9jynafgssn-lark-cli-1.0.98
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yl6ffqzfngqlvm7nqxbz9kqh32rc1fdp-lark-cli-1.0.98
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lark-cli
