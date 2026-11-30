From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightcraft: 0.21.1 -> 0.22.0
Date: Mon, 30 Nov 2026 05:59:33 +0000
Message-ID: <595305.c7270197315@nixpkgs.nixlore.dev>
In-Reply-To: <595305@nixpkgs.nixlore.dev>
References: <595305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595305#issuecomment-7270197315
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595305`
Commit: [`6ae5ba685d67baa5b5fad67f49ef70f7416bdd36`](https://github.com/NixOS/nixpkgs/commit/6ae5ba685d67baa5b5fad67f49ef70f7416bdd36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ae5ba685d67baa5b5fad67f49ef70f7416bdd36..pull/595305/head))
Merge: [`1845ca5893e97d3a680df63b2d641d83ddfc207a`](https://github.com/NixOS/nixpkgs/commit/1845ca5893e97d3a680df63b2d641d83ddfc207a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46358660486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3gnb42hlmf6cz9dlsrvpyli5ah4lkh1i-lightcraft-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aj7s1spbpyqyhb393gl7bxmy5k8ydc99-lightcraft-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9069p2shbaljz2i7j953y3aq2x2jrvs-lightcraft-0.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightcraft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightcraft

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lightcraft
