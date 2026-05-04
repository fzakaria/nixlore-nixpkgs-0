From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Mon, 04 May 2026 05:24:48 +0000
Message-ID: <516334.c4368489922@nixpkgs.nixlore.dev>
In-Reply-To: <516334@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#issuecomment-4368489922
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516334`
Commit: [`0f4d08dda10a8107f4c74afbb78c9f08a5015648`](https://github.com/NixOS/nixpkgs/commit/0f4d08dda10a8107f4c74afbb78c9f08a5015648) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f4d08dda10a8107f4c74afbb78c9f08a5015648..pull/516334/head))
Merge: [`73c4c92535b234e029ad052640f1fb54c9a118fe`](https://github.com/NixOS/nixpkgs/commit/73c4c92535b234e029ad052640f1fb54c9a118fe)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25302408812

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516334-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/55mm21nilsqmlpybmihahj148j7qalw9-esh-0.3.2 \
  /nix/store/xpydcp33c3qs4pnrgw4wn8mm4a9b16c7-yadm-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516334-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v2ikgrdc0py2z4h2s9kmq05xl92mghg6-esh-0.3.2 \
  /nix/store/ax98z1f2anj3m8js5vhfi0sq8ib1wnah-yadm-3.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516334-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nagxqahvi5vy06wm91iwjfnrhxb8kmxy-esh-0.3.2 \
  /nix/store/74rnbi24z2ksl31f8z1lj434x8khnxa6-yadm-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516334-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8x96vciszlrrsrd85rsi8pkmg5z12p0a-esh-0.3.2 \
  /nix/store/8g9in6c98njhsdvg2n21q5ky0167fglg-yadm-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- esh
- yadm

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- esh
- yadm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- esh
- yadm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- esh
- yadm
