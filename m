From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux9s: 1.5.2 -> 1.5.4
Date: Sat, 21 Nov 2026 23:30:44 +0000
Message-ID: <591171.c7070921398@nixpkgs.nixlore.dev>
In-Reply-To: <591171@nixpkgs.nixlore.dev>
References: <591171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591171#issuecomment-7070921398
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591171`
Commit: [`4abff6bde435c5cb19ebc2a9fcd1fa435ffd6a00`](https://github.com/NixOS/nixpkgs/commit/4abff6bde435c5cb19ebc2a9fcd1fa435ffd6a00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4abff6bde435c5cb19ebc2a9fcd1fa435ffd6a00..pull/591171/head))
Merge: [`4233c5f40a4bd5f483efa55ee7d64caf5f90ccd9`](https://github.com/NixOS/nixpkgs/commit/4233c5f40a4bd5f483efa55ee7d64caf5f90ccd9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44959939689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzflkaf5wq9v1k7bdzzlc0aw1c5y5grp-flux9s-1.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzklvr7017m8mfcrzliavl6gwrs154ks-flux9s-1.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flux9s

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flux9s

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flux9s
