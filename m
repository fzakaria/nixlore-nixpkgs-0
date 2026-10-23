From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.localstack-client: 2.11 -> 2.12
Date: Fri, 23 Oct 2026 17:04:59 +0000
Message-ID: <546090.c6370360108@nixpkgs.nixlore.dev>
In-Reply-To: <546090@nixpkgs.nixlore.dev>
References: <546090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546090#issuecomment-6370360108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546090`
Commit: [`b6aa8052cbb2621d6cde3b5dcdfe41adb270ca9b`](https://github.com/NixOS/nixpkgs/commit/b6aa8052cbb2621d6cde3b5dcdfe41adb270ca9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6aa8052cbb2621d6cde3b5dcdfe41adb270ca9b..pull/546090/head))
Merge: [`a33e3e6e1d74e5f58f72753ccb27960080a4b579`](https://github.com/NixOS/nixpkgs/commit/a33e3e6e1d74e5f58f72753ccb27960080a4b579)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39991328111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azmnm47cjqarzmlxmdm6xql7zd6yaczi-terraform_local-0.25.0-dist \
  /nix/store/kh8mc74ipmpnr4gkwhmy7597fpwcc4is-python3.13-localstack-client-2.12-dist \
  /nix/store/3ajyp3k6qfi9cgknlq4vrh5q07ryaais-python3.14-localstack-client-2.12 \
  /nix/store/8344mw0xah45710bwh2v38p531yh6p6m-python3.14-localstack-client-2.12-dist \
  /nix/store/j3za0nfmszw0n673s03gjadfr3hyf5hz-terraform_local-0.25.0 \
  /nix/store/pchadlp4x92lniah408yr32wfsi4wim9-python3.13-localstack-client-2.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmx7vkyvhq961w7smqwac79ks5f02zn0-terraform_local-0.25.0 \
  /nix/store/rvyj6i1k2im802qx932pprvnhj22lrl8-python3.13-localstack-client-2.12 \
  /nix/store/36s03s1k367lhbrf70krrcikip7ch7vp-python3.14-localstack-client-2.12-dist \
  /nix/store/kzvwz9i2n4agawywnzjjq6h9a0rf0xb4-python3.14-localstack-client-2.12 \
  /nix/store/6ckq3w2sk49n51cmhf57m932lxm4vyqx-python3.13-localstack-client-2.12-dist \
  /nix/store/bm8rcqxh4srigsw93g8z9g1m85856gca-terraform_local-0.25.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nicwyl8xgvdl5706fnmv1z5aqxh3nm6l-python3.13-localstack-client-2.12-dist \
  /nix/store/2m3ciz1cqrhf6b4rdz6ng1v1m601pm0h-python3.14-localstack-client-2.12 \
  /nix/store/isciphq0hl1r8ligv654pswnq31sb5xh-python3.13-localstack-client-2.12 \
  /nix/store/7d3xgpin58g6h0nkqzlx6pvm9ix0bf47-terraform_local-0.25.0-dist \
  /nix/store/y1m59s6g6lpgfrilny4irs1k2ipp2dyw-terraform_local-0.25.0 \
  /nix/store/vdgp7fr47mn4ykjjwpjdxyywfp8b872z-python3.14-localstack-client-2.12-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- localstack

  :white_check_mark: 3 packages built:

- python313Packages.localstack-client
- python314Packages.localstack-client
- terraform-local

---
### `aarch64-linux`

  :x: 1 package failed to build:

- localstack

  :white_check_mark: 3 packages built:

- python314Packages.localstack-client
- terraform-local
- python313Packages.localstack-client

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- localstack

  :white_check_mark: 3 packages built:

- python313Packages.localstack-client
- python314Packages.localstack-client
- terraform-local
