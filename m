From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: 0.101.0 -> 0.103.0
Date: Fri, 27 Nov 2026 03:54:50 +0000
Message-ID: <593938.c7209370240@nixpkgs.nixlore.dev>
In-Reply-To: <593938@nixpkgs.nixlore.dev>
References: <593938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593938#issuecomment-7209370240
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593938`
Commit: [`dd88f1a1c0d89d9bea25c806a832b8416ce55f0d`](https://github.com/NixOS/nixpkgs/commit/dd88f1a1c0d89d9bea25c806a832b8416ce55f0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd88f1a1c0d89d9bea25c806a832b8416ce55f0d..pull/593938/head))
Merge: [`9395b62046e4db4015f4be29a441e8d4807c293b`](https://github.com/NixOS/nixpkgs/commit/9395b62046e4db4015f4be29a441e8d4807c293b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935372741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akd14sv0kk2498g5szbcy675lv5jjlyq-crush-0.103.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6fhkymkim5mks0xx6xwlczq0hgk6n6v-crush-0.103.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crush

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crush

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- crush
