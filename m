From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rqbit: use system aws-lc, update
Date: Mon, 09 Nov 2026 01:04:06 +0000
Message-ID: <585197.c6729777338@nixpkgs.nixlore.dev>
In-Reply-To: <585197@nixpkgs.nixlore.dev>
References: <585197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585197#issuecomment-6729777338
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 585197`
Commit: [`4b1494c336b16a3daeb638fa2b4da1ec72ce7ee2`](https://github.com/NixOS/nixpkgs/commit/4b1494c336b16a3daeb638fa2b4da1ec72ce7ee2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b1494c336b16a3daeb638fa2b4da1ec72ce7ee2..pull/585197/head))
Merge: [`ef0d7f5f65b8e9b6790c8af967a8bf1cb4c7aa82`](https://github.com/NixOS/nixpkgs/commit/ef0d7f5f65b8e9b6790c8af967a8bf1cb4c7aa82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42541197741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa3d27rvzns7hj3hla70sahjvx0zidi0-rqbit-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rn3zs8dznfd2m88y5d1nlyz2a26gnbd-rqbit-9.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2zzy391cxkpxk1s8lz93lz32yqpvcz0-rqbit-9.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rqbit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rqbit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rqbit
