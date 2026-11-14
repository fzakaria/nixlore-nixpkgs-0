From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rura: 1.13.0 -> 1.14.0
Date: Sat, 14 Nov 2026 08:16:48 +0000
Message-ID: <587877.c6874409534@nixpkgs.nixlore.dev>
In-Reply-To: <587877@nixpkgs.nixlore.dev>
References: <587877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587877#issuecomment-6874409534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587877`
Commit: [`2a3628650a5ca3bfa01e18e50cf0585f645236e0`](https://github.com/NixOS/nixpkgs/commit/2a3628650a5ca3bfa01e18e50cf0585f645236e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a3628650a5ca3bfa01e18e50cf0585f645236e0..pull/587877/head))
Merge: [`81c59ad7adea1da5e4e490f311ecb08643ca5e7c`](https://github.com/NixOS/nixpkgs/commit/81c59ad7adea1da5e4e490f311ecb08643ca5e7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43574257425/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsf7g85g9crxb2clhk7xph0bdlwxnnrg-rura-1.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrmlw42xw1zd58j764rapns4jffgkla8-rura-1.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yskjbyj7h1fjjhxm4f7q4jblgvgnagm-rura-1.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rura

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rura

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rura
