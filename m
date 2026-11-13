From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga-cli: 0.8.2 -> 0.9.0
Date: Fri, 13 Nov 2026 08:15:04 +0000
Message-ID: <587264.c6847737742@nixpkgs.nixlore.dev>
In-Reply-To: <587264@nixpkgs.nixlore.dev>
References: <587264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587264#issuecomment-6847737742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587264`
Commit: [`875dd1e44d5825ddeb6b1a49ce298c0b437c983f`](https://github.com/NixOS/nixpkgs/commit/875dd1e44d5825ddeb6b1a49ce298c0b437c983f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/875dd1e44d5825ddeb6b1a49ce298c0b437c983f..pull/587264/head))
Merge: [`cb172ae5bc151c42e29d8738617e85806b5e736b`](https://github.com/NixOS/nixpkgs/commit/cb172ae5bc151c42e29d8738617e85806b5e736b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43390353724/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yrmw4nflkmc07arsm8ppz49a4wpd05q2-openfga-cli-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92va98kibrfvnlr5y0qj4p4829qbjsf0-openfga-cli-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openfga-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openfga-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openfga-cli
