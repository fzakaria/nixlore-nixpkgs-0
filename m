From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: 0.8.6 -> 0.8.7
Date: Mon, 30 Nov 2026 05:11:25 +0000
Message-ID: <595320.c7269434089@nixpkgs.nixlore.dev>
In-Reply-To: <595320@nixpkgs.nixlore.dev>
References: <595320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595320#issuecomment-7269434089
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595320`
Commit: [`afa094872e2a25946eb507335b1a48af999b2087`](https://github.com/NixOS/nixpkgs/commit/afa094872e2a25946eb507335b1a48af999b2087) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afa094872e2a25946eb507335b1a48af999b2087..pull/595320/head))
Merge: [`ed38aa5e45d0e678231e205a02bda08e2196c41a`](https://github.com/NixOS/nixpkgs/commit/ed38aa5e45d0e678231e205a02bda08e2196c41a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353857634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfprlwzms320bbqaddhzpip1zi95r4cr-hextazy-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w20qlm4vnai1av2dqxpxy60g8cm6qpig-hextazy-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ldz92x01mgxr0ps7cakwb4fpp3ajlf6-hextazy-0.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hextazy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hextazy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hextazy
