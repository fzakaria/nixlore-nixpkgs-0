From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elektroid: 3.3.2 -> 3.4
Date: Fri, 23 Oct 2026 07:28:34 +0000
Message-ID: <555337.c6359816998@nixpkgs.nixlore.dev>
In-Reply-To: <555337@nixpkgs.nixlore.dev>
References: <555337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555337#issuecomment-6359816998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555337`
Commit: [`5eaca5db1af4523df34db3d28e90ae9c1d276cb8`](https://github.com/NixOS/nixpkgs/commit/5eaca5db1af4523df34db3d28e90ae9c1d276cb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eaca5db1af4523df34db3d28e90ae9c1d276cb8..pull/555337/head))
Merge: [`03b23aeb613b62172dcc4267f6e5447238d63d76`](https://github.com/NixOS/nixpkgs/commit/03b23aeb613b62172dcc4267f6e5447238d63d76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39917492252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wb5wjbs68jkdnsavm2kfvy12jh4rjhr8-elektroid-3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrac9bzv8fkgxl89w4aki69hakf4dw1x-elektroid-3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elektroid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elektroid

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
