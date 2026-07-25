From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.12.2 -> 3.12.3
Date: Sat, 25 Jul 2026 09:36:05 +0000
Message-ID: <545547.c5078005409@nixpkgs.nixlore.dev>
In-Reply-To: <545547@nixpkgs.nixlore.dev>
References: <545547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545547#issuecomment-5078005409
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 545547`
Commit: [`c2ce3cdea79f953b4f7a975f649883655dd7ed19`](https://github.com/NixOS/nixpkgs/commit/c2ce3cdea79f953b4f7a975f649883655dd7ed19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2ce3cdea79f953b4f7a975f649883655dd7ed19..pull/545547/head))
Merge: [`5c32cff862015947b713ab96fef19d2f4f5e8a1d`](https://github.com/NixOS/nixpkgs/commit/5c32cff862015947b713ab96fef19d2f4f5e8a1d)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30152898838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/l21gkcdfvspc961l7pzvlaf94km05j5j-algol68g-3.12.3-doc \
  /nix/store/qg36g8qmjl8lhfa5mm9wkdy0v7hn5ryk-algol68g-3.12.3-man \
  /nix/store/vbsdpmk3xf1a81xnf1rawajifs0pvry2-algol68g-3.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xvjgc5bh5rb8myb6s77blrmxic6q24im-algol68g-3.12.3-man \
  /nix/store/175m19fbsdysnifpgf5402yv3znxbshd-algol68g-3.12.3 \
  /nix/store/w3y678xy62wh0if1s9zxn2y6bhrnsn36-algol68g-3.12.3-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fkb8rpm2hi4zqg7zzzq8h0l0adma52fh-algol68g-3.12.3-doc \
  /nix/store/8jic93xhdca8div3qrl5v25agq1sv491-algol68g-3.12.3 \
  /nix/store/3g9q6gpjykb0jsd0hlhm5g53izlnc50n-algol68g-3.12.3-man
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- algol68g

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- algol68g

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- algol68g
