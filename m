From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.5 -> 1.3.6
Date: Sun, 04 Oct 2026 04:15:17 +0000
Message-ID: <569650.c5976491484@nixpkgs.nixlore.dev>
In-Reply-To: <569650@nixpkgs.nixlore.dev>
References: <569650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569650#issuecomment-5976491484
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569650`
Commit: [`023560a61ae0192e5a58172058e19da43449fbdf`](https://github.com/NixOS/nixpkgs/commit/023560a61ae0192e5a58172058e19da43449fbdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/023560a61ae0192e5a58172058e19da43449fbdf..pull/569650/head))
Merge: [`1843ac1eed04ab3c0435df98243d578f17bdf2a6`](https://github.com/NixOS/nixpkgs/commit/1843ac1eed04ab3c0435df98243d578f17bdf2a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/37176009838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yss4wx3x44xvd5rxra7vcal1i3zasf9x-ssh-vault-1.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90k2zcszyvwd5y7fh6jnqhni6l9yy1lq-ssh-vault-1.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9r5d65vna7s5fbx8a1kcdj5vzq2gywq-ssh-vault-1.3.6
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
