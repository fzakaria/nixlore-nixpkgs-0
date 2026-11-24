From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.40.1 -> 0.40.2
Date: Tue, 24 Nov 2026 21:14:44 +0000
Message-ID: <592525.c7144671999@nixpkgs.nixlore.dev>
In-Reply-To: <592525@nixpkgs.nixlore.dev>
References: <592525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592525#issuecomment-7144671999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592525`
Commit: [`94f0fd9117c1772642fb8623e677de78845f43e5`](https://github.com/NixOS/nixpkgs/commit/94f0fd9117c1772642fb8623e677de78845f43e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94f0fd9117c1772642fb8623e677de78845f43e5..pull/592525/head))
Merge: [`9c6aaf034c9cbc9fcbe492971ebb3c47ff1ff110`](https://github.com/NixOS/nixpkgs/commit/9c6aaf034c9cbc9fcbe492971ebb3c47ff1ff110)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45486955189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqrliysvhb80zb0zhy5i1yaqz0l9qlvx-tanka-0.40.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c93zphjkhafnvvlywpryasv9r3pz5wph-tanka-0.40.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3q6baap5k1x0nj7xlipwj2kfqf8rqbw-tanka-0.40.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tanka
