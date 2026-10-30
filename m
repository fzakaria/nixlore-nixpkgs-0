From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] templ: 0.3.1020 -> 0.3.1118
Date: Fri, 30 Oct 2026 17:33:23 +0000
Message-ID: <570519.c6529185054@nixpkgs.nixlore.dev>
In-Reply-To: <570519@nixpkgs.nixlore.dev>
References: <570519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570519#issuecomment-6529185054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570519`
Commit: [`b37bf9203b013e044573f7c8874c29fc1f1ec563`](https://github.com/NixOS/nixpkgs/commit/b37bf9203b013e044573f7c8874c29fc1f1ec563) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b37bf9203b013e044573f7c8874c29fc1f1ec563..pull/570519/head))
Merge: [`0389f49872723fd162e51e7c078164977a09f01f`](https://github.com/NixOS/nixpkgs/commit/0389f49872723fd162e51e7c078164977a09f01f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41098490681/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7g0dq53abqxzssvniglmfl63jjdzqxvc-templ-0.3.1100 \
  /nix/store/cfh98x7igwyfajvsry5k74qy8ybwkqly-gowebly-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hz7ji95v8kpffsdn5d18n29ijxbm52z5-gowebly-3.1.0 \
  /nix/store/wkxmdmassscl6j1clvisvn890iyrwcv3-templ-0.3.1100
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yn249n60vvsp3bjbns5kgvb0y2h6dxlr-templ-0.3.1100 \
  /nix/store/0l9l4p0jmcxnlxcxq10iclz21jkdbj8z-gowebly-3.1.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- readeck

  :white_check_mark: 2 packages built:

- gowebly
- templ

---
### `aarch64-linux`

  :x: 1 package failed to build:

- readeck

  :white_check_mark: 2 packages built:

- gowebly
- templ

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- readeck

  :white_check_mark: 2 packages built:

- gowebly
- templ
