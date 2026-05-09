From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rosetta: 0.3.0 -> 0.4.0
Date: Sat, 09 May 2026 18:44:37 +0000
Message-ID: <518468.c4413402379@nixpkgs.nixlore.dev>
In-Reply-To: <518468@nixpkgs.nixlore.dev>
References: <518468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518468#issuecomment-4413402379
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518468`
Commit: [`3be22bf29ac9dc65e8dbc4988888b0b76d011174`](https://github.com/NixOS/nixpkgs/commit/3be22bf29ac9dc65e8dbc4988888b0b76d011174) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3be22bf29ac9dc65e8dbc4988888b0b76d011174..pull/518468/head))
Merge: [`eb55188e4ff39d08538d3ad4f1a7d223c0e8353f`](https://github.com/NixOS/nixpkgs/commit/eb55188e4ff39d08538d3ad4f1a7d223c0e8353f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25608764653

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518468-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6rhfk3knh13b2c06qw5km3zfnh79ph76-ocaml5.4.1-letters-0.4.0 \
  /nix/store/izimjvpzr9jb4zb35b1qi17485kxp430-ocaml5.4.1-mrmime-0.7.0 \
  /nix/store/4146zl1r4mi75nr67qfgjgl3w9f27rwi-ocaml5.4.1-rosetta-0.4.0 \
  /nix/store/q4k95dm0p4b1iy9za0v597mjrik5aclz-ocaml5.4.1-sendmail-0.12.1 \
  /nix/store/zp0adwxlpkxnczq5iav68ggvjpiydh68-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518468-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/acrmha69cps13scc4gmzwggq81vdy81z-ocaml5.4.1-letters-0.4.0 \
  /nix/store/z0shl5wpm7yhkccvj51n3fldkn1h7vgn-ocaml5.4.1-mrmime-0.7.0 \
  /nix/store/k0df5pbcsdpz7fixs3iiizf7pml6xwa7-ocaml5.4.1-rosetta-0.4.0 \
  /nix/store/ni5f87f4i006g66awmiys9l5k5bc6v1m-ocaml5.4.1-sendmail-0.12.1 \
  /nix/store/zcmkddy9vfmqh0mfjc356vawqmmz6bgj-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518468-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/26a271ksi5g7vsrpxfsb57pz5883cb6s-ocaml5.4.1-mrmime-0.7.0 \
  /nix/store/x1rn18dxgrpq7s19fgnh2q71hjharrkm-ocaml5.4.1-rosetta-0.4.0 \
  /nix/store/xd1sfs0sp07v6ljjr6ah0snqkr5fd6cm-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518468-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c7fbki44d59mamrs723sbg5nycg25dys-ocaml5.4.1-letters-0.4.0 \
  /nix/store/xh9ahg37wlhsggfx44l1h3cvmp3a5zmi-ocaml5.4.1-mrmime-0.7.0 \
  /nix/store/dzdn02wl5s9azp17gmf8fgs323bpkj2k-ocaml5.4.1-rosetta-0.4.0 \
  /nix/store/8nc68nzcdsq9g4qdhcyqnj0g6nav16ql-ocaml5.4.1-sendmail-0.12.1 \
  /nix/store/bzi7g0kfcq603i8bdf209nqx0x2w7234-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.rosetta (ocamlPackages_latest.rosetta)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.rosetta (ocamlPackages_latest.rosetta)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)

  :white_check_mark: 3 packages built:

- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.rosetta (ocamlPackages_latest.rosetta)
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mrmime (ocamlPackages_latest.mrmime)
- ocamlPackages.rosetta (ocamlPackages_latest.rosetta)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- tests.config-nix-unit
