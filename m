From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 3.0.22 -> 3.0.23
Date: Fri, 30 Oct 2026 10:42:47 +0000
Message-ID: <579237.c6520755539@nixpkgs.nixlore.dev>
In-Reply-To: <579237@nixpkgs.nixlore.dev>
References: <579237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579237#issuecomment-6520755539
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579237`
Commit: [`6fa89df5282508164218582cb02fcf8fcc62027c`](https://github.com/NixOS/nixpkgs/commit/6fa89df5282508164218582cb02fcf8fcc62027c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fa89df5282508164218582cb02fcf8fcc62027c..pull/579237/head))
Merge: [`e2aebe014cc1ca8d209f10976d7d64181d9feee7`](https://github.com/NixOS/nixpkgs/commit/e2aebe014cc1ca8d209f10976d7d64181d9feee7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041440066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4s1a2dmsi21jn8mbkdngw1i8f3wj2fn-gibo-3.0.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mbw2ailcb9b8vkkmypva498r913i0l8v-gibo-3.0.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qz1lv54vdpax9a4pjp50cy2czxdhwh0-gibo-3.0.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gibo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gibo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gibo
