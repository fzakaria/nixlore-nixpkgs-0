From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroscope: 2.4.3 -> 2.4.4
Date: Fri, 27 Nov 2026 10:42:15 +0000
Message-ID: <593978.c7216204247@nixpkgs.nixlore.dev>
In-Reply-To: <593978@nixpkgs.nixlore.dev>
References: <593978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593978#issuecomment-7216204247
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593978`
Commit: [`40949202ba176e6ecbf41d7459f17fe66c969260`](https://github.com/NixOS/nixpkgs/commit/40949202ba176e6ecbf41d7459f17fe66c969260) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40949202ba176e6ecbf41d7459f17fe66c969260..pull/593978/head))
Merge: [`8b065176e356e988492d5bbafd8a70f4dfd1408d`](https://github.com/NixOS/nixpkgs/commit/8b065176e356e988492d5bbafd8a70f4dfd1408d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981291265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvfdn3bp2h951k3aba86qa37iyadjywp-pyroscope-2.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cvmibjspvvm616f4j9jbi25xj15sqk9-pyroscope-2.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pyroscope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pyroscope

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pyroscope
