From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelly: 1.14.0 -> 2.1.0
Date: Mon, 19 Oct 2026 09:20:10 +0000
Message-ID: <575880.c6263898121@nixpkgs.nixlore.dev>
In-Reply-To: <575880@nixpkgs.nixlore.dev>
References: <575880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575880#issuecomment-6263898121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575880`
Commit: [`2a9a46c73f872bbfd071df084271a215afaf2e76`](https://github.com/NixOS/nixpkgs/commit/2a9a46c73f872bbfd071df084271a215afaf2e76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a9a46c73f872bbfd071df084271a215afaf2e76..pull/575880/head))
Merge: [`a0c9d71f5b1d3989cb058854e2078e3026d5f5dd`](https://github.com/NixOS/nixpkgs/commit/a0c9d71f5b1d3989cb058854e2078e3026d5f5dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39228261361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1y6ya9sa84x0ifqj699797n3xjm73b6-gelly-1.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dm7aj7hymr8inriqvk64d6ivhrm6zlqf-gelly-1.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gelly

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gelly

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
