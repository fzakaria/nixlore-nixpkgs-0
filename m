From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: 1.992 -> 1.1000
Date: Fri, 20 Nov 2026 23:46:18 +0000
Message-ID: <590267.c7053464517@nixpkgs.nixlore.dev>
In-Reply-To: <590267@nixpkgs.nixlore.dev>
References: <590267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590267#issuecomment-7053464517
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590267`
Commit: [`e6e1b8b5538a0bda909618b546cd0de15e64e8ec`](https://github.com/NixOS/nixpkgs/commit/e6e1b8b5538a0bda909618b546cd0de15e64e8ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6e1b8b5538a0bda909618b546cd0de15e64e8ec..pull/590267/head))
Merge: [`cfb27e27248a3c666a489568a4c76936ab6283ff`](https://github.com/NixOS/nixpkgs/commit/cfb27e27248a3c666a489568a4c76936ab6283ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44833326462/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dq4ksflhzzs77fs6sbf9xg6w37hd1qxl-kuna-1.1000
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2m4m0z825kpr9bryxdkyqjnrgf2aibgk-kuna-1.1000
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ysnqk3yql8v47qazrrydjfgfmhplznj-kuna-1.1000
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kuna
