From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.8.2 -> 1.8.3
Date: Wed, 13 May 2026 19:08:50 +0000
Message-ID: <519883.c4444402600@nixpkgs.nixlore.dev>
In-Reply-To: <519883@nixpkgs.nixlore.dev>
References: <519883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519883#issuecomment-4444402600
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519883`
Commit: [`06095519a4dadf15e5a9fc8ab16c60af25181280`](https://github.com/NixOS/nixpkgs/commit/06095519a4dadf15e5a9fc8ab16c60af25181280) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06095519a4dadf15e5a9fc8ab16c60af25181280..pull/519883/head))
Merge: [`066f1c1c4262815bb1546fff5808fed0f4f336ce`](https://github.com/NixOS/nixpkgs/commit/066f1c1c4262815bb1546fff5808fed0f4f336ce)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25820146069

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519883-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/417fq1vhjv019xjg4ybam8xk3aa2gp0x-sngrep-1.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519883-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2dllir781dh8s4cz7vzv8qvl4glhch82-sngrep-1.8.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519883-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/02sn3wvl26h09xj7wjvdx4jpj1ypf2dr-sngrep-1.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519883-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9wj3fvx4b2gmzadn0j47qqwz18pvf79z-sngrep-1.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sngrep
