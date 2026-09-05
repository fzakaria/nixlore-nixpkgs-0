From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.49.24 -> 3.50.1
Date: Sat, 05 Sep 2026 20:56:39 +0000
Message-ID: <560321.c5554729621@nixpkgs.nixlore.dev>
In-Reply-To: <560321@nixpkgs.nixlore.dev>
References: <560321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560321#issuecomment-5554729621
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560321`
Commit: [`59f403884ea97c5ca06b3b22fb3e98d3645ca415`](https://github.com/NixOS/nixpkgs/commit/59f403884ea97c5ca06b3b22fb3e98d3645ca415) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59f403884ea97c5ca06b3b22fb3e98d3645ca415..pull/560321/head))
Merge: [`c17a7d31a155fae1eedf6545e136b9f0802a571f`](https://github.com/NixOS/nixpkgs/commit/c17a7d31a155fae1eedf6545e136b9f0802a571f)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/33991332404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2izldqa4hr13k1m5i5jbh0snnmijn0dq-httraqt-1.4.11 \
  /nix/store/ajaq7rc36v9m8cakzd87g0kcxmk09dn5-httrack-3.50.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xddr0wgmygmn0gxxbshn21daxzgwam9y-httraqt-1.4.11 \
  /nix/store/l673qfiimhj0fdckak045lib4mizs61p-httrack-3.50.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zx8d1r7m5vi4pvxsc9qb5jf2cdklv0r7-httrack-3.50.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- httrack
