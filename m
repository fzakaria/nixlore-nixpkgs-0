From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_tmpdir: 0.09 -> 0.11
Date: Sun, 20 Sep 2026 08:18:08 +0000
Message-ID: <565166.c5748626004@nixpkgs.nixlore.dev>
In-Reply-To: <565166@nixpkgs.nixlore.dev>
References: <565166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565166#issuecomment-5748626004
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565166`
Commit: [`f6dd19830d37715a1b1315e278321c06661ed7dc`](https://github.com/NixOS/nixpkgs/commit/f6dd19830d37715a1b1315e278321c06661ed7dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6dd19830d37715a1b1315e278321c06661ed7dc..pull/565166/head))
Merge: [`b7433c6e0130f79818c80777229f2a0026c9692d`](https://github.com/NixOS/nixpkgs/commit/b7433c6e0130f79818c80777229f2a0026c9692d)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35499012774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2519kblmfgwclfkzbnkb2y8lgbwgrv9j-pam_tmpdir-0.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8z5z601aqavz0qcyiqx9x7qmwiw6pj9v-pam_tmpdir-0.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pam_tmpdir

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pam_tmpdir

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
