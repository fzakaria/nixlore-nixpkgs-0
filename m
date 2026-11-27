From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-hydra: 9.7 -> 9.9
Date: Fri, 27 Nov 2026 22:59:42 +0000
Message-ID: <594208.c7229784470@nixpkgs.nixlore.dev>
In-Reply-To: <594208@nixpkgs.nixlore.dev>
References: <594208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594208#issuecomment-7229784470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594208`
Commit: [`a87cca8f9733cbc79212afac9e25e269892fc223`](https://github.com/NixOS/nixpkgs/commit/a87cca8f9733cbc79212afac9e25e269892fc223) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a87cca8f9733cbc79212afac9e25e269892fc223..pull/594208/head))
Merge: [`16b809da3c5fbcf79a6658aeb85cbff8e19f7dcc`](https://github.com/NixOS/nixpkgs/commit/16b809da3c5fbcf79a6658aeb85cbff8e19f7dcc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079039650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mc6p4z9p85899casm398k4mk1wh8ng3-thc-hydra-9.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qv51glb64i43fv3c36zb0ns0hywwcz2p-thc-hydra-9.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0r5g9bi3iwc1f52p3hq6dil7083lziw-thc-hydra-9.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- thc-hydra

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- thc-hydra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- thc-hydra
