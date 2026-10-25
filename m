From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsrx: 1.0.2 -> 1.0.3
Date: Sun, 25 Oct 2026 09:40:25 +0000
Message-ID: <578045.c6396061164@nixpkgs.nixlore.dev>
In-Reply-To: <578045@nixpkgs.nixlore.dev>
References: <578045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578045#issuecomment-6396061164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578045`
Commit: [`fa1723f7f16ef17c3f5b90bca9eda500b715ac7a`](https://github.com/NixOS/nixpkgs/commit/fa1723f7f16ef17c3f5b90bca9eda500b715ac7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa1723f7f16ef17c3f5b90bca9eda500b715ac7a..pull/578045/head))
Merge: [`4cba7f72a9a343bd17af7bd1e0ab7fd17976d341`](https://github.com/NixOS/nixpkgs/commit/4cba7f72a9a343bd17af7bd1e0ab7fd17976d341)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180952778/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pygrqs1p9qwaipscfvndprvvd208chp-fsrx-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yps63wcabsbasp1dg6fkpyg4dm8s4k50-fsrx-1.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a53p7rffdsppgg688m92k8azdirbgkg9-fsrx-1.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fsrx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fsrx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fsrx
