From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: use nixpkgs libraries
Date: Thu, 05 Nov 2026 02:51:16 +0000
Message-ID: <582727.c6648354214@nixpkgs.nixlore.dev>
In-Reply-To: <582727@nixpkgs.nixlore.dev>
References: <582727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582727#issuecomment-6648354214
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582727`
Commit: [`3a56afc5f9446055433aa3174260c7b68d8a491b`](https://github.com/NixOS/nixpkgs/commit/3a56afc5f9446055433aa3174260c7b68d8a491b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a56afc5f9446055433aa3174260c7b68d8a491b..pull/582727/head))
Merge: [`3098eb036d52a3ee135e2dff71f8f24e6710401c`](https://github.com/NixOS/nixpkgs/commit/3098eb036d52a3ee135e2dff71f8f24e6710401c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41956140573/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xx5j1cmj9s26imk4krhvg42pq4l8j9rz-miro-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8c7qnjpjimxxyl2vfrw1sk20b6pys7p-miro-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
