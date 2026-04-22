From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Wed, 22 Apr 2026 19:21:30 +0000
Message-ID: <512485.c4299286941@nixpkgs.nixlore.dev>
In-Reply-To: <512485@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#issuecomment-4299286941
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512485`
Commit: [`2d04d238b621b2f77fc369fb7f273584f5a025b5`](https://github.com/NixOS/nixpkgs/commit/2d04d238b621b2f77fc369fb7f273584f5a025b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d04d238b621b2f77fc369fb7f273584f5a025b5..pull/512485/head))
Merge: [`f619f255c63e0ea0956d8c87f712af1ee6bcd912`](https://github.com/NixOS/nixpkgs/commit/f619f255c63e0ea0956d8c87f712af1ee6bcd912)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24797768528

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512485-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pzhymblblgw81a4xipl5yywjckh2l74w-blivet-gui-2.6.0 \
  /nix/store/1rhyjagrw33s990lazxacp8sfvr78cip-blivet-gui-2.6.0-dist \
  /nix/store/lj851687j5sqpisqqsg0ldp8jxjvc21k-dracut-110 \
  /nix/store/ddp5zjj3naji7hj1040a4kqb99wyc79n-python3.13-blivet-3.13.1 \
  /nix/store/jmzc3cnjjnl4syqz7isbs9mhqd0f156r-python3.13-blivet-3.13.1-dist \
  /nix/store/pliwnc0n207x996qmc20k7gdgfrxyihx-python3.14-blivet-3.13.1 \
  /nix/store/z7144vhh2lnhxi10iy91xxb71pj8vydb-python3.14-blivet-3.13.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512485-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s5fx815a1sm3i66di2zi8shnf4x50rgb-dracut-110
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- blivet-gui
- blivet-gui.dist
- dracut
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dracut

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
