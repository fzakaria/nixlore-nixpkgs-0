From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phan: 6.0.7 -> 6.0.11
Date: Tue, 20 Oct 2026 04:33:13 +0000
Message-ID: <576227.c6283445883@nixpkgs.nixlore.dev>
In-Reply-To: <576227@nixpkgs.nixlore.dev>
References: <576227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576227#issuecomment-6283445883
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 576227`
Commit: [`6fe09ebd38cf33e6821253302b169c6aca560b42`](https://github.com/NixOS/nixpkgs/commit/6fe09ebd38cf33e6821253302b169c6aca560b42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fe09ebd38cf33e6821253302b169c6aca560b42..pull/576227/head))
Merge: [`9e352e09c9b1cca16d97da7d93519104abb8c69c`](https://github.com/NixOS/nixpkgs/commit/9e352e09c9b1cca16d97da7d93519104abb8c69c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39367919044/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5f3ykpbzryl1lcggg27jbhm3isf74wj-phan-6.0.11 \
  /nix/store/5gzd3i8g5ccj1mb1n85nl58dc5c0raqf-phan-6.0.11 \
  /nix/store/6zm38qj42krw0vr34ni2sj479ag321hg-phan-6.0.11 \
  /nix/store/34byymxf9kmwn6xd144rda460k9wj29h-phan-6.0.11 \
  /nix/store/8z6jn92hsbqxj8wh4hr1qg8ar1hyz42a-phan-6.0.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybps6fgiiw0lgyynmh9r145xkn0j7f66-phan-6.0.11 \
  /nix/store/3gfrgwi3n4p78j5r0y8p6c7kvw57m7sw-phan-6.0.11 \
  /nix/store/8534a4n9jix0j4974ppghscwp2838nk6-phan-6.0.11 \
  /nix/store/h38bhqdg06mb88b3x33jshjkgi1cbmpy-phan-6.0.11 \
  /nix/store/d3yzwxl9rkanmqxr3aw88q51mdlnsmi9-phan-6.0.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kd3vgl6a6h8f7jn00xrr843r6zwm4x4-phan-6.0.11 \
  /nix/store/iw8jaliijs0cix2q54abwx16rdccrfgz-phan-6.0.11 \
  /nix/store/5bhnr1hbz3490jmz278ypy98rq7cbqxn-phan-6.0.11 \
  /nix/store/xga8zfsw84735717fi4wz1k5iafwcrsa-phan-6.0.11 \
  /nix/store/06a37pzy20ccivcqsn28cxj59f9fc837-phan-6.0.11
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- php83Packages.phan
- phpPackages.phan (php85Packages.phan)
- php86Packages.phan
- php82Packages.phan
- php84Packages.phan

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- php84Packages.phan
- php83Packages.phan
- php86Packages.phan
- php82Packages.phan
- phpPackages.phan (php85Packages.phan)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- php82Packages.phan
- php83Packages.phan
- php84Packages.phan
- phpPackages.phan (php85Packages.phan)
- php86Packages.phan
