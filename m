From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: 1.3.9 -> 1.3.10
Date: Fri, 30 Oct 2026 05:31:40 +0000
Message-ID: <580112.c6515767226@nixpkgs.nixlore.dev>
In-Reply-To: <580112@nixpkgs.nixlore.dev>
References: <580112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580112#issuecomment-6515767226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580112`
Commit: [`d556c4a7d51ca53cf10a71a6a8c2fdac91cc69c0`](https://github.com/NixOS/nixpkgs/commit/d556c4a7d51ca53cf10a71a6a8c2fdac91cc69c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d556c4a7d51ca53cf10a71a6a8c2fdac91cc69c0..pull/580112/head))
Merge: [`5479b6a7c32b12704e453344ffe32ea5c7b19fee`](https://github.com/NixOS/nixpkgs/commit/5479b6a7c32b12704e453344ffe32ea5c7b19fee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008700352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgz33jk8nr2xn8yc6y1y8dvskvqf33pz-soloist-1.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soloist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- soloist
