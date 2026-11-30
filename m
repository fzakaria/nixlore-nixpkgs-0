From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.9 -> 1.3.11
Date: Mon, 30 Nov 2026 06:39:52 +0000
Message-ID: <595398.c7270880286@nixpkgs.nixlore.dev>
In-Reply-To: <595398@nixpkgs.nixlore.dev>
References: <595398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595398#issuecomment-7270880286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595398`
Commit: [`aed43dc6a9db2b0f4e01d02067027c5dfe3cfaa8`](https://github.com/NixOS/nixpkgs/commit/aed43dc6a9db2b0f4e01d02067027c5dfe3cfaa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aed43dc6a9db2b0f4e01d02067027c5dfe3cfaa8..pull/595398/head))
Merge: [`302392b00ab80b7474e59078cc133fc26215c20b`](https://github.com/NixOS/nixpkgs/commit/302392b00ab80b7474e59078cc133fc26215c20b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46365162011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjam5ld8sd5q9cik8cg1yrkf8mxw1vvs-ssh-vault-1.3.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r78n2lsax0cycg1kgy1ilfyx7lp1y131-ssh-vault-1.3.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyydv8inlvdyw5xz79k1sh9yny6y9rwy-ssh-vault-1.3.11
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
