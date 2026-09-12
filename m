From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Sat, 12 Sep 2026 14:45:31 +0000
Message-ID: <562580.c5646596275@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-5646596275
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 562580`
Commit: [`40c570c10ce6923e46587d2ad103d0ca547f977a`](https://github.com/NixOS/nixpkgs/commit/40c570c10ce6923e46587d2ad103d0ca547f977a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40c570c10ce6923e46587d2ad103d0ca547f977a..pull/562580/head))
Merge: [`49603db27076fa4f03e5e21e653a60c9855ea499`](https://github.com/NixOS/nixpkgs/commit/49603db27076fa4f03e5e21e653a60c9855ea499)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/34698822164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/ys2b21cga1l4492krqidpg6xmdjgi29v-rauthy-0-unstable-2026-09-11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/y6xzbb99nr20vgksb44jcnv0yci6xdx1-rauthy-0-unstable-2026-09-11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/jxqh7qv62hla71q7kj8w7hygfhxp5nf7-rauthy-0-unstable-2026-09-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rauthy
