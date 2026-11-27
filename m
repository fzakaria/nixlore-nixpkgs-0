From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.75.0 -> 1.75.1
Date: Fri, 27 Nov 2026 05:20:39 +0000
Message-ID: <593598.c7210555458@nixpkgs.nixlore.dev>
In-Reply-To: <593598@nixpkgs.nixlore.dev>
References: <593598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593598#issuecomment-7210555458
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593598`
Commit: [`dc00540a789c34d973b72118562c6dc5b6e07b70`](https://github.com/NixOS/nixpkgs/commit/dc00540a789c34d973b72118562c6dc5b6e07b70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc00540a789c34d973b72118562c6dc5b6e07b70..pull/593598/head))
Merge: [`159b72efa967e1351c6fa20330e7cb4b00c34d63`](https://github.com/NixOS/nixpkgs/commit/159b72efa967e1351c6fa20330e7cb4b00c34d63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944107835/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knjba4rjj2r2yq24ima4wzsh06cpl0n2-smithy-cli-1.75.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0b39d976mj5nmy0yspmvxgiq21cgc95-smithy-cli-1.75.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kfgwpl2fjpcig693v7crz3j6gpc9w1m-smithy-cli-1.75.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smithy-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smithy-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- smithy-cli
