From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvs-to-sqlite: 1.3.0 -> 1.3.1
Date: Thu, 30 Apr 2026 18:57:35 +0000
Message-ID: <515124.c4355380287@nixpkgs.nixlore.dev>
In-Reply-To: <515124@nixpkgs.nixlore.dev>
References: <515124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515124#issuecomment-4355380287
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515124`
Commit: [`6af68b9b6e74eb9f4abf8acee1c6958ea705f937`](https://github.com/NixOS/nixpkgs/commit/6af68b9b6e74eb9f4abf8acee1c6958ea705f937) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6af68b9b6e74eb9f4abf8acee1c6958ea705f937..pull/515124/head))
Merge: [`907c18fc42efa21bb5d0534833fa944f3b6e08c2`](https://github.com/NixOS/nixpkgs/commit/907c18fc42efa21bb5d0534833fa944f3b6e08c2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25183474836

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515124-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7070z1y66b42kbr20afw0j3x1ixawnwx-csvs-to-sqlite-1.3.1 \
  /nix/store/cm9237vg41i5v0wwgwldavxr8n1wlils-csvs-to-sqlite-1.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515124-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cxigz64501d10g7597jzsa81sjns36sw-csvs-to-sqlite-1.3.1 \
  /nix/store/wd5n4g11wx8xkssqxlnqy11i3k30ng45-csvs-to-sqlite-1.3.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515124-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g8x2h8r81wyh5bqzgirmk9c3il9iawi9-csvs-to-sqlite-1.3.1 \
  /nix/store/rbhck5kz6m7iqdxhihr2pr6mq6z6nk49-csvs-to-sqlite-1.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515124-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/512mall6kik3ajhxh9bh2wrpgczmgy9y-csvs-to-sqlite-1.3.1 \
  /nix/store/c88ffv68c3l72i6w9jzyqwvp5xsr25bh-csvs-to-sqlite-1.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- csvs-to-sqlite
- csvs-to-sqlite.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- csvs-to-sqlite
- csvs-to-sqlite.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- csvs-to-sqlite
- csvs-to-sqlite.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- csvs-to-sqlite
- csvs-to-sqlite.dist
