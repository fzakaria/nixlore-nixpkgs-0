From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stevenblack-blocklist: 3.16.119 -> 3.16.121
Date: Mon, 19 Oct 2026 11:34:36 +0000
Message-ID: <575635.c6266248889@nixpkgs.nixlore.dev>
In-Reply-To: <575635@nixpkgs.nixlore.dev>
References: <575635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575635#issuecomment-6266248889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575635`
Commit: [`cd973778c00c37eecd684e6a9b9e8caed3450592`](https://github.com/NixOS/nixpkgs/commit/cd973778c00c37eecd684e6a9b9e8caed3450592) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd973778c00c37eecd684e6a9b9e8caed3450592..pull/575635/head))
Merge: [`f61c5faa7f22d8ba08bb3b17682259415a00d267`](https://github.com/NixOS/nixpkgs/commit/f61c5faa7f22d8ba08bb3b17682259415a00d267)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39245115352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ihrgmh6qqq5g0yf3hkx616zz0yflrva-stevenblack-blocklist-3.16.121-porn \
  /nix/store/514a115m0lgmypw72qnknfpkgdgkpgag-stevenblack-blocklist-3.16.121-fakenews \
  /nix/store/hiciakjfsib6bhlzg3viy9bdnyy3026f-stevenblack-blocklist-3.16.121-ads \
  /nix/store/qsicazwn4a0g2r1qr122iij1nlsqk29k-stevenblack-blocklist-3.16.121 \
  /nix/store/kwjssjg011ipdmcspmsd0qnz8q5wazs9-stevenblack-blocklist-3.16.121-gambling \
  /nix/store/l3izkss5wjxq2qh6i2cv284vkl46zi7x-stevenblack-blocklist-3.16.121-social
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7mj8ycyf3glyz16kdl79y8gph3gwpvs-stevenblack-blocklist-3.16.121-ads \
  /nix/store/4pxyvmjfl75razsna16alrd3n0byjbfl-stevenblack-blocklist-3.16.121-gambling \
  /nix/store/w0izjw589jkjhqjajghrhdvbmrsbh48f-stevenblack-blocklist-3.16.121-social \
  /nix/store/i1pi7dl1x0cdr5cgwnxdsvwyx88891c6-stevenblack-blocklist-3.16.121 \
  /nix/store/bkix1qd1ap48lj1wpw769agq78hph5ng-stevenblack-blocklist-3.16.121-porn \
  /nix/store/xxsdzsk7h1h8si3q2xvrf6j0b276gs0c-stevenblack-blocklist-3.16.121-fakenews
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f69w4nnaz9mf0mlkdqmwma5mr447y985-stevenblack-blocklist-3.16.121-porn \
  /nix/store/nmmzqjsmlkxlypnl0j7cipxppkqnhy3r-stevenblack-blocklist-3.16.121-gambling \
  /nix/store/gdp988xsjyw9iv8g59h3gyx9wisxgn5p-stevenblack-blocklist-3.16.121-ads \
  /nix/store/yg2iy5pyh3yirczs8fgyvy93rlnxkkyd-stevenblack-blocklist-3.16.121-social \
  /nix/store/hqlx1l0wrzl2a6lng72qrj4xsvkz61fb-stevenblack-blocklist-3.16.121 \
  /nix/store/cknghrxjhcsm742xn3h33qdkmwbqwcdr-stevenblack-blocklist-3.16.121-fakenews
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stevenblack-blocklist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stevenblack-blocklist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stevenblack-blocklist
