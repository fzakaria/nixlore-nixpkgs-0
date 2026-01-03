From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rosdistro: init at 1.0.1
Date: Sat, 03 Jan 2026 05:04:46 +0000
Message-ID: <465878.c3706710639@nixpkgs.nixlore.dev>
In-Reply-To: <465878@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878#issuecomment-3706710639
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465878`
Commit: [`3eeb812b73fbe928ff1111dc153f664722e862c8`](https://github.com/NixOS/nixpkgs/commit/3eeb812b73fbe928ff1111dc153f664722e862c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eeb812b73fbe928ff1111dc153f664722e862c8..pull/465878/head))
Merge: [`ee67dcd780355d707a086e3421e209c84ec52196`](https://github.com/NixOS/nixpkgs/commit/ee67dcd780355d707a086e3421e209c84ec52196)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20672479454

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/3xgnmxxpy519dlwk1yb35n5sb71ry0jk-python3.13-rosdistro-1.0.1 \
  /nix/store/rxsgz8qw8ps8cparrwskn99860cpgdcb-python3.13-rosdistro-1.0.1-dist \
  /nix/store/nbdjj2k5w06748b3fm2m3qk2bzbilzyw-python3.14-rosdistro-1.0.1 \
  /nix/store/p0vicvq8q6r43mbs923wp47wf7f86b02-python3.14-rosdistro-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/m4cnqwkhcivvagf08lkj1z25s5kg25ww-python3.13-rosdistro-1.0.1 \
  /nix/store/lzynvzwf9a7a1kmr009irhf8y74vqg5z-python3.13-rosdistro-1.0.1-dist \
  /nix/store/sy9dhyz7wy210c38p2m34n5riz0rbxyh-python3.14-rosdistro-1.0.1 \
  /nix/store/vi2ybfpx1m7zyj15s4f530f6sfwd9igi-python3.14-rosdistro-1.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/337qk5svzdqqnn1r03qhz47cc8xlaz24-python3.13-rosdistro-1.0.1 \
  /nix/store/p1b2g97lbq6az09gb3wmfv6jy0mldv62-python3.13-rosdistro-1.0.1-dist \
  /nix/store/rfjdwzykn7k1qqf3llc5gwi87ysrwl0f-python3.14-rosdistro-1.0.1 \
  /nix/store/l4ra7bkmvnwcmmh7n4zbrxwxfhzxla9h-python3.14-rosdistro-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/3x5jphqygzhc029hh1bqmz43dcn8lcd3-python3.13-rosdistro-1.0.1 \
  /nix/store/1nw2pgwsrd6251lj922c8vr478b46my6-python3.13-rosdistro-1.0.1-dist \
  /nix/store/ngvn8w03phc68d68zy2zmp2bndab74fj-python3.14-rosdistro-1.0.1 \
  /nix/store/2icvx8lcanil2idvvl46vc1cf4742m4j-python3.14-rosdistro-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist
