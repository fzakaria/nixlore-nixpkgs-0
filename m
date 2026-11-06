From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomi: 1.7.0 -> 1.10.1
Date: Fri, 06 Nov 2026 02:00:44 +0000
Message-ID: <583547.c6674828179@nixpkgs.nixlore.dev>
In-Reply-To: <583547@nixpkgs.nixlore.dev>
References: <583547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583547#issuecomment-6674828179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583547`
Commit: [`be8bbe4aa424c980f84c1c51ed058ffbf906385d`](https://github.com/NixOS/nixpkgs/commit/be8bbe4aa424c980f84c1c51ed058ffbf906385d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be8bbe4aa424c980f84c1c51ed058ffbf906385d..pull/583547/head))
Merge: [`c9ce48b6b1334dd05316a4a8b19112e3d59d8fbb`](https://github.com/NixOS/nixpkgs/commit/c9ce48b6b1334dd05316a4a8b19112e3d59d8fbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146237248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5lkg7cjyx4dcyshhm39vs038fghnamla-gomi-1.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hs8yxgba2vw8y5frl8c9srdsn768514s-gomi-1.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mg5l51d15vg7ln4ry1s57p2zg9kd2v7i-gomi-1.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gomi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gomi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gomi
