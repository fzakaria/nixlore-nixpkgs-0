From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.26.1+174 -> 1.26.7+180
Date: Tue, 11 Aug 2026 03:35:43 +0000
Message-ID: <550970.c5248686220@nixpkgs.nixlore.dev>
In-Reply-To: <550970@nixpkgs.nixlore.dev>
References: <550970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550970#issuecomment-5248686220
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550970`
Commit: [`e7cbac9a963c5b6f7c5b323c84e7b064c254dbc7`](https://github.com/NixOS/nixpkgs/commit/e7cbac9a963c5b6f7c5b323c84e7b064c254dbc7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7cbac9a963c5b6f7c5b323c84e7b064c254dbc7..pull/550970/head))
Merge: [`8f3f14eb53f396343fc67baf88c821e3caa11faf`](https://github.com/NixOS/nixpkgs/commit/8f3f14eb53f396343fc67baf88c821e3caa11faf)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31455648298/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kdi16rvs2zhv2w6lxfh3crh6svxv49p5-mhabit-1.26.7+180 \
  /nix/store/d2lb12mnafzz73x8zv9r7l098m651rp4-mhabit-1.26.7+180-debug \
  /nix/store/rf9d196w6f3zqa4gz2b3r89pbin0dhjs-mhabit-1.26.7+180-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8dnm35gmf802f6snfga38w7yq0kvvx8-mhabit-1.26.7+180-pubcache \
  /nix/store/h21j7d4c6b8m0dsasp08zff01pigbhh7-mhabit-1.26.7+180 \
  /nix/store/vyblrcm0jfm87n8gmb71pyx8h3262va4-mhabit-1.26.7+180-debug
```
---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit
:white_check_mark: 1 package built:

- mhabit

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit
:white_check_mark: 1 package built:

- mhabit
