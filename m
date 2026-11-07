From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garnet: 2.2.4 -> 2.2.15
Date: Sat, 07 Nov 2026 08:52:52 +0000
Message-ID: <584112.c6704722348@nixpkgs.nixlore.dev>
In-Reply-To: <584112@nixpkgs.nixlore.dev>
References: <584112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584112#issuecomment-6704722348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107085252.LpXHfKhoyXCUBMm3MxP7rXFq7EkwU_tCJs_KrvwRzXo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584112`
Commit: [`597c545345c4436fb7f2067eb15081afe2553d54`](https://github.com/NixOS/nixpkgs/commit/597c545345c4436fb7f2067eb15081afe2553d54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/597c545345c4436fb7f2067eb15081afe2553d54..pull/584112/head))
Merge: [`b500b16e3782c9deb3900d6e3484b5a858eb75df`](https://github.com/NixOS/nixpkgs/commit/b500b16e3782c9deb3900d6e3484b5a858eb75df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42356418469/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kclkl7dc2nd9rb3452jhhhlj58qxg4k-garnet-2.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bm6mr1k6fsqh1ncmn20qhlxa33hmmimq-garnet-2.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- garnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- garnet

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- garnet
