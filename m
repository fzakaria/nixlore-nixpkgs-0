From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: 2.5.7 -> 2.6.0
Date: Mon, 02 Nov 2026 10:10:15 +0000
Message-ID: <554135.c6574492087@nixpkgs.nixlore.dev>
In-Reply-To: <554135@nixpkgs.nixlore.dev>
References: <554135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554135#issuecomment-6574492087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554135`
Commit: [`cebeaadc72ee31bbf7a20137b4795e2887de70dc`](https://github.com/NixOS/nixpkgs/commit/cebeaadc72ee31bbf7a20137b4795e2887de70dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cebeaadc72ee31bbf7a20137b4795e2887de70dc..pull/554135/head))
Merge: [`dd884de26033f1e6a78c0ffc743ef7fb602063a7`](https://github.com/NixOS/nixpkgs/commit/dd884de26033f1e6a78c0ffc743ef7fb602063a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41425447948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20cs2ydrrkkl6qhysi7a046xkf04ma64-goimapnotify-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5j2xag1j29vjmhk8fw1wr3x0kv6wc6dc-goimapnotify-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goimapnotify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goimapnotify

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- goimapnotify
