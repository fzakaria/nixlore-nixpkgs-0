From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymssql: 2.3.13 -> 2.4.7
Date: Fri, 23 Oct 2026 03:06:08 +0000
Message-ID: <558941.c6356396360@nixpkgs.nixlore.dev>
In-Reply-To: <558941@nixpkgs.nixlore.dev>
References: <558941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558941#issuecomment-6356396360
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023030608.fSg18MDdrGNvxfkFb8Q7t4P-RoBSWYOKPielKJnjBcQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558941`
Commit: [`89ab8b37c77d01e91edecdd7646ebebc64fd579b`](https://github.com/NixOS/nixpkgs/commit/89ab8b37c77d01e91edecdd7646ebebc64fd579b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89ab8b37c77d01e91edecdd7646ebebc64fd579b..pull/558941/head))
Merge: [`978af9ae8d28952f6a1b7bde3c6bec84166ffa97`](https://github.com/NixOS/nixpkgs/commit/978af9ae8d28952f6a1b7bde3c6bec84166ffa97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892752193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k5iyc96fnvcsr4al866xxa57mi834ss8-python3.13-pymssql-2.4.4-dist \
  /nix/store/yh02smd3ni4ph78s2blgy6cafjbzif9h-python3.13-pymssql-2.4.4 \
  /nix/store/90qqpiskgy6yqv7z1f2qjc9z5bpxbssp-python3.14-pymssql-2.4.4-dist \
  /nix/store/cdjc426xxqw8fd8jfqxirwawjzxmvbck-python3.14-pymssql-2.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fycmdi0486h0yh8hrbf4lkz3brwja943-python3.14-pymssql-2.4.4 \
  /nix/store/pbmsx9bmnxli4v9aailkg6549h6pqnfi-python3.13-pymssql-2.4.4-dist \
  /nix/store/cczh18w7yq5vmjh5k0c7ianbwq2q0fyj-python3.14-pymssql-2.4.4-dist \
  /nix/store/7rl2xwf81mf5aidikh7h3d005dpdiabf-python3.13-pymssql-2.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pymssql
- python314Packages.pymssql

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pymssql
- python313Packages.pymssql

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pymssql
- python314Packages.pymssql
