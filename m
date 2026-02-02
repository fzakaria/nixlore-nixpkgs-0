From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: init at 0.7.0
Date: Mon, 02 Feb 2026 17:48:03 +0000
Message-ID: <486338.c3836735946@nixpkgs.nixlore.dev>
In-Reply-To: <486338@nixpkgs.nixlore.dev>
References: <486338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486338#issuecomment-3836735946
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486338`
Commit: [`8beb75b73a94dac3e1baa63b165be8beaf3d4cd2`](https://github.com/NixOS/nixpkgs/commit/8beb75b73a94dac3e1baa63b165be8beaf3d4cd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8beb75b73a94dac3e1baa63b165be8beaf3d4cd2..pull/486338/head))
Merge: [`4fd64a9a853a5ff985710fea6ee2009c38fd0487`](https://github.com/NixOS/nixpkgs/commit/4fd64a9a853a5ff985710fea6ee2009c38fd0487)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21600787018

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486338-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylxifq40jpj27p3sx9grxahb3j8bgsg6-jsongrep-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486338-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/698jj1bgwcyvcwgdam28pqx5bp1vp198-jsongrep-0.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486338-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a3wln2l784bl28006yalxmfw8ypm453x-jsongrep-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486338-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mwy43xc9gbpggfmp0wb20dlp37bi0iw-jsongrep-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsongrep
