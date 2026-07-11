From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mona-sans: 2.0.23 -> 2.0.27
Date: Sat, 11 Jul 2026 18:43:21 +0000
Message-ID: <540821.c4948334978@nixpkgs.nixlore.dev>
In-Reply-To: <540821@nixpkgs.nixlore.dev>
References: <540821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540821#issuecomment-4948334978
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540821`
Commit: [`b190770adaf5871c9fd46fc96c7cec56af0614ca`](https://github.com/NixOS/nixpkgs/commit/b190770adaf5871c9fd46fc96c7cec56af0614ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b190770adaf5871c9fd46fc96c7cec56af0614ca..pull/540821/head))
Merge: [`00b73340b11be335aa04f3ea3f6d2f311c4c7fa7`](https://github.com/NixOS/nixpkgs/commit/00b73340b11be335aa04f3ea3f6d2f311c4c7fa7)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29163804271/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y81mqdwn10i33m6465kxp54jzk58jfdl-mona-sans-2.0.27 \
  /nix/store/387vsrwwzs8i40pkhyis7r1vcb5pmmfp-mona-sans-2.0.27-webfont
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g291z7l1bjp7vm4jpbj5bbdcdzx2bnyn-mona-sans-2.0.27 \
  /nix/store/3dn4qrfa3wjrh0f10sx2678a9pnbd84l-mona-sans-2.0.27-webfont
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vkn88ngx0nlgx9v1212ih9wjlabmc8j7-mona-sans-2.0.27-webfont \
  /nix/store/r9jgfis8w0wakr04l04hywzgnv92z4hz-mona-sans-2.0.27
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mona-sans

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mona-sans

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mona-sans
