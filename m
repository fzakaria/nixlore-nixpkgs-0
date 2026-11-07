From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhvoice: 1.18.4 -> 1.18.5
Date: Sat, 07 Nov 2026 08:35:04 +0000
Message-ID: <584136.c6704558318@nixpkgs.nixlore.dev>
In-Reply-To: <584136@nixpkgs.nixlore.dev>
References: <584136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584136#issuecomment-6704558318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584136`
Commit: [`ce6771eac490645fe21de45c2b35e801264bd5eb`](https://github.com/NixOS/nixpkgs/commit/ce6771eac490645fe21de45c2b35e801264bd5eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce6771eac490645fe21de45c2b35e801264bd5eb..pull/584136/head))
Merge: [`99ef17b4ce1c61d64de3ec56a226ec036072f7a1`](https://github.com/NixOS/nixpkgs/commit/99ef17b4ce1c61d64de3ec56a226ec036072f7a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42355586800/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1qz9k308fw25y4vms7vvqrycw4q68dz-rhvoice-1.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxn8wv6w74sfnkw30c6igk84605bbd2k-rhvoice-1.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rhvoice

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rhvoice

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rhvoice
