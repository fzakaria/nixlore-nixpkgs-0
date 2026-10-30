From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpointerbarrier: 25.08 -> 26.06
Date: Fri, 30 Oct 2026 11:50:22 +0000
Message-ID: <539020.c6521958479@nixpkgs.nixlore.dev>
In-Reply-To: <539020@nixpkgs.nixlore.dev>
References: <539020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539020#issuecomment-6521958479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 539020 --eval local`
Commit: [`e2d28af02f613f99c92de76894c61c98a2d17377`](https://github.com/NixOS/nixpkgs/commit/e2d28af02f613f99c92de76894c61c98a2d17377) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2d28af02f613f99c92de76894c61c98a2d17377..pull/539020/head))
Merge: [`247a915ff8a3a11857a4bdd8594cd6402a2e8753`](https://github.com/NixOS/nixpkgs/commit/247a915ff8a3a11857a4bdd8594cd6402a2e8753)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41050162737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc95339mn2hyn27d09b3ijn7gc8d7x1w-xpointerbarrier-26.06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ninj9w8safvachj4drnkvpgw1q150f2l-xpointerbarrier-26.06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xpointerbarrier

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xpointerbarrier
