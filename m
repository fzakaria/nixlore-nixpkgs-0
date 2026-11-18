From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 2.4.0 -> 2.5.0
Date: Wed, 18 Nov 2026 20:55:24 +0000
Message-ID: <589761.c6991378161@nixpkgs.nixlore.dev>
In-Reply-To: <589761@nixpkgs.nixlore.dev>
References: <589761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589761#issuecomment-6991378161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589761`
Commit: [`3c1dd53d4330459da4c59fd956b067d2f7901b9a`](https://github.com/NixOS/nixpkgs/commit/3c1dd53d4330459da4c59fd956b067d2f7901b9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c1dd53d4330459da4c59fd956b067d2f7901b9a..pull/589761/head))
Merge: [`66dd1953bdc0af192042bfbc73d1f0cbff8d20c7`](https://github.com/NixOS/nixpkgs/commit/66dd1953bdc0af192042bfbc73d1f0cbff8d20c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44392822046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pcl88812g3qxrbg75ncib3czr04mazbi-cliamp-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c9800dqc16g51aspzh3996wx3fcp11c-cliamp-2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cliamp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cliamp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cliamp
