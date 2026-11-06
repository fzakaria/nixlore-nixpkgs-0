From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digital: build with full jdk
Date: Fri, 06 Nov 2026 19:59:33 +0000
Message-ID: <581567.c6694175139@nixpkgs.nixlore.dev>
In-Reply-To: <581567@nixpkgs.nixlore.dev>
References: <581567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581567#issuecomment-6694175139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 581567`
Commit: [`21354487cf18eef519e553eb7db6cb5553dc98d4`](https://github.com/NixOS/nixpkgs/commit/21354487cf18eef519e553eb7db6cb5553dc98d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21354487cf18eef519e553eb7db6cb5553dc98d4..pull/581567/head))
Merge: [`0d1f1b442e648cc03bb41aad64a4a21a621c8b85`](https://github.com/NixOS/nixpkgs/commit/0d1f1b442e648cc03bb41aad64a4a21a621c8b85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42283499160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p20imz8gf5rc49g6223x99lx1vz8wl9x-digital-0.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlkqd00yzygsng1mn435gn78p3dgf4mn-digital-0.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isvggnpq0s2j46naanwqb6wpsqgbqh23-digital-0.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- digital

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- digital

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- digital
