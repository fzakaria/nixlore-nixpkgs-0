From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: introduce patch to fix crashing issue
Date: Sun, 20 Jul 2025 21:05:30 +0000
Message-ID: <427003.c3094794419@nixpkgs.nixlore.dev>
In-Reply-To: <427003@nixpkgs.nixlore.dev>
References: <427003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427003#issuecomment-3094794419
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427003`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16404117431

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427003-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xpnwmrbsak154h4163wqyng7j9lvbmmv-gimp-with-plugins-3.0.4 \
  /nix/store/2gswyzc2vh40zgna256h5jyr88xm7wy0-gimp-3.0.4 \
  /nix/store/4hm3m2wkdi34qm0lq4073y85acr2a3ps-gimp-3.0.4-dev \
  /nix/store/ls4ny5pvisxxn3lp2xc5m2lji42mzhi3-gimp-3.0.4-devdoc \
  /nix/store/fib4zsf0y4jkf55rhgyg7l15qc4j4fcd-gmic-qt-gimp-3.5.0 \
  /nix/store/ndcvrv5dim48js366ijmn2ppx4c8cpi3-gimp-plugin-Lightning
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427003-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/gir37vr9ppmg65456w4kfz8dc3kmzdl8-gimp-3.0.4 \
  /nix/store/gw48254g9kfa47g84gzr28rcyvfcvpp7-gimp-with-plugins-3.0.4 \
  /nix/store/jbfss6005hamd6ynhh57n66z0cqhdxsn-gimp-3.0.4-dev \
  /nix/store/nycc13in0dw21da7ldl0alkmjhnyb222-gimp-3.0.4-devdoc \
  /nix/store/8lx6fnlfnz67b80v4mfgn40hwxdp4bfm-gmic-qt-gimp-3.5.0 \
  /nix/store/nxb7s03x715z7gqvfjh0dp3ddki3xwag-gimp-plugin-Lightning
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
