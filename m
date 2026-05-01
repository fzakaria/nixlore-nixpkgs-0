From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfmt: 0.3.9 -> 0.5.2
Date: Fri, 01 May 2026 09:47:30 +0000
Message-ID: <515345.c4358761331@nixpkgs.nixlore.dev>
In-Reply-To: <515345@nixpkgs.nixlore.dev>
References: <515345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515345#issuecomment-4358761331
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515345`
Commit: [`cbf1d507ddbf2ca2acf4750a740fdc96031cc032`](https://github.com/NixOS/nixpkgs/commit/cbf1d507ddbf2ca2acf4750a740fdc96031cc032) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbf1d507ddbf2ca2acf4750a740fdc96031cc032..pull/515345/head))
Merge: [`3243e6baac9e68a9592810497d78ed35d49dc399`](https://github.com/NixOS/nixpkgs/commit/3243e6baac9e68a9592810497d78ed35d49dc399)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25209937374

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515345-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ckrqyja6n01jcdxhfsvyxag3w3f5ivja-dockerfmt-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515345-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xfdvvrwrnhrza4zn53fx31kpzr0j6vxm-dockerfmt-0.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515345-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/prfyd99szmcak4kjzm8iahvy7jcb5sdz-dockerfmt-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515345-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xi823nb3i6kxw4f42j4vk2rvn3k0f9pm-dockerfmt-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dockerfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dockerfmt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dockerfmt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dockerfmt
