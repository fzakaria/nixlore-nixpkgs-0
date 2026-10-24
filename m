From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: 3.0.4 -> 3.0.5
Date: Sat, 24 Oct 2026 23:19:24 +0000
Message-ID: <578314.c6390800028@nixpkgs.nixlore.dev>
In-Reply-To: <578314@nixpkgs.nixlore.dev>
References: <578314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578314#issuecomment-6390800028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578314`
Commit: [`0c27c22a1135ed974b23f6c0751efaa99c6f25ca`](https://github.com/NixOS/nixpkgs/commit/0c27c22a1135ed974b23f6c0751efaa99c6f25ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c27c22a1135ed974b23f6c0751efaa99c6f25ca..pull/578314/head))
Merge: [`a13f2c4597575b4f5c14cb15f0aa7951a8767eeb`](https://github.com/NixOS/nixpkgs/commit/a13f2c4597575b4f5c14cb15f0aa7951a8767eeb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140816032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk4479d8a8jy826hnlc3mxh9m9qlli0d-sherpa-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w441qb6zh9f2q0w82s0pccd6h8qw5gjr-sherpa-3.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7kijlw1kkaczhc779xwzmf629h72dbm-sherpa-3.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sherpa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sherpa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sherpa
