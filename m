From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genimage: 19 -> 20
Date: Tue, 23 Jun 2026 16:43:05 +0000
Message-ID: <534644.c4781420065@nixpkgs.nixlore.dev>
In-Reply-To: <534644@nixpkgs.nixlore.dev>
References: <534644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534644#issuecomment-4781420065
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534644`
Commit: [`29702ba7667642e7d43b3354b28d6c5dd7a0d28c`](https://github.com/NixOS/nixpkgs/commit/29702ba7667642e7d43b3354b28d6c5dd7a0d28c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29702ba7667642e7d43b3354b28d6c5dd7a0d28c..pull/534644/head))
Merge: [`aebb6d2a1c82045edc04ef739136a274aed7b619`](https://github.com/NixOS/nixpkgs/commit/aebb6d2a1c82045edc04ef739136a274aed7b619)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/28041347573/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fa4sv6qk7bsv5h5yyrf5l44qfavv9zrl-genimage-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/aaqzaq0mmm6yvizsdrcafrz6ss6nn801-genimage-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- genimage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- genimage

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
