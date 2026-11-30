From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rom: 0.6.1 -> 0.6.2
Date: Mon, 30 Nov 2026 14:21:00 +0000
Message-ID: <595570.c7281232423@nixpkgs.nixlore.dev>
In-Reply-To: <595570@nixpkgs.nixlore.dev>
References: <595570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595570#issuecomment-7281232423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595570`
Commit: [`8b51a1044d3b4fda9bc1bc69055853fdaeddad9a`](https://github.com/NixOS/nixpkgs/commit/8b51a1044d3b4fda9bc1bc69055853fdaeddad9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b51a1044d3b4fda9bc1bc69055853fdaeddad9a..pull/595570/head))
Merge: [`7305e93e7187dc13b18e86a3066871065b1774b6`](https://github.com/NixOS/nixpkgs/commit/7305e93e7187dc13b18e86a3066871065b1774b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46434388369/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn9vy1ms3hxllrlss4v615j89sx738xn-rom-0.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkkd15zzm1km4rfps3zqwbv31ig14yi9-rom-0.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibqpzs6hlxqw1q0nhsrhlql0z2xizfvr-rom-0.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rom

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rom
