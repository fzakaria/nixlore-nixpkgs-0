From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yocto-cooker: 1.5.0 -> 1.6.0
Date: Sun, 22 Nov 2026 00:13:09 +0000
Message-ID: <572036.c7071398430@nixpkgs.nixlore.dev>
In-Reply-To: <572036@nixpkgs.nixlore.dev>
References: <572036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572036#issuecomment-7071398430
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 572036`
Commit: [`52d1490a6b017b95ad8fede664f7165cb20cbe92`](https://github.com/NixOS/nixpkgs/commit/52d1490a6b017b95ad8fede664f7165cb20cbe92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52d1490a6b017b95ad8fede664f7165cb20cbe92..pull/572036/head))
Merge: [`a3ce6bc786eb9a092a83cbd8c673191c4c1949f5`](https://github.com/NixOS/nixpkgs/commit/a3ce6bc786eb9a092a83cbd8c673191c4c1949f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44964243794/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41x3irsigx2l1b8aw0dgg4knjsib07s2-yocto-cooker-1.6.0 \
  /nix/store/3rppbd39q00sb776qz5cd8rig5gjn0fj-yocto-cooker-1.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4inya8jfvviw7p4y6iq1f04b46cp8zk-yocto-cooker-1.6.0-dist \
  /nix/store/ywh32gq2j74dzqc2cfxnwmmgpjamb608-yocto-cooker-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4i286fpcbpsgm9fi8z5c58vkh3ziz10-yocto-cooker-1.6.0 \
  /nix/store/476397a4d66krg25klxivc86pim5nc50-yocto-cooker-1.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yocto-cooker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yocto-cooker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yocto-cooker
