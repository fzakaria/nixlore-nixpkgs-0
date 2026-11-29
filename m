From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena: 6.2.0 -> 6.3.0
Date: Sun, 29 Nov 2026 23:44:28 +0000
Message-ID: <595258.c7264690017@nixpkgs.nixlore.dev>
In-Reply-To: <595258@nixpkgs.nixlore.dev>
References: <595258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595258#issuecomment-7264690017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595258`
Commit: [`56aca1f02e6c04a84e13eba87ba3f90d969412ca`](https://github.com/NixOS/nixpkgs/commit/56aca1f02e6c04a84e13eba87ba3f90d969412ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56aca1f02e6c04a84e13eba87ba3f90d969412ca..pull/595258/head))
Merge: [`e3538fde1adb8343471c0ff5c6f33bfa04beff40`](https://github.com/NixOS/nixpkgs/commit/e3538fde1adb8343471c0ff5c6f33bfa04beff40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324429977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smlvnrsddsic1vharwfapvxjm10x8ys7-apache-jena-6.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3ppsfkk90bwi5nzwhji26qxf7f0g7hf-apache-jena-6.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnzsvbw8jbdq8a1s61n7mvrmlkfj83n9-apache-jena-6.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apache-jena

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apache-jena

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apache-jena
