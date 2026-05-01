From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdl: 0.19.0 -> 0.20.2
Date: Fri, 01 May 2026 08:26:15 +0000
Message-ID: <515331.c4358496468@nixpkgs.nixlore.dev>
In-Reply-To: <515331@nixpkgs.nixlore.dev>
References: <515331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515331#issuecomment-4358496468
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515331`
Commit: [`6074eff3b9f376a93973c240a17e64a915fbe48c`](https://github.com/NixOS/nixpkgs/commit/6074eff3b9f376a93973c240a17e64a915fbe48c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6074eff3b9f376a93973c240a17e64a915fbe48c..pull/515331/head))
Merge: [`a531f88e025ee19196e9a92f12f266d46dab8acd`](https://github.com/NixOS/nixpkgs/commit/a531f88e025ee19196e9a92f12f266d46dab8acd)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25207840852

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515331-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lgs6ijqfd3v89ri3cwzcwbvsv3p5bp56-tdl-0.20.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515331-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1ngaq1z3m705hzl8k0gmbzmq1wifav6s-tdl-0.20.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515331-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/d2g8jklivn3fs4qcymdknm7zqvy4x2yp-tdl-0.20.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515331-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y3cw6d7npb336kf4bv8hyragrn6da9cr-tdl-0.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tdl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tdl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tdl
