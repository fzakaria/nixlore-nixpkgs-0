From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Mon, 03 Nov 2025 01:51:52 +0000
Message-ID: <457950.c3478667433@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-3478667433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457950`
Commit: [`7d4883e5d339b17d024e5e02768715dbb3a7bbc0`](https://github.com/NixOS/nixpkgs/commit/7d4883e5d339b17d024e5e02768715dbb3a7bbc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d4883e5d339b17d024e5e02768715dbb3a7bbc0..pull/457950/head))
Merge: [`09bfbbff9df61c4cd27ac2328595fdb3ac0130ad`](https://github.com/NixOS/nixpkgs/commit/09bfbbff9df61c4cd27ac2328595fdb3ac0130ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19021460281

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckxpnjv8dj0sss7jqdsb4gyl31ixa2cy-headson-0.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mmhadd9pagw50pmg5119bvplmr30f4y-headson-0.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- headson

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- headson
