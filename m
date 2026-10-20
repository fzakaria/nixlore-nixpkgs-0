From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Tue, 20 Oct 2026 03:34:02 +0000
Message-ID: <447054.c6282711520@nixpkgs.nixlore.dev>
In-Reply-To: <447054@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#issuecomment-6282711520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 447054`
Commit: [`021db8366ce059385db52dd8b347e4140de8ac06`](https://github.com/NixOS/nixpkgs/commit/021db8366ce059385db52dd8b347e4140de8ac06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/021db8366ce059385db52dd8b347e4140de8ac06..pull/447054/head))
Merge: [`4e93aea81a1e82cfe97f200c938840e21944d302`](https://github.com/NixOS/nixpkgs/commit/4e93aea81a1e82cfe97f200c938840e21944d302)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363611895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vf2a3gz91ps9lm3dr9jdgmswpbnvc41-ghostscan-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s00lypjjhjdwiriz18mwifszn4l5q9c0-ghostscan-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghostscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghostscan

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
