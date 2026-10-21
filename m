From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.picodrive: 0-unstable-2026-09-04 -> 0-unstable-2026-09-26
Date: Wed, 21 Oct 2026 20:49:21 +0000
Message-ID: <568664.c6326238231@nixpkgs.nixlore.dev>
In-Reply-To: <568664@nixpkgs.nixlore.dev>
References: <568664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568664#issuecomment-6326238231
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568664`
Commit: [`4cca6a9312cc5ce5dd75536aafe5220953eae938`](https://github.com/NixOS/nixpkgs/commit/4cca6a9312cc5ce5dd75536aafe5220953eae938) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cca6a9312cc5ce5dd75536aafe5220953eae938..pull/568664/head))
Merge: [`7877f0fa1324ee51ae53aca0c9de612dc647ec17`](https://github.com/NixOS/nixpkgs/commit/7877f0fa1324ee51ae53aca0c9de612dc647ec17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39643328512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5866mxjh6ljnzbk96vqladr4zgjq9wsw-libretro-picodrive-0-unstable-2026-09-26 \
  /nix/store/jrl3j8jrgb1ivq64cis9ljcqsqavy4a9-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njygi4y6sg0vg0qcz7biabw48hfqajbq-retroarch-with-cores-1.22.2 \
  /nix/store/nmja8zi6wa7c3g324yl0mn01algkywpv-libretro-picodrive-0-unstable-2026-09-26
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro.picodrive
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro.picodrive
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
