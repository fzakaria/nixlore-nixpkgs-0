From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.22.01 -> 0.22.02
Date: Fri, 06 Nov 2026 04:04:11 +0000
Message-ID: <582699.c6676557824@nixpkgs.nixlore.dev>
In-Reply-To: <582699@nixpkgs.nixlore.dev>
References: <582699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582699#issuecomment-6676557824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582699`
Commit: [`30ff771b8f3da2838e6bc5d854828ccaaf52cbbd`](https://github.com/NixOS/nixpkgs/commit/30ff771b8f3da2838e6bc5d854828ccaaf52cbbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30ff771b8f3da2838e6bc5d854828ccaaf52cbbd..pull/582699/head))
Merge: [`92062ad994fe6f01cbeb7fcbbda2b24d1c7de997`](https://github.com/NixOS/nixpkgs/commit/92062ad994fe6f01cbeb7fcbbda2b24d1c7de997)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42159322076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8dh4ihmpn46lx6fmxmkr9yj1v7fp11b-stress-ng-0.22.02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5q0nnk2hlsig3vccs471jk620lfqxqm-stress-ng-0.22.02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ridbrm8avvdlvygmbf7kj73gxdk4hrc-stress-ng-0.22.02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stress-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stress-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stress-ng
