From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.2.2 -> 9.2.3
Date: Tue, 03 Nov 2026 04:11:44 +0000
Message-ID: <582523.c6595248863@nixpkgs.nixlore.dev>
In-Reply-To: <582523@nixpkgs.nixlore.dev>
References: <582523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582523#issuecomment-6595248863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582523`
Commit: [`03b19c7a1178d1c7e2991bcab612a20afe116212`](https://github.com/NixOS/nixpkgs/commit/03b19c7a1178d1c7e2991bcab612a20afe116212) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03b19c7a1178d1c7e2991bcab612a20afe116212..pull/582523/head))
Merge: [`664bf388df7f07ee3bf4abe40b4d06a13ba9f492`](https://github.com/NixOS/nixpkgs/commit/664bf388df7f07ee3bf4abe40b4d06a13ba9f492)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41574863356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzj13jdjgakh0a4kdv77sg8pjnphjprf-function-runner-9.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ac1ihjjdar1jia608zp7gp5zwaa9yivr-function-runner-9.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/irmh8xmi8biiiz67mdsidm5pl34j2bsz-function-runner-9.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- function-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- function-runner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- function-runner
