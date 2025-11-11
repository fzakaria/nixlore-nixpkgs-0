From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Tue, 11 Nov 2025 00:43:49 +0000
Message-ID: <426803.c3514497382@nixpkgs.nixlore.dev>
In-Reply-To: <426803@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#issuecomment-3514497382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426803`
Commit: [`1fa644d711e16a49e77d06ed8f7c523a866138f6`](https://github.com/NixOS/nixpkgs/commit/1fa644d711e16a49e77d06ed8f7c523a866138f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fa644d711e16a49e77d06ed8f7c523a866138f6..pull/426803/head))
Merge: [`f0b2a7e0f2e62013c7f90175d0a2f16f488ba6c9`](https://github.com/NixOS/nixpkgs/commit/f0b2a7e0f2e62013c7f90175d0a2f16f488ba6c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19250878234

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426803-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c88797v0nwnkq5ylsi6ylbfy5403c7pa-mhabit-1.21.0+118 \
  /nix/store/rhd84hhj4c2cy9hp3z1kkb06lna64jzp-mhabit-1.21.0+118-debug \
  /nix/store/whll81hq1dbxgjj9j67dx5102z9q1wic-mhabit-1.21.0+118-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426803-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls5dizbh6xicbig98bvdysv2spy970wy-mhabit-1.21.0+118 \
  /nix/store/70mbm67xqiz46z495hj6klpy9z3v07hs-mhabit-1.21.0+118-debug \
  /nix/store/z3skpkzh5k1z0b1dchmzpl35a0khfkq8-mhabit-1.21.0+118-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache
