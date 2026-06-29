From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] comlsldd: init at 0-unstable-2026-06-27
Date: Mon, 29 Jun 2026 22:22:37 +0000
Message-ID: <536218.c4837770439@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218#issuecomment-4837770439
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536218`
Commit: [`0002b50f7049d118de97565d6930164e51171b9e`](https://github.com/NixOS/nixpkgs/commit/0002b50f7049d118de97565d6930164e51171b9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0002b50f7049d118de97565d6930164e51171b9e..pull/536218/head))
Merge: [`e079ead776efb829ce3699562884461ab94e8bf5`](https://github.com/NixOS/nixpkgs/commit/e079ead776efb829ce3699562884461ab94e8bf5)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28406030219/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/crap33v5bs5jd42m2l1fdwm75ng0xrq3-python3.13-pylsl-1.18.1 \
  /nix/store/dyarg63rznlkxfwj4scfi0n3jf9q34p7-python3.14-pylsl-1.18.1-dist \
  /nix/store/mwcl6nd486dh3rhq1vh27n8sbcgg78hb-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/mjlqb6990hkn5qnmqbs2h7cfpq19syvh-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/2f7ya9jn1qqr4r7lqc0d42cv1kl437bm-liblsl-1.17.7-unstable-2026-06-17-debug \
  /nix/store/hgg7cc4ajar4rkv8igl78yqxaykgmps1-python3.14-pylsl-1.18.1 \
  /nix/store/fk4nsnjzsmdzd6jpipc3zdlswhhadhkr-python3.13-pylsl-1.18.1-dist \
  /nix/store/hbx2cvqrgpad8iw05m2scbhdgdqb06k3-comlsldd-0-unstable-2026-06-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/i1xqb2k637kpg4n3byhr5islxr81253i-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/i4fzazgs513iizca3ikla3kvg3nl9qm5-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/fw6l7zlmx2as2p898061qhkhm806h982-python3.14-pylsl-1.18.1 \
  /nix/store/717bxcfh3ivikiwc459hqfhhjs33n8j9-python3.13-pylsl-1.18.1 \
  /nix/store/iyvk3x19lwc1a5wr06kpsr83n0gbn5q4-python3.13-pylsl-1.18.1-dist \
  /nix/store/qrmqwf17cpa6sp1jn884msj2z9yf3k04-python3.14-pylsl-1.18.1-dist \
  /nix/store/dpmfxil942r0jj0sg3v53lbbfxwcybx3-comlsldd-0-unstable-2026-06-29 \
  /nix/store/i7ihkxfvb3fha1varib4gs0sld99xljw-liblsl-1.17.7-unstable-2026-06-17-debug
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/n2zjqs5si33bvjl98cwp3lxr05r7362m-python3.13-pylsl-1.18.1 \
  /nix/store/znqhy5wjg3s9zkhi56ggss48qk2i8zqw-comlsldd-0-unstable-2026-06-29 \
  /nix/store/50nkwyb1jsnnarymzf4j06bficwxd9xk-python3.14-pylsl-1.18.1-dist \
  /nix/store/hb5j0jpj1jg7nlwswvh7a04gplbqlf4d-python3.14-pylsl-1.18.1 \
  /nix/store/crlx2j22gix84b3p8d62m3314c5iv4gq-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/jims6955059059067vip423md14bh71r-python3.13-pylsl-1.18.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/z1c1g2fb2jzipswcpvhcpd8hbwyqdds0-python3.14-pylsl-1.18.1-dist \
  /nix/store/lys0a8qpznj9p8fx3n47w37fww9fpfl8-comlsldd-0-unstable-2026-06-29 \
  /nix/store/h8r96vg65asrfv9kyrkr26nrk6czn0cd-python3.14-pylsl-1.18.1 \
  /nix/store/8bnf78vzg0x54370fvri6nsnzkxmj7mf-python3.13-pylsl-1.18.1-dist \
  /nix/store/naysj81ik67az2r0i2m16z9z7k3pm9bn-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/hkjp49a4jj8198g5ws4p2sf8aayqdpbh-python3.13-pylsl-1.18.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl
