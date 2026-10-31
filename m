From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bozohttpd: 20240126 -> 20260503
Date: Sat, 31 Oct 2026 05:26:00 +0000
Message-ID: <516691.c6539544705@nixpkgs.nixlore.dev>
In-Reply-To: <516691@nixpkgs.nixlore.dev>
References: <516691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516691#issuecomment-6539544705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 516691 --eval local`
Commit: [`92200067e3af35cb133eaa9b2bbf9b785ac08824`](https://github.com/NixOS/nixpkgs/commit/92200067e3af35cb133eaa9b2bbf9b785ac08824) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92200067e3af35cb133eaa9b2bbf9b785ac08824..pull/516691/head))
Merge: [`394b1580570019fd05c08ff04f16247851a5e1bf`](https://github.com/NixOS/nixpkgs/commit/394b1580570019fd05c08ff04f16247851a5e1bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41171425553/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bindvi3vqvgcrzkia2yakzx237w2rdx7-bozohttpd-20260503 \
  /nix/store/wl0qp7n8ak76r8r5xk6fxznmpynfkbda-bozohttpd-20260503
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpa1wn8laf8jh5vv3scy9159fjixrdc9-bozohttpd-20260503 \
  /nix/store/02plmmxdaq4wzh5195aqpv0rwz38vpnc-bozohttpd-20260503
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bozohttpd
- bozohttpd-minimal

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bozohttpd
- bozohttpd-minimal

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- bozohttpd
- bozohttpd-minimal
