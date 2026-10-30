From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asap: 8.0.0 -> 8.0.1, drop OPNA2608 from meta.maintainers
Date: Fri, 30 Oct 2026 08:45:29 +0000
Message-ID: <579647.c6518763352@nixpkgs.nixlore.dev>
In-Reply-To: <579647@nixpkgs.nixlore.dev>
References: <579647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579647#issuecomment-6518763352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579647`
Commit: [`023043d1b13b42e69899e9073e5cd4ffd6522ab3`](https://github.com/NixOS/nixpkgs/commit/023043d1b13b42e69899e9073e5cd4ffd6522ab3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/023043d1b13b42e69899e9073e5cd4ffd6522ab3..pull/579647/head))
Merge: [`3e97afdfef5fc26c65f4820fab459724a7899dac`](https://github.com/NixOS/nixpkgs/commit/3e97afdfef5fc26c65f4820fab459724a7899dac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41027743386/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7wjl0chzrzkaxg38npacwxwjpsafnlp-asap-8.0.1-dev \
  /nix/store/h7xxiz0vfy15jsdsxxbclcwwhwa8kjpc-asap-8.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5fafgjy3dg0m809mhcxdy2rcmscafay-asap-8.0.1 \
  /nix/store/qmiznd25pk406vyqirg51bj47hh348rz-asap-8.0.1-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df9i0mchwn32swfmzm6m1mjkr93njr5s-asap-8.0.1-dev \
  /nix/store/417zvvms9qk2js56m46jqdck5wb7lw80-asap-8.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- asap
