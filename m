From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 4.16.0 -> 4.19.0-202505210330
Date: Tue, 21 Oct 2025 04:17:29 +0000
Message-ID: <454083.c3424605333@nixpkgs.nixlore.dev>
In-Reply-To: <454083@nixpkgs.nixlore.dev>
References: <454083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454083#issuecomment-3424605333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454083`
Commit: [`901be7ab9c64d0fff31cc6f2bc4694a1be7b547c`](https://github.com/NixOS/nixpkgs/commit/901be7ab9c64d0fff31cc6f2bc4694a1be7b547c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/901be7ab9c64d0fff31cc6f2bc4694a1be7b547c..pull/454083/head))
Merge: [`2bcb1c1750dfaf21f1e6fd47d50b89094c4b1180`](https://github.com/NixOS/nixpkgs/commit/2bcb1c1750dfaf21f1e6fd47d50b89094c4b1180)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18672331611

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454083-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6ibhcz3clxzkd3mqrzbdnrnwivqxq88-openshift-4.19.0-202505210330
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454083-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfjsj5s6ds22jj39xcrcfca3rlqx6w16-openshift-4.19.0-202505210330
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454083-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arj59vlrwcy6xs3cajkw498haxk4pxcj-openshift-4.19.0-202505210330
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454083-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxix8i1i0al1kj1nbfns1bz5sipq6n86-openshift-4.19.0-202505210330
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openshift

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openshift

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openshift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openshift
