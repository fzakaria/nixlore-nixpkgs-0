From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.16.0 -> 1.16.1
Date: Tue, 03 Nov 2026 05:50:02 +0000
Message-ID: <582334.c6596504700@nixpkgs.nixlore.dev>
In-Reply-To: <582334@nixpkgs.nixlore.dev>
References: <582334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582334#issuecomment-6596504700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582334`
Commit: [`a650ad4f13c0198e0f136a4a730c81013f1c44f3`](https://github.com/NixOS/nixpkgs/commit/a650ad4f13c0198e0f136a4a730c81013f1c44f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a650ad4f13c0198e0f136a4a730c81013f1c44f3..pull/582334/head))
Merge: [`b9b4cbfd33348c61040d4658fcdaf7435ae370e2`](https://github.com/NixOS/nixpkgs/commit/b9b4cbfd33348c61040d4658fcdaf7435ae370e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585679643/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0q1a4f0ln7v6jzh227cdxhjr7k1056h-protonmail-desktop-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rmzkli2ikqm5c0zlbvkczac8xmpqs12y-protonmail-desktop-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protonmail-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protonmail-desktop
