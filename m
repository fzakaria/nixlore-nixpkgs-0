From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.6.8 -> 7.6.9
Date: Tue, 27 Oct 2026 22:22:01 +0000
Message-ID: <579400.c6455058037@nixpkgs.nixlore.dev>
In-Reply-To: <579400@nixpkgs.nixlore.dev>
References: <579400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579400#issuecomment-6455058037
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579400`
Commit: [`0658bcb9adde089ccbb22627de5b0bf68cb6eebd`](https://github.com/NixOS/nixpkgs/commit/0658bcb9adde089ccbb22627de5b0bf68cb6eebd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0658bcb9adde089ccbb22627de5b0bf68cb6eebd..pull/579400/head))
Merge: [`8f2513a1ff32c1c12746b62572cb5f64a7e47631`](https://github.com/NixOS/nixpkgs/commit/8f2513a1ff32c1c12746b62572cb5f64a7e47631)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/40581446008/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/j9r59v44r82wrjsmmr2h949kzjslxfi1-python3.14-psrpcore-0.3.1 \
  /nix/store/47lkqj65acvaxcrw3acfvw50kswdigs6-python3.13-psrpcore-0.3.1 \
  /nix/store/f1y5q36d4zpmbpk4g5s5rzdnp75ac3f9-ssh-mitm-6.0.1-dist \
  /nix/store/k9hpx145mhkcgr402j684zp9sbn98s83-python3.13-pypsrp-0.9.1-dist \
  /nix/store/9c1yqamyhc1897616vqahjcww2xkvk65-python3.13-pypsrp-0.9.1 \
  /nix/store/gza6p98b3s07axdwwax45v5adxkph1nv-netexec-1.5.1 \
  /nix/store/wgxbph3w7i8zv8045gvp4gyprs8ys97y-python3.13-psrpcore-0.3.1-dist \
  /nix/store/g6ddbppz8615fwgi5xld4iza1gssg24v-piliplus-2.1.6.2-debug \
  /nix/store/wdaq6fs91x90z8ac5nqxvz5zwqvh0vaa-knowsmore-0.1.52 \
  /nix/store/cmabgmn1zzkrhfrisaaxn9xapzs6274b-python3.14-psrpcore-0.3.1-dist \
  /nix/store/93c8a9j56fykkam62j4xbig3xa1lbv7p-python3.14-pypsrp-0.9.1-dist \
  /nix/store/wqai0lqyi0z4z9a5x92gv2dkxmmd9akg-atomic-operator-0.8.5-dist \
  /nix/store/v8y8dxgk4gni4fmb3s95qzvd9ayp4kyn-evil-winrm-py-1.7.0 \
  /nix/store/is9xpgyk0ysnc4likiby6wsqgpjy87lp-piliplus-2.1.6.2-pubcache \
  /nix/store/0da7ppb0pw57zfircg1lcqxca7kp1n5h-powershell-editor-services-4.7.0 \
  /nix/store/g09z2w7l965lanavi4lglkgpcm9jw1hz-piliplus-2.1.6.2 \
  /nix/store/0f4vc5vfr2ap8h4cxfhpc4l03qc0f63c-knowsmore-0.1.52-dist \
  /nix/store/wj0n2cwqadhnrc6j2h6w7kcfzpnhsdsc-python3.14-pypsrp-0.9.1 \
  /nix/store/0jv26xp6xm225l2dhb4z5iyh13wlxmhv-ilspycmd-9.1 \
  /nix/store/slb22l477wfh74irqy1k44nj0g6lbf0g-atomic-operator-0.8.5 \
  /nix/store/dzamsm18yn02ywmqyanrpr0gf104gdwr-ssh-mitm-6.0.1 \
  /nix/store/bkhap308dhcsr43pkafpw8zixsrmzr9f-netexec-1.5.1-dist \
  /nix/store/6vnn11l4igabwmlps2zdgnqd4rdwnqmn-windmill-1.839.0 \
  /nix/store/1mwg4kssxrwr7laz4r36k9sq8r7840q0-evil-winrm-py-1.7.0-dist \
  /nix/store/6nfcfrqqnj6i1qmz7j4da9g3hmlsjwjv-powershell-7.6.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4cpikxsc3frha3n2jzzh99wvbxh4jvsr-powershell-7.6.9 \
  /nix/store/m19m2wlibvz6nqrpskz79qygjiwy40sw-ilspycmd-9.1 \
  /nix/store/lcfjl5inlqwrjw2z3vz90k1l9ly1pq04-atomic-operator-0.8.5 \
  /nix/store/hw2vvp54h8nax8k1pcdwyc11041j8jvq-evil-winrm-py-1.7.0 \
  /nix/store/c0g5chx1y7kqxxw0ysh0aal4ji4m841z-python3.14-pypsrp-0.9.1-dist \
  /nix/store/h6zqw0symxkaxj2fgzmg4fwzlyshc94g-piliplus-2.1.6.2-pubcache \
  /nix/store/hljynq8inb7fn890pcgamvmnnr3h3qn9-evil-winrm-py-1.7.0-dist \
  /nix/store/vkwjqa6r8fca2aas5ld1s2dk2w0nril2-atomic-operator-0.8.5-dist \
  /nix/store/4h2xijh6pcdnsfnnmld4m21mgwjn5wcy-windmill-1.839.0 \
  /nix/store/brhfrjmvg1c7rsmgp0fsdmd53f5hp0ja-python3.14-pypsrp-0.9.1 \
  /nix/store/cqnaaqkgwmimr6wlbn4db0z982g0gm44-python3.13-pypsrp-0.9.1-dist \
  /nix/store/ivynjsjmhawvm4q539796l0l4z87z7bj-piliplus-2.1.6.2-debug \
  /nix/store/xahvic5sdvbqzqrgfka1plr6armyxyyh-ssh-mitm-6.0.1 \
  /nix/store/zcj2dll0mirr7zs40a6nvhwhvjw7hzax-knowsmore-0.1.52-dist \
  /nix/store/m9sr37mhfwks0sxmjjrlmqzsbkwi8s7p-python3.14-psrpcore-0.3.1 \
  /nix/store/617m6y11b4dls7diwg7awc25zwxlfcls-knowsmore-0.1.52 \
  /nix/store/fp2j0v0m6p98xj9inzfc38gyzf15rl69-python3.14-psrpcore-0.3.1-dist \
  /nix/store/yya0dkfawn6wrjfdhhi2g12qvjvgszrf-powershell-editor-services-4.7.0 \
  /nix/store/iddl07rb8raard11j2ybdwkmir187hi8-ssh-mitm-6.0.1-dist \
  /nix/store/3s8cnw133msghsywwn59hhfyz613sqp3-netexec-1.5.1 \
  /nix/store/2z31f5yfhlsxa5hyc8wwcmvc1197s1yq-netexec-1.5.1-dist \
  /nix/store/m8wkhzaj7g53z7cb0cmw4j75i2fdpk62-piliplus-2.1.6.2 \
  /nix/store/zxj88yj1fgjwkakv6xlff8knlmjvx1by-python3.13-psrpcore-0.3.1-dist \
  /nix/store/p8yr0ynq7nbkqy5ygh6lf1lyshwf827m-python3.13-psrpcore-0.3.1 \
  /nix/store/flyib2isrbg9qd8jdm4s5cv7yc4j4gmi-python3.13-pypsrp-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/5nw8p1zrqnzmka633diyk2lgy17ic6ww-powershell-editor-services-4.7.0 \
  /nix/store/hx0gqai3qzgah05nmzdv1d87vnz1qkf9-powershell-7.6.9
```
---
### `x86_64-linux`
:white_check_mark: 14 packages built:

- ilspycmd
- atomic-operator
- knowsmore
- evil-winrm-py
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- netexec
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- python313Packages.pypsrp
- windmill
- piliplus

---
### `aarch64-linux`
:white_check_mark: 14 packages built:

- ilspycmd
- atomic-operator
- knowsmore
- evil-winrm-py
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- netexec
- python314Packages.psrpcore
- python314Packages.pypsrp
- python313Packages.pypsrp
- ssh-mitm
- windmill
- piliplus

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ilspycmd
:white_check_mark: 2 packages built:

- powershell
- powershell-editor-services
