From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cspell: 10.5.1 -> 10.5.2
Date: Fri, 27 Nov 2026 10:42:23 +0000
Message-ID: <593960.c7216207091@nixpkgs.nixlore.dev>
In-Reply-To: <593960@nixpkgs.nixlore.dev>
References: <593960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593960#issuecomment-7216207091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593960`
Commit: [`758ef91d7b00db5ce3a7b18c53900b5151b06ca6`](https://github.com/NixOS/nixpkgs/commit/758ef91d7b00db5ce3a7b18c53900b5151b06ca6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/758ef91d7b00db5ce3a7b18c53900b5151b06ca6..pull/593960/head))
Merge: [`01057eaa59c2af8a8f02bee57f93894816f1bdaa`](https://github.com/NixOS/nixpkgs/commit/01057eaa59c2af8a8f02bee57f93894816f1bdaa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45982463069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hspmx9dm4gkw7wqcav5kvmy1nwmbqwam-cspell-10.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgj4vdxyxnfddipfxpb5rarn4kgkl6v7-cspell-10.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cspell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cspell

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cspell
