From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.39.0 -> 0.41.1
Date: Sun, 15 Nov 2026 00:24:37 +0000
Message-ID: <588169.c6886547104@nixpkgs.nixlore.dev>
In-Reply-To: <588169@nixpkgs.nixlore.dev>
References: <588169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588169#issuecomment-6886547104
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588169`
Commit: [`e34047b2f226fe26e3f339901a21452e4f6e8753`](https://github.com/NixOS/nixpkgs/commit/e34047b2f226fe26e3f339901a21452e4f6e8753) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e34047b2f226fe26e3f339901a21452e4f6e8753..pull/588169/head))
Merge: [`60352e94f54090e5179f2e390bb55cf80ce60e46`](https://github.com/NixOS/nixpkgs/commit/60352e94f54090e5179f2e390bb55cf80ce60e46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655300586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f75f1app1q4wfwwajwx05bhzfc1s089f-cook-cli-0.41.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1163zynw89n8jkmmidid1ysfk45vcacw-cook-cli-0.41.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cook-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cook-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cook-cli
