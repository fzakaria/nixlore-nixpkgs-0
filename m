From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnote: init at 0.1.3
Date: Sun, 26 Apr 2026 10:49:19 +0000
Message-ID: <512095.c4321852116@nixpkgs.nixlore.dev>
In-Reply-To: <512095@nixpkgs.nixlore.dev>
References: <512095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512095#issuecomment-4321852116
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512095`
Commit: [`1640ad0ea9ad1ab094b1a7a588e62c63442accce`](https://github.com/NixOS/nixpkgs/commit/1640ad0ea9ad1ab094b1a7a588e62c63442accce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1640ad0ea9ad1ab094b1a7a588e62c63442accce..pull/512095/head))
Merge: [`836c03564dde69fcc2170c1687cff2f07286aca8`](https://github.com/NixOS/nixpkgs/commit/836c03564dde69fcc2170c1687cff2f07286aca8)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24954707590

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512095-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/98ig8jh0frwz68qjxyrrzvxfbpmvnrzx-nnote-0.1.3 \
  /nix/store/h0rgwdwclmjl2707a1qvv9bpsndkxxkf-nnote-0.1.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512095-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cphbx3z7rinyyxg46asxg88h9cpz58n7-nnote-0.1.3 \
  /nix/store/agiyrm6nwdc80adla40plb8y2a33npcl-nnote-0.1.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512095-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y8c77nrs7ajz19gvasakzw3pg5v4dykv-nnote-0.1.3 \
  /nix/store/5l6j885s95k9zia264cz2ic0j168gwwk-nnote-0.1.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512095-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yqir4s9gf4932fvxsxsrkwi9r1mbhxj8-nnote-0.1.3 \
  /nix/store/kj6dr98b167jpqw1vj1nalb5rwgavj63-nnote-0.1.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nnote
- nnote.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nnote
- nnote.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nnote
- nnote.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nnote
- nnote.dist
