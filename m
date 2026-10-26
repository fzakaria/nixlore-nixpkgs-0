From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssh-vault: 1.3.6 -> 1.3.9
Date: Mon, 26 Oct 2026 21:54:02 +0000
Message-ID: <579401.c6428239129@nixpkgs.nixlore.dev>
In-Reply-To: <579401@nixpkgs.nixlore.dev>
References: <579401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579401#issuecomment-6428239129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 579401`
Commit: [`7e31781b0399e1f0a0c80c878b45ad35f1609e06`](https://github.com/NixOS/nixpkgs/commit/7e31781b0399e1f0a0c80c878b45ad35f1609e06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e31781b0399e1f0a0c80c878b45ad35f1609e06..pull/579401/head))
Merge: [`f46b40a557eab3ff5b83480c49d5147afbac23d6`](https://github.com/NixOS/nixpkgs/commit/f46b40a557eab3ff5b83480c49d5147afbac23d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40406875654/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ppjs8yyiqfrz0qabkmrzx0gcqmwd639w-ssh-vault-1.3.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9nnns2vq7nxrgnvb5fk2jjl898skmgf-ssh-vault-1.3.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w6q86ygbf59kydhr6anvynw5qwbkbph-ssh-vault-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ssh-vault
