From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: 1.4 -> 1.9
Date: Mon, 27 Apr 2026 14:23:29 +0000
Message-ID: <514034.c4327751965@nixpkgs.nixlore.dev>
In-Reply-To: <514034@nixpkgs.nixlore.dev>
References: <514034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514034#issuecomment-4327751965
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514034`
Commit: [`23ab3d422950771d8fe7b466afe80c745f3b7e6a`](https://github.com/NixOS/nixpkgs/commit/23ab3d422950771d8fe7b466afe80c745f3b7e6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23ab3d422950771d8fe7b466afe80c745f3b7e6a..pull/514034/head))
Merge: [`1aa71919426b81af900d04cb787de2fa9c176ad0`](https://github.com/NixOS/nixpkgs/commit/1aa71919426b81af900d04cb787de2fa9c176ad0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25000154114

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514034-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k4k17iwkdma8p2z5azc149ca5qfbwzzq-rsbkb-1.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514034-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9g871pmg4k7qix3wlgbs9kwfchrsr89j-rsbkb-1.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514034-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/siw7bzh0yyi3gc7yd3jsp9f3xsdkiaqi-rsbkb-1.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514034-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kqq4xpr2j4xkl6lbaiajvy7fa5kc4a3h-rsbkb-1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rsbkb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rsbkb

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsbkb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsbkb
