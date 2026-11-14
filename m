From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.9 -> 0.10.0
Date: Sat, 14 Nov 2026 22:37:30 +0000
Message-ID: <588254.c6885295881@nixpkgs.nixlore.dev>
In-Reply-To: <588254@nixpkgs.nixlore.dev>
References: <588254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588254#issuecomment-6885295881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588254`
Commit: [`022141efbae2c35829082aa9018bc083aecea7b9`](https://github.com/NixOS/nixpkgs/commit/022141efbae2c35829082aa9018bc083aecea7b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/022141efbae2c35829082aa9018bc083aecea7b9..pull/588254/head))
Merge: [`f602dc9c4ba3125149f6cf99513368c20f5f7010`](https://github.com/NixOS/nixpkgs/commit/f602dc9c4ba3125149f6cf99513368c20f5f7010)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648575350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8mfwmdg57rbhga7vbj3a80mjy06563h-bazaar-0.10.0-dev \
  /nix/store/fj3cr63jdaivglwyp71gzngv25bail0y-bazaar-0.10.0 \
  /nix/store/nrbhi9bkqrd2qbh97f87vqmn026856zj-bazaar-0.10.0-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rcmq9ykfmfjvccs16jj4bpb3vcg7s33i-bazaar-0.10.0 \
  /nix/store/zrih07w31kia49fv86r90z09r1qxrdsj-bazaar-0.10.0-lib \
  /nix/store/7pbiwrq21l1sjmmmvwd29d7md96lqvbq-bazaar-0.10.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bazaar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bazaar
