From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: 13.43 -> 13.45
Date: Sat, 07 Nov 2026 06:50:00 +0000
Message-ID: <584280.c6703566579@nixpkgs.nixlore.dev>
In-Reply-To: <584280@nixpkgs.nixlore.dev>
References: <584280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584280#issuecomment-6703566579
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584280`
Commit: [`85b64298ca2d6a25d39c1cb018e4e19b5a255e3e`](https://github.com/NixOS/nixpkgs/commit/85b64298ca2d6a25d39c1cb018e4e19b5a255e3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85b64298ca2d6a25d39c1cb018e4e19b5a255e3e..pull/584280/head))
Merge: [`8c50fca710190c051a42176e878581483df18101`](https://github.com/NixOS/nixpkgs/commit/8c50fca710190c051a42176e878581483df18101)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348454957/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngpfbnn83nw265fsnl0gg4c5xz6vyjzf-flacon-13.0.2 \
  /nix/store/v5gsgyzwdblrxzyxwvy721js3k747jpg-monkeys-audio-13.45 \
  /nix/store/x3b3k4qrzns7c262ixwb7q79693n4dnh-perl5.42.3-slimserver-9.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzmp11vykd54b1l4hx7wsdf399grmhm3-perl5.42.3-slimserver-9.1.1 \
  /nix/store/cpdajc2pjrfbwlrrirqwh7dvdhcc4phv-monkeys-audio-13.45 \
  /nix/store/0zm1cki61ndc33m8dz7j5mgk459mjr6i-flacon-13.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwn45rpwkplc8jrzq9inkkjdj6hh761r-monkeys-audio-13.45
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- monkeys-audio
- slimserver
- flacon

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- monkeys-audio
- slimserver
- flacon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monkeys-audio
