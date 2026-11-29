From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 1.5.0 -> 1.6.0
Date: Sun, 29 Nov 2026 06:56:39 +0000
Message-ID: <594803.c7252163492@nixpkgs.nixlore.dev>
In-Reply-To: <594803@nixpkgs.nixlore.dev>
References: <594803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594803#issuecomment-7252163492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594803`
Commit: [`fe641bdb818bbe5dd4b0383dbc6e4e8418db7458`](https://github.com/NixOS/nixpkgs/commit/fe641bdb818bbe5dd4b0383dbc6e4e8418db7458) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe641bdb818bbe5dd4b0383dbc6e4e8418db7458..pull/594803/head))
Merge: [`8575bb0de352e987132ec8215a2be5d7f0431ad4`](https://github.com/NixOS/nixpkgs/commit/8575bb0de352e987132ec8215a2be5d7f0431ad4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46234928914/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gaxyad4p5fgg76w4cc6dsbm5ngydb449-smenu-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li5ri3silwsli7igf2h1gfayg4kjqx44-smenu-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5f0x4skkmca4qfdg7wv15dipxjpwbs7w-smenu-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smenu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smenu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- smenu
