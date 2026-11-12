From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.7 -> 1.6.9
Date: Thu, 12 Nov 2026 20:11:19 +0000
Message-ID: <586987.c6834719631@nixpkgs.nixlore.dev>
In-Reply-To: <586987@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987#issuecomment-6834719631
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586987`
Commit: [`14e26fb426aea6b9e334b8faa6cf5035a47ae352`](https://github.com/NixOS/nixpkgs/commit/14e26fb426aea6b9e334b8faa6cf5035a47ae352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14e26fb426aea6b9e334b8faa6cf5035a47ae352..pull/586987/head))
Merge: [`cd835b1fa03fbcc3c1af704ae9a56c5f504b1339`](https://github.com/NixOS/nixpkgs/commit/cd835b1fa03fbcc3c1af704ae9a56c5f504b1339)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43268790138/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngd6rryglli3mppxzmj12dvazycv5s97-rapidraw-1.6.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bp472wlgndgbhsvykw2c2f0zkrra3605-rapidraw-1.6.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rapidraw
