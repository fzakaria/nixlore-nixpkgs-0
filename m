From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.57.1 -> 2.58.0
Date: Wed, 21 Jan 2026 14:55:22 +0000
Message-ID: <482303.c3778559212@nixpkgs.nixlore.dev>
In-Reply-To: <482303@nixpkgs.nixlore.dev>
References: <482303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482303#issuecomment-3778559212
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482303`
Commit: [`c2aa33708c623e8d69f18f9d94090c076ae12050`](https://github.com/NixOS/nixpkgs/commit/c2aa33708c623e8d69f18f9d94090c076ae12050) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2aa33708c623e8d69f18f9d94090c076ae12050..pull/482303/head))
Merge: [`0bc81fdd3caac747f7b2c4020cfed36b74838c7a`](https://github.com/NixOS/nixpkgs/commit/0bc81fdd3caac747f7b2c4020cfed36b74838c7a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21213833164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482303-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mbq4dwl45q32mq7fp4x5fbq9bhil20i7-fastfetch-2.58.0 \
  /nix/store/1z991sv8na28iq784avjv9yxy13ksy65-fastfetch-2.58.0-man \
  /nix/store/b20zfkyfy18cgaffhkbsn9zl8gaf5ckb-fastfetch-2.58.0 \
  /nix/store/0sa19ib2hbpyhkchrffcr0sfvahyxgsb-fastfetch-2.58.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482303-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5vmdv77j7qbb41rz4v6cd7ac6bz6dd3m-fastfetch-2.58.0 \
  /nix/store/6d92kdn0ngdbxc6sw9n8f759f99rmmq5-fastfetch-2.58.0-man \
  /nix/store/y5yag1agyiimplz2a5vclykfhd6ad9g0-fastfetch-2.58.0 \
  /nix/store/rh33g7gf2rjpb4i03ahbw5w2k4f6ax09-fastfetch-2.58.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482303-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wf5cmq82v66xicygx2dahqm6raagb93s-fastfetch-2.58.0 \
  /nix/store/mwl4xjrd86gjizv9xlhffghf9bvqxv0b-fastfetch-2.58.0-man \
  /nix/store/r3bgqz27dhq3ynqmc870b02xlmd0zpwj-fastfetch-2.58.0 \
  /nix/store/phf9mzzx108wn3a9kckx78fzlp3jykqj-fastfetch-2.58.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482303-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r4w2rpdald0a8979fpqx2yn9w9g9jmb1-fastfetch-2.58.0 \
  /nix/store/msmih6njrha6pjbdzan1b7ww9x3xvz51-fastfetch-2.58.0-man \
  /nix/store/ch92gg2xyzsl821xffs4xxl6br5bnxhw-fastfetch-2.58.0 \
  /nix/store/8i6756zf9sly9sk294i7aia6hza4xy06-fastfetch-2.58.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
