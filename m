From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bgutil-ytdlp-pot-provider: 1.2.2 -> 1.3.0
Date: Wed, 04 Mar 2026 21:23:56 +0000
Message-ID: <496700.c4000383886@nixpkgs.nixlore.dev>
In-Reply-To: <496700@nixpkgs.nixlore.dev>
References: <496700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496700#issuecomment-4000383886
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496700`
Commit: [`57e7fc6494b855bf4403cf384c4342924e42f79b`](https://github.com/NixOS/nixpkgs/commit/57e7fc6494b855bf4403cf384c4342924e42f79b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57e7fc6494b855bf4403cf384c4342924e42f79b..pull/496700/head))
Merge: [`bdf231a20e2accd0a2f51c07d5e4a1a86bd4c894`](https://github.com/NixOS/nixpkgs/commit/bdf231a20e2accd0a2f51c07d5e4a1a86bd4c894)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/22689725466

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496700-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3l4h9w3gmqi4fq3h0zzadd2q528xipq5-python3.13-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/ajdagkqx80bs7rkaxmwkahy7m7wyh49m-python3.13-bgutil-ytdlp-pot-provider-1.3.0-dist \
  /nix/store/lrnzw160rchqc5q1sy5bvmzms8r1lag7-python3.14-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/nlxqbhy8zgzvk0jd19mvbw0mqypk1x57-python3.14-bgutil-ytdlp-pot-provider-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496700-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/ara9kpp8glizjvsgsgy7brrvcl5l9xz2-python3.13-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/wm7771xn5awyjpdzw62vzynw4hqy1nnw-python3.13-bgutil-ytdlp-pot-provider-1.3.0-dist \
  /nix/store/g6wa54s28qhhsayk6l7nqq0cs9l28q70-python3.14-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/47769pzshcvk0h9qrinxywh21i309xb6-python3.14-bgutil-ytdlp-pot-provider-1.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496700-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/5q6biba1swlqm9ww0lsghl42b37f8pnx-python3.13-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/f3s1x3ibp37sqsnxdbrh3v6rih25qzdb-python3.13-bgutil-ytdlp-pot-provider-1.3.0-dist \
  /nix/store/dicv7lk73pniq2zg2k9n2qmgrnvc8rgf-python3.14-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/agjjniahcfj68bx7zb1w6i279fnrfpbq-python3.14-bgutil-ytdlp-pot-provider-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496700-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/likscq47sm75739g12m0kzai8yphkwnr-python3.13-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/njv1p310jjp2hmxlafmvpl56qnd8b46f-python3.13-bgutil-ytdlp-pot-provider-1.3.0-dist \
  /nix/store/zah747vg4jbkb6i5f44vrbpbccb8m2wv-python3.14-bgutil-ytdlp-pot-provider-1.3.0 \
  /nix/store/dh6r5prxh51hpy3z48b1kwracrbm60z8-python3.14-bgutil-ytdlp-pot-provider-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
