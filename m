From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: 1.3.20 -> 1.3.21
Date: Sat, 28 Nov 2026 07:18:23 +0000
Message-ID: <594442.c7235849125@nixpkgs.nixlore.dev>
In-Reply-To: <594442@nixpkgs.nixlore.dev>
References: <594442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594442#issuecomment-7235849125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594442`
Commit: [`9f3c610531c2c70a1a2a7899546db68c148c6e65`](https://github.com/NixOS/nixpkgs/commit/9f3c610531c2c70a1a2a7899546db68c148c6e65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f3c610531c2c70a1a2a7899546db68c148c6e65..pull/594442/head))
Merge: [`f8a10c5ca52857164f1bf142224bb6799926dc99`](https://github.com/NixOS/nixpkgs/commit/f8a10c5ca52857164f1bf142224bb6799926dc99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46120405323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1iarbc6npaysm8lnx8c0vksgbq3g5kp-NetworkManager-l2tp-gnome-1.52.0 \
  /nix/store/gvif52q1fbgjh9r6nx2a8zmwm9szqck4-xl2tpd-1.3.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p76gcj8bi2k6laxcw03rcmk0hz6nnmsv-xl2tpd-1.3.21 \
  /nix/store/ik1vb71v0m81gkqdrx33191bjia9dd5k-NetworkManager-l2tp-gnome-1.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- xl2tpd
- networkmanager-l2tp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- xl2tpd
- networkmanager-l2tp
