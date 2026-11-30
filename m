From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: 1.1000 -> 1.1010
Date: Mon, 30 Nov 2026 15:03:12 +0000
Message-ID: <595571.c7282352923@nixpkgs.nixlore.dev>
In-Reply-To: <595571@nixpkgs.nixlore.dev>
References: <595571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595571#issuecomment-7282352923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595571`
Commit: [`1136b8efb1abf8e7ce5ccb780feb5bb3c470e871`](https://github.com/NixOS/nixpkgs/commit/1136b8efb1abf8e7ce5ccb780feb5bb3c470e871) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1136b8efb1abf8e7ce5ccb780feb5bb3c470e871..pull/595571/head))
Merge: [`026d124bf41c34e53b828d0c81f507a7ccce43bc`](https://github.com/NixOS/nixpkgs/commit/026d124bf41c34e53b828d0c81f507a7ccce43bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46434275563/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3flzrnjkdj12b1ipj2avaa7s2pwb96f-kuna-1.1010
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ramxq3qq5bvr7mpg6iignl6xm5y26z6-kuna-1.1010
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j734kvvadljpfnlwyyc283m0y9jf456-kuna-1.1010
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kuna
