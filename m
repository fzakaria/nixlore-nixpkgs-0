From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-platter: 0.8.4 -> 0.8.7
Date: Wed, 21 Oct 2026 04:11:31 +0000
Message-ID: <570986.c6307842716@nixpkgs.nixlore.dev>
In-Reply-To: <570986@nixpkgs.nixlore.dev>
References: <570986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570986#issuecomment-6307842716
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570986`
Commit: [`e16945a37171f2f54052fe1ddba2f352de3343f1`](https://github.com/NixOS/nixpkgs/commit/e16945a37171f2f54052fe1ddba2f352de3343f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e16945a37171f2f54052fe1ddba2f352de3343f1..pull/570986/head))
Merge: [`c7aff4bd7bae5de3cc49bc72ed9becde3e9855da`](https://github.com/NixOS/nixpkgs/commit/c7aff4bd7bae5de3cc49bc72ed9becde3e9855da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39540024747/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8b92bnkk8n38brpx4anhl6ii8ac7sx7-silver-platter-0.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zysjj83mh04xam7dfp2a6l5ny7h91zl8-silver-platter-0.8.5
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 1 package built:

- silver-platter

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 1 package built:

- silver-platter

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter
- silver-platter
