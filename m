From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: 2.5.4 -> 2.5.5
Date: Sat, 09 May 2026 18:41:55 +0000
Message-ID: <518464.c4413396643@nixpkgs.nixlore.dev>
In-Reply-To: <518464@nixpkgs.nixlore.dev>
References: <518464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518464#issuecomment-4413396643
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518464`
Commit: [`03962f8d79c0c689f445763e6efdc049f5210904`](https://github.com/NixOS/nixpkgs/commit/03962f8d79c0c689f445763e6efdc049f5210904) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03962f8d79c0c689f445763e6efdc049f5210904..pull/518464/head))
Merge: [`70d76a4137d94c326af4f948ea6fc04426b16a4c`](https://github.com/NixOS/nixpkgs/commit/70d76a4137d94c326af4f948ea6fc04426b16a4c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25608715125

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518464-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dkc1cdvhhqw0gjl67xp3lg0q0zmrrl7s-goimapnotify-2.5.5 \
  /nix/store/f219dqhd3cgysqldf3421p5qbp8qpgls-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518464-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hgxylgp4g5s9x2zzxgf67y4q6867sqfn-goimapnotify-2.5.5 \
  /nix/store/ycz3jm8m7ddlhmvyxad5sk2rrz7afws7-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518464-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yzq5a5nvxi1f8p76793xcqf1xrlj8fpf-goimapnotify-2.5.5 \
  /nix/store/97dbjrc4230igi4y3dpfbjkj3i2bmd2r-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518464-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9d33b85fcjlmy4fxpv5k3f1m9rk8fcf9-goimapnotify-2.5.5 \
  /nix/store/kapbla15i0nhslcc4p29sd0gpcdklw7i-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- goimapnotify
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- goimapnotify
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- goimapnotify
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- goimapnotify
- tests.config-nix-unit
