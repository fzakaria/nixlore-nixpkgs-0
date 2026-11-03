From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalpy: 25.2.4 -> 25.6.5
Date: Tue, 03 Nov 2026 14:06:57 +0000
Message-ID: <558326.c6605935519@nixpkgs.nixlore.dev>
In-Reply-To: <558326@nixpkgs.nixlore.dev>
References: <558326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558326#issuecomment-6605935519
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 558326`
Commit: [`028b33c9949d453a9cccc83f74681ccc69588307`](https://github.com/NixOS/nixpkgs/commit/028b33c9949d453a9cccc83f74681ccc69588307) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/028b33c9949d453a9cccc83f74681ccc69588307..pull/558326/head))
Merge: [`d56a617656ca983c4094364d7c44c7dffeaa9771`](https://github.com/NixOS/nixpkgs/commit/d56a617656ca983c4094364d7c44c7dffeaa9771)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41644663804/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qh08f8y37bd7fydmg7wpfr6mk60dz07i-graalpy-25.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mxczrh24bxp4c1l42vrqcv24jb47yv5-graalpy-25.4.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3whbhfdx8m5arvqyigkyrp0ybdbn8fq8-graalpy-25.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy
