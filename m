From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.18.0-1 -> 1.19.0-3
Date: Thu, 22 Oct 2026 08:58:55 +0000
Message-ID: <565774.c6336874118@nixpkgs.nixlore.dev>
In-Reply-To: <565774@nixpkgs.nixlore.dev>
References: <565774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565774#issuecomment-6336874118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565774`
Commit: [`302b8818a3c32b4c506ca25742f944f1013c2212`](https://github.com/NixOS/nixpkgs/commit/302b8818a3c32b4c506ca25742f944f1013c2212) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/302b8818a3c32b4c506ca25742f944f1013c2212..pull/565774/head))
Merge: [`6c17772e7c02f9b323e8a23b4b70f768aa1ef6ee`](https://github.com/NixOS/nixpkgs/commit/6c17772e7c02f9b323e8a23b4b70f768aa1ef6ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39751305218/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1i5lkh19sgqr9k338fagwf92i0fh141v-bilibili-1.19.0-3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgybm32b0ygcgpxl8q4mmd6l08xlcj0l-bilibili-1.19.0-3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bilibili

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bilibili

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
