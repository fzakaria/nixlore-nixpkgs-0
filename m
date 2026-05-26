From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Tue, 26 May 2026 05:07:52 +0000
Message-ID: <512485.c4540292519@nixpkgs.nixlore.dev>
In-Reply-To: <512485@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#issuecomment-4540292519
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512485`
Commit: [`f1b0388aaa0b2f8d0a884ceb957b89fdbaba7e8a`](https://github.com/NixOS/nixpkgs/commit/f1b0388aaa0b2f8d0a884ceb957b89fdbaba7e8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1b0388aaa0b2f8d0a884ceb957b89fdbaba7e8a..pull/512485/head))
Merge: [`d9a556fa0b960c1de3bcb8ffa2331462ba7aeebc`](https://github.com/NixOS/nixpkgs/commit/d9a556fa0b960c1de3bcb8ffa2331462ba7aeebc)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26433318903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512485-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/alilyrz86yw91hcaw070rww1cl2vcy9f-blivet-gui-2.6.0 \
  /nix/store/j7cx8ill3ilpkj21dm65xd3g0x9wi904-blivet-gui-2.6.0-dist \
  /nix/store/b3jxbjd1z9qc5lqx4s320gzsx04dclck-dracut-111 \
  /nix/store/hkmg371ql1m4sc59gfwkgsm74x6j37sl-python3.13-blivet-3.13.1 \
  /nix/store/81f174darq70i6097vzshbf2fzd0iasn-python3.13-blivet-3.13.1-dist \
  /nix/store/crfczhbc7hfpzphapz17zpr1jyr3n8vr-python3.14-blivet-3.13.1 \
  /nix/store/8v9rx7fzda40ziqkmaxp03w1j6bksg58-python3.14-blivet-3.13.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512485-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r12hbgy3qvl4ck760wa0d81ncwxc4zjl-dracut-111
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- blivet-gui
- dracut
- python313Packages.blivet
- python314Packages.blivet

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
