From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diff-cover: 10.6.0 -> 11.0.0
Date: Fri, 06 Nov 2026 04:52:21 +0000
Message-ID: <582544.c6677226406@nixpkgs.nixlore.dev>
In-Reply-To: <582544@nixpkgs.nixlore.dev>
References: <582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582544#issuecomment-6677226406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582544`
Commit: [`2be10ec7bec3bf4886effbe0b61bd61c983804a9`](https://github.com/NixOS/nixpkgs/commit/2be10ec7bec3bf4886effbe0b61bd61c983804a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2be10ec7bec3bf4886effbe0b61bd61c983804a9..pull/582544/head))
Merge: [`4c99f6198d74cbaaae72858a0b8e8e6218bc9c41`](https://github.com/NixOS/nixpkgs/commit/4c99f6198d74cbaaae72858a0b8e8e6218bc9c41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42162294873/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mfakik0z5raayvm7ns7a3727zywx4ac-python3.14-diff-cover-11.0.0-dist \
  /nix/store/gi78sl3hjlzk2irp7hs98m2law85s5x9-python3.14-diff-cover-11.0.0 \
  /nix/store/58s69ipl9569syxv0svpppq5bygzair1-sqlfluff-4.5.0 \
  /nix/store/kvqakypjjaxd6fa5f1sn6qrqcaf5asgv-python3.13-diff-cover-11.0.0 \
  /nix/store/m59vyfy10i6npcscib65a63xml62vfl0-python3.13-diff-cover-11.0.0-dist \
  /nix/store/b94c77ih1kaisbcdn9wakch2qz5xljdq-sqlfluff-4.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqj3wwsclkgn8iri2s0rcl2vhyiycpd4-python3.13-diff-cover-11.0.0-dist \
  /nix/store/516ksm1n76rp81zzy5ki764wddhrydwr-sqlfluff-4.5.0-dist \
  /nix/store/msdiwvccppj2s7cj9k3m38p0g6js4a16-python3.14-diff-cover-11.0.0-dist \
  /nix/store/cnj1a6n0s9gyn9ymrgddjfx3ivj57jxa-python3.14-diff-cover-11.0.0 \
  /nix/store/bgzwq53b00073n0imi650xprxwc8svrc-sqlfluff-4.5.0 \
  /nix/store/021ijgdychk6rypqvxsfvpphfh5siiax-python3.13-diff-cover-11.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abp8l1pwzmv8smm6rc7nwfwzgnx79r7f-python3.13-diff-cover-11.0.0 \
  /nix/store/azybkycq8hxdn14j7kfv5pps0rhr0iq1-sqlfluff-4.5.0 \
  /nix/store/2iibxa5kc8nrk7678cw4fksdv5nhh5wl-python3.13-diff-cover-11.0.0-dist \
  /nix/store/vpnrnj8cg8cnxlvdz9yik9rbihhnf4zh-python3.14-diff-cover-11.0.0-dist \
  /nix/store/s4rbafarckw3id16ipj4rqsxwzv782j6-python3.14-diff-cover-11.0.0 \
  /nix/store/lrjwsh77icqzrwqjrzqzqdqffi855f4j-sqlfluff-4.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.diff-cover
- python314Packages.diff-cover
- sqlfluff

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.diff-cover
- python313Packages.diff-cover
- sqlfluff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.diff-cover
- python314Packages.diff-cover
- sqlfluff
