From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-devtools: init at 0.3.0
Date: Wed, 24 Sep 2025 18:01:58 +0000
Message-ID: <439272.c3330074825@nixpkgs.nixlore.dev>
In-Reply-To: <439272@nixpkgs.nixlore.dev>
References: <439272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439272#issuecomment-3330074825
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439272`
Commit: [`215e3ccdc8cf7cbd682d7459390443e5f33fb5e0`](https://github.com/NixOS/nixpkgs/commit/215e3ccdc8cf7cbd682d7459390443e5f33fb5e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/215e3ccdc8cf7cbd682d7459390443e5f33fb5e0..pull/439272/head))
Merge: [`fb07e3f83134666be12fe4f2f3b14bc726ecfbce`](https://github.com/NixOS/nixpkgs/commit/fb07e3f83134666be12fe4f2f3b14bc726ecfbce)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/17985093201

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439272-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/2iqw6fg7w4ng502bg7hz8nrjz99na2cw-python3.12-colcon-devtools-0.3.0 \
  /nix/store/a7jccbi7dv18n2ng90dvn3lnqjskb3pi-python3.12-colcon-devtools-0.3.0-dist \
  /nix/store/9daajv128bklhliddcrl87z9dasgk4vq-python3.13-colcon-devtools-0.3.0 \
  /nix/store/dafmndrwi228kms3hp1n5nyawmdz0k6r-python3.13-colcon-devtools-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439272-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/1w2s2w0grkahmak9xnm5chzyb9ddp96q-python3.12-colcon-devtools-0.3.0 \
  /nix/store/w6kw1r4k2r8py2kd6wazw88b54g8pvn5-python3.12-colcon-devtools-0.3.0-dist \
  /nix/store/5983jn0xj02rydl6m9gic141q417hxxr-python3.13-colcon-devtools-0.3.0 \
  /nix/store/f8j6c9fgjzml21rhxn6cvxifmhsv6riq-python3.13-colcon-devtools-0.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439272-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/s9chyfzpnblm664zj51p89xbh128pi85-python3.12-colcon-devtools-0.3.0 \
  /nix/store/b3sfpdm2lvj7912y11b967m44m9m7vss-python3.12-colcon-devtools-0.3.0-dist \
  /nix/store/ikw8fvhxycqyc42yb9vm30cmk1q6q0cb-python3.13-colcon-devtools-0.3.0 \
  /nix/store/72vrkf4qd71id11vnbc421skc6kbn3bf-python3.13-colcon-devtools-0.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439272-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/9iy45kcm7mhpa995p2sax9dfvqj08jdy-python3.12-colcon-devtools-0.3.0 \
  /nix/store/i4cl5ls78hh5zdsdgnqlh2kk0gk211sy-python3.12-colcon-devtools-0.3.0-dist \
  /nix/store/xmldnyh2clgz2cdr19xaim95435ma60q-python3.13-colcon-devtools-0.3.0 \
  /nix/store/q94v2rh62r7ifzashp7nd400q2ngql3r-python3.13-colcon-devtools-0.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-devtools
- python312Packages.colcon-devtools.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-devtools
- python312Packages.colcon-devtools.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-devtools
- python312Packages.colcon-devtools.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-devtools
- python312Packages.colcon-devtools.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
