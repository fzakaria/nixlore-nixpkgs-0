From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv: 2.6.1 -> 2.8.0
Date: Thu, 22 Oct 2026 06:05:49 +0000
Message-ID: <572293.c6333991870@nixpkgs.nixlore.dev>
In-Reply-To: <572293@nixpkgs.nixlore.dev>
References: <572293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572293#issuecomment-6333991870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572293`
Commit: [`cd60a825fe44d6bf19b9fbf0a0f909a69777dbb3`](https://github.com/NixOS/nixpkgs/commit/cd60a825fe44d6bf19b9fbf0a0f909a69777dbb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd60a825fe44d6bf19b9fbf0a0f909a69777dbb3..pull/572293/head))
Merge: [`fe64af9ab2666e8ce05d4e32d8f7402e9a709e2a`](https://github.com/NixOS/nixpkgs/commit/fe64af9ab2666e8ce05d4e32d8f7402e9a709e2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39469426254/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h58ih8w2hghmc79bb4cgp9bm280plsfz-go2tv-lite-2.7.0 \
  /nix/store/h1aq5mmafz1d2sq5jcv4p89njinpasf2-go2tv-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fr9760i1615882vbg0c3vckz165ygvpp-go2tv-2.7.0 \
  /nix/store/yx4b9rvi0g3jy523qfrn43gdsx7fc6wj-go2tv-lite-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go2tv
- go2tv-lite

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- go2tv-lite
- go2tv

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
