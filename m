From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttt: 1.12.0 -> 1.14.0
Date: Thu, 26 Nov 2026 01:35:45 +0000
Message-ID: <593308.c7179930102@nixpkgs.nixlore.dev>
In-Reply-To: <593308@nixpkgs.nixlore.dev>
References: <593308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593308#issuecomment-7179930102
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593308`
Commit: [`8f6a05c11d6559ef08bc6c95ca1f3d1436f74aaf`](https://github.com/NixOS/nixpkgs/commit/8f6a05c11d6559ef08bc6c95ca1f3d1436f74aaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f6a05c11d6559ef08bc6c95ca1f3d1436f74aaf..pull/593308/head))
Merge: [`01beab338a8fc73423ec0122b7615a40787c6aa8`](https://github.com/NixOS/nixpkgs/commit/01beab338a8fc73423ec0122b7615a40787c6aa8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735776567/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yss3xpcbz5y3w2n88kvh66kgl4c1prhw-ttt-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7hv2vb6rj6654f3rkqycwdmms8bfv0av-ttt-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ttt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ttt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ttt
