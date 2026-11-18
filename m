From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 24.1.1 -> 24.2.0
Date: Wed, 18 Nov 2026 18:28:55 +0000
Message-ID: <590010.c6987765539@nixpkgs.nixlore.dev>
In-Reply-To: <590010@nixpkgs.nixlore.dev>
References: <590010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590010#issuecomment-6987765539
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 590010`
Commit: [`57e6b852894da27e6881e76d711c5b6b10576bcf`](https://github.com/NixOS/nixpkgs/commit/57e6b852894da27e6881e76d711c5b6b10576bcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57e6b852894da27e6881e76d711c5b6b10576bcf..pull/590010/head))
Merge: [`91e8775e9b8a76080fb8febbbb76f8ea44f170c6`](https://github.com/NixOS/nixpkgs/commit/91e8775e9b8a76080fb8febbbb76f8ea44f170c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44366406943/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68lln27bkscmkdp9q5z1fwwdcd3yznxk-git-town-24.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z39zm4l4n8h73in5ibf16zaksv40rc8x-git-town-24.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4v1v2mximj8myz27x33c05vp2ixnyn3-git-town-24.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-town

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-town

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-town
