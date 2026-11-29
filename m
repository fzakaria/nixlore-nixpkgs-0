From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.48.1 -> 0.48.2
Date: Sun, 29 Nov 2026 00:09:17 +0000
Message-ID: <594744.c7247913065@nixpkgs.nixlore.dev>
In-Reply-To: <594744@nixpkgs.nixlore.dev>
References: <594744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594744#issuecomment-7247913065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594744`
Commit: [`4588502060446d497e6128ab360196f73b940d5d`](https://github.com/NixOS/nixpkgs/commit/4588502060446d497e6128ab360196f73b940d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4588502060446d497e6128ab360196f73b940d5d..pull/594744/head))
Merge: [`487af54157a031846e0d24c7156397770c172091`](https://github.com/NixOS/nixpkgs/commit/487af54157a031846e0d24c7156397770c172091)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204149002/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bcisvwrkgv4qpk0x2xyzwmb5h5dqkqf3-gogcli-0.48.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3zb7z2fdbjz9kjjqg2bkvc8w9r7kx61-gogcli-0.48.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01yg5vb8hzmk4bcz9v2hib3r2gqd5n5z-gogcli-0.48.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogcli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogcli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogcli
