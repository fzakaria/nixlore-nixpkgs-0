From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: 4.7.3 -> 4.8.0
Date: Tue, 03 Nov 2026 10:04:59 +0000
Message-ID: <581397.c6600713949@nixpkgs.nixlore.dev>
In-Reply-To: <581397@nixpkgs.nixlore.dev>
References: <581397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581397#issuecomment-6600713949
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581397`
Commit: [`9cc851b7ccc4a6423dbcef793292cd526ad569b3`](https://github.com/NixOS/nixpkgs/commit/9cc851b7ccc4a6423dbcef793292cd526ad569b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cc851b7ccc4a6423dbcef793292cd526ad569b3..pull/581397/head))
Merge: [`c50328bbe63f7a51b730f5dd71a69b2e5aebe448`](https://github.com/NixOS/nixpkgs/commit/c50328bbe63f7a51b730f5dd71a69b2e5aebe448)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41613985024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6yvmk96xggm0j72vbgifg1qwbgxc4m9-weasis-4.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r10mgvm11jidvalha0bq73pia3f4r550-weasis-4.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klm36cjc9dh63nyf9v69cww6ifd31xc6-weasis-4.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- weasis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- weasis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weasis
