From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.18.0 -> 0.18.1
Date: Thu, 07 May 2026 12:37:27 +0000
Message-ID: <517667.c4397153372@nixpkgs.nixlore.dev>
In-Reply-To: <517667@nixpkgs.nixlore.dev>
References: <517667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517667#issuecomment-4397153372
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517667`
Commit: [`bd924e9a34202b042c25a8e1eac2578a79d0352d`](https://github.com/NixOS/nixpkgs/commit/bd924e9a34202b042c25a8e1eac2578a79d0352d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd924e9a34202b042c25a8e1eac2578a79d0352d..pull/517667/head))
Merge: [`1abffecb515ac04393586355bc9d1aedc4389f5d`](https://github.com/NixOS/nixpkgs/commit/1abffecb515ac04393586355bc9d1aedc4389f5d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25495770877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517667-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6zkvykbl2vpay54j8nnlyss48r78rlwx-mutagen-0.18.1 \
  /nix/store/7s83m53fpyjmyhqkfv3cns0hcc1wl57g-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517667-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mifw0mypxv354clz717s185qpbmysfch-mutagen-0.18.1 \
  /nix/store/79snriw58yij3512a5nj6xm74rb6yrgd-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517667-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qy0ygdqzfs6cjdjwyyh1w7k9pmhy6n1f-mutagen-0.18.1 \
  /nix/store/mmzyxmldwvwz32id10q8n3235p6h3gi5-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517667-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h219wbgjsgw7g5l3k4iw27asqwh9ivlw-mutagen-0.18.1 \
  /nix/store/p9kdnhnn75f6pqxp4sznw8jaa2waksxl-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mutagen
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mutagen
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- mutagen
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- mutagen
- tests.config-nix-unit
