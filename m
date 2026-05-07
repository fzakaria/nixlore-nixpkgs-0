From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikto: 2.5.0 -> 2.6.0
Date: Thu, 07 May 2026 17:26:49 +0000
Message-ID: <517763.c4399472940@nixpkgs.nixlore.dev>
In-Reply-To: <517763@nixpkgs.nixlore.dev>
References: <517763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517763#issuecomment-4399472940
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517763`
Commit: [`9b5701d81c69a939d2998b06aa7e0863d5bb4de2`](https://github.com/NixOS/nixpkgs/commit/9b5701d81c69a939d2998b06aa7e0863d5bb4de2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b5701d81c69a939d2998b06aa7e0863d5bb4de2..pull/517763/head))
Merge: [`c271c052d9d58d51a9410ebec2bd6349214c2012`](https://github.com/NixOS/nixpkgs/commit/c271c052d9d58d51a9410ebec2bd6349214c2012)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25511216971

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517763-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2gzbf4c8ax886kysj697vxhm15gyc7f9-nikto-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517763-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kma0x3d6rjbrdyk4q6rr16mlrlr2dy0n-nikto-2.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517763-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7ccwmjjh30zpjb0csywz4mdbzp33fflj-nikto-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517763-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fqd97z6ny4pv1bc20v3wlgfaxkw3rpfn-nikto-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nikto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nikto

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nikto

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nikto
