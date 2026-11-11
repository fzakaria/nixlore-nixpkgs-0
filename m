From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 22.11.0 -> 22.12.0
Date: Wed, 11 Nov 2026 11:26:22 +0000
Message-ID: <585742.c6794558218@nixpkgs.nixlore.dev>
In-Reply-To: <585742@nixpkgs.nixlore.dev>
References: <585742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585742#issuecomment-6794558218
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585742`
Commit: [`fd593b86d91cc833b0997fd96b5a675f4de8e3e7`](https://github.com/NixOS/nixpkgs/commit/fd593b86d91cc833b0997fd96b5a675f4de8e3e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd593b86d91cc833b0997fd96b5a675f4de8e3e7..pull/585742/head))
Merge: [`e6af7d68e152897b6a06edf54bf112f0b3362045`](https://github.com/NixOS/nixpkgs/commit/e6af7d68e152897b6a06edf54bf112f0b3362045)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009480043/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcif4hqbdvikgyzy57svavpmmam34jq0-asterisk-20.22.0 \
  /nix/store/sfi9pxvzxlyjwhkf9sp2zk61pc79j19j-asterisk-23.6.0 \
  /nix/store/xwskv7d2jd2n7wyp5kp6dlr4f4vskcmn-asterisk-ldap-22.12.0 \
  /nix/store/crh22kl8rf4ylpvznbn88ra0gb8lld2g-asterisk-22.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1jqga3fy84a6vrlxjxgk9d3ylf2rv12-asterisk-ldap-22.12.0 \
  /nix/store/46m9h775mk6nbv03ppzrfbk3x0kx8jlr-asterisk-20.22.0 \
  /nix/store/gfiskfkf0fi8r90z2qc4lcnxg46ipggf-asterisk-23.6.0 \
  /nix/store/b778g1wml0rjjg3kkw1sp4gz65w50j4h-asterisk-22.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- asterisk (asterisk-lts, asterisk_22)
- asterisk_20 (asterisk-stable)
- asterisk_23
- asterisk-ldap

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- asterisk-ldap
- asterisk_20 (asterisk-stable)
- asterisk (asterisk-lts, asterisk_22)
- asterisk_23
