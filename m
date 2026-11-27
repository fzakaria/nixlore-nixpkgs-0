From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-vault: 7.18.0 -> 7.19.3
Date: Fri, 27 Nov 2026 12:11:16 +0000
Message-ID: <594006.c7217941399@nixpkgs.nixlore.dev>
In-Reply-To: <594006@nixpkgs.nixlore.dev>
References: <594006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594006#issuecomment-7217941399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594006`
Commit: [`650d5c53adec6c0a62196c073d1c4921729d76af`](https://github.com/NixOS/nixpkgs/commit/650d5c53adec6c0a62196c073d1c4921729d76af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/650d5c53adec6c0a62196c073d1c4921729d76af..pull/594006/head))
Merge: [`492112a3122be5ed9bbfdee5124e32847a91f90a`](https://github.com/NixOS/nixpkgs/commit/492112a3122be5ed9bbfdee5124e32847a91f90a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45995244479/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ym741yqv5k21xzhrarqk0kvfhc9z14hj-aws-vault-7.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyp23s2i42zddvwyvyybc4firzyizici-aws-vault-7.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74g5w5kc15grk655n8rchdl429x9zn4j-aws-vault-7.19.1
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
