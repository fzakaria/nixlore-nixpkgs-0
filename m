From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: 0-unstable-2026-09-19 -> 0-unstable-2026-11-17
Date: Fri, 27 Nov 2026 03:17:50 +0000
Message-ID: <593809.c7208869655@nixpkgs.nixlore.dev>
In-Reply-To: <593809@nixpkgs.nixlore.dev>
References: <593809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593809#issuecomment-7208869655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593809`
Commit: [`22d7f43f47e29ea5385dd80554052e467e5cff22`](https://github.com/NixOS/nixpkgs/commit/22d7f43f47e29ea5385dd80554052e467e5cff22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22d7f43f47e29ea5385dd80554052e467e5cff22..pull/593809/head))
Merge: [`87d25277d733f86bbf017488d71d90ae63dbebdf`](https://github.com/NixOS/nixpkgs/commit/87d25277d733f86bbf017488d71d90ae63dbebdf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45933057636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jf0khwyz7kz12j3gddkp44lw2mcqjlsr-cdvd-0-unstable-2026-11-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1dbbj4qk8g22kl9z10v77nwnhqsqal82-cdvd-0-unstable-2026-11-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7psfgy8gf1wnrqyks0cxnhwa1lvhq5ld-cdvd-0-unstable-2026-11-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdvd
