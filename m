From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-vault: 7.16.2 -> 7.17.5
Date: Sun, 25 Oct 2026 10:33:33 +0000
Message-ID: <577427.c6396554030@nixpkgs.nixlore.dev>
In-Reply-To: <577427@nixpkgs.nixlore.dev>
References: <577427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577427#issuecomment-6396554030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577427`
Commit: [`ce1505be6e461374295dc6ad47a9255cf4740331`](https://github.com/NixOS/nixpkgs/commit/ce1505be6e461374295dc6ad47a9255cf4740331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce1505be6e461374295dc6ad47a9255cf4740331..pull/577427/head))
Merge: [`ee4f6831679004bd9aae81b688e64a4428888fc4`](https://github.com/NixOS/nixpkgs/commit/ee4f6831679004bd9aae81b688e64a4428888fc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40184863360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr16wr6arm6l6rjc1ypqcc4ycpcrfipd-aws-vault-7.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1cd4w2rpammm5fbi28hhpd9mfvs2hsbg-aws-vault-7.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92cvniv5gxmsmjvy177xasnyqskxjpjl-aws-vault-7.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-vault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aws-vault
