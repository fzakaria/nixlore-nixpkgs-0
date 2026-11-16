From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 15.1 -> 15.2
Date: Mon, 16 Nov 2026 22:42:15 +0000
Message-ID: <588996.c6931592502@nixpkgs.nixlore.dev>
In-Reply-To: <588996@nixpkgs.nixlore.dev>
References: <588996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588996#issuecomment-6931592502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588996`
Commit: [`7b93d099f315e41031e268e9ba8a39e0a4767104`](https://github.com/NixOS/nixpkgs/commit/7b93d099f315e41031e268e9ba8a39e0a4767104) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b93d099f315e41031e268e9ba8a39e0a4767104..pull/588996/head))
Merge: [`63f61782d0fe022b5d9b453b47a89dcfeb607b5d`](https://github.com/NixOS/nixpkgs/commit/63f61782d0fe022b5d9b453b47a89dcfeb607b5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43970562903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gvynj05sqkfb78dyfgdni0020mzs43s-snapraid-15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iss28nkf8p0508h7pbgk1rcd9r308wvk-snapraid-15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2lp2jp0jhhbv1sql3b7pgwv7vx9nlhx-snapraid-15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snapraid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snapraid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snapraid
