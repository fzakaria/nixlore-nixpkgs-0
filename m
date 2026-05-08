From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.23.2 -> 0.24.1
Date: Fri, 08 May 2026 12:54:20 +0000
Message-ID: <518048.c4406557616@nixpkgs.nixlore.dev>
In-Reply-To: <518048@nixpkgs.nixlore.dev>
References: <518048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518048#issuecomment-4406557616
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518048`
Commit: [`2f7dfaa0cb5cb6116d8857f8aeca7d57a84217d1`](https://github.com/NixOS/nixpkgs/commit/2f7dfaa0cb5cb6116d8857f8aeca7d57a84217d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f7dfaa0cb5cb6116d8857f8aeca7d57a84217d1..pull/518048/head))
Merge: [`fbdba020240ee78b53a314fd3d4480f3c423b909`](https://github.com/NixOS/nixpkgs/commit/fbdba020240ee78b53a314fd3d4480f3c423b909)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25556321814

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518048-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ilwg6y85f6b1bx89f1slrja5w80pmxpb-tracee-0.24.1 \
  /nix/store/8kn80bh4lpa3mgaq53j2k1f10aqcl3v9-tracee-0.24.1-lib \
  /nix/store/2lrsz1068vnfwqrd0ccwp49pjvsbd3dv-tracee-0.24.1-share
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518048-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/l4k3xjdcv2lr6hx2hs207jmirc283p3z-tracee-0.24.1 \
  /nix/store/vr8gv4163gw31r1fz3c938p4lsfmh150-tracee-0.24.1-lib \
  /nix/store/hxk66zm9pcfbc0ajs5wxqiv8mq1ik6nc-tracee-0.24.1-share
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tracee
- tracee.lib
- tracee.share

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tracee
- tracee.lib
- tracee.share

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
