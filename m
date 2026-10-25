From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signaturepdf: 1.9.2 -> 1.11.0
Date: Sun, 25 Oct 2026 00:19:37 +0000
Message-ID: <577254.c6391336721@nixpkgs.nixlore.dev>
In-Reply-To: <577254@nixpkgs.nixlore.dev>
References: <577254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577254#issuecomment-6391336721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577254`
Commit: [`8974d22639cc8392a38674f6c01898d841af4cfb`](https://github.com/NixOS/nixpkgs/commit/8974d22639cc8392a38674f6c01898d841af4cfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8974d22639cc8392a38674f6c01898d841af4cfb..pull/577254/head))
Merge: [`e43342fb6e056b703ffd169bd3e84b3f70f51b7a`](https://github.com/NixOS/nixpkgs/commit/e43342fb6e056b703ffd169bd3e84b3f70f51b7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145883301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b086j5xwiixrxvf798j2jysd069qhphn-signaturepdf-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sh7ajch8qgv8nls8dr83c6v47d96dcp-signaturepdf-1.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwsc07s7vq664s1fa1wgww86kfchqsym-signaturepdf-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- signaturepdf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- signaturepdf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- signaturepdf
