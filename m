From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-storage: 24.0.1 -> 25.3.0
Date: Mon, 26 Oct 2026 22:20:04 +0000
Message-ID: <524114.c6428689298@nixpkgs.nixlore.dev>
In-Reply-To: <524114@nixpkgs.nixlore.dev>
References: <524114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524114#issuecomment-6428689298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524114`
Commit: [`3dcb70a6e83cafbdd8a45c3f491ff2105e172199`](https://github.com/NixOS/nixpkgs/commit/3dcb70a6e83cafbdd8a45c3f491ff2105e172199) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3dcb70a6e83cafbdd8a45c3f491ff2105e172199..pull/524114/head))
Merge: [`99c07d43da82db74d0c5242c2a3df3fba327c978`](https://github.com/NixOS/nixpkgs/commit/99c07d43da82db74d0c5242c2a3df3fba327c978)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40403786291/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pcglcs6j2s29r2wpig4fm8bnk3i0751-python3.13-azure-mgmt-storage-25.3.0 \
  /nix/store/sdmrqb4gvq60i2k5k13723axzcvjxvqh-prowler-5.45.0 \
  /nix/store/p4n9fqiz26wx6lfgfkyj925747wnamhg-prowler-5.45.0-dist \
  /nix/store/l3xcac2svbgbrp3cgmndm92i5dfdnypy-scoutsuite-5.14.0-dist \
  /nix/store/7g75690kx77n8sklv2val4x9vraymk58-python3.14-azure-mgmt-storage-25.3.0 \
  /nix/store/77kw4rz1ypkv2ahi0jyilkd44s0f7kza-python3.13-azure-mgmt-storage-25.3.0-dist \
  /nix/store/y04acfgwgpzy96iysxkag1qpxb8sdkvb-azurefox-1.5.0 \
  /nix/store/q60yd8f0xdnm1s2g2s9pyallk7lh2q70-scoutsuite-5.14.0 \
  /nix/store/p32a3k5k9ffka9h3949rhjjhc5s4z3rb-python3.14-azure-mgmt-storage-25.3.0-dist \
  /nix/store/p08ylp3kwzngdq1dxrn5g2mn5yyayw0d-azurefox-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1k7drjmpknc2i8m2jaj4wrb7cy9ps02-azurefox-1.5.0-dist \
  /nix/store/97ln5xc68gqn78fm008gzf03h5ib34my-azurefox-1.5.0 \
  /nix/store/n9m6ngxqqnp7xsz5574hc7y19cjbyncy-scoutsuite-5.14.0-dist \
  /nix/store/wyvv9bw2s241hf1zyp8g2s288zvk40dc-scoutsuite-5.14.0 \
  /nix/store/0rhsjh749yld5mjwy0lqffc1wb33za8f-python3.14-azure-mgmt-storage-25.3.0-dist \
  /nix/store/lsyx4g9vygl08k0dfr9c61pa479ikkk9-python3.13-azure-mgmt-storage-25.3.0 \
  /nix/store/a28mz6zzjzmn5kwbz4w6prm33bi28nli-prowler-5.45.0-dist \
  /nix/store/w9s3sxa7wzay6180bgp71xkrcrsd9z53-prowler-5.45.0 \
  /nix/store/60ncn6hn65cajm9gyjilsxis11gj84i2-python3.14-azure-mgmt-storage-25.3.0 \
  /nix/store/lbwm8x08s1kxrb0y2v1h76k4mmxb3jwq-python3.13-azure-mgmt-storage-25.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjjq03wd6xksi257ryjmqv02v65y4h91-azurefox-1.5.0 \
  /nix/store/50p7229m2k7hbnxbp6js4vqbspb8rpss-scoutsuite-5.14.0 \
  /nix/store/y0mc93px7s9yhbxahrbakhh1mfdjmajr-prowler-5.45.0-dist \
  /nix/store/i1q1pklphgr8kfa3hmz3w3p3bksa6z7i-prowler-5.45.0 \
  /nix/store/z5i02csma3h918zq1g69p316rs72vfa3-scoutsuite-5.14.0-dist \
  /nix/store/bprh2s10kkkdgp6qq23gv6bphnn3f2k7-python3.13-azure-mgmt-storage-25.3.0 \
  /nix/store/xabw1nfqc1j6sd4hlwvivylxjqbalmgp-python3.14-azure-mgmt-storage-25.3.0-dist \
  /nix/store/jbm6fb6jz8gkh53dv6w22b1sylpc00vx-python3.14-azure-mgmt-storage-25.3.0 \
  /nix/store/m7cx18sc90j12f9p4sb8ksf3jc29jzqr-python3.13-azure-mgmt-storage-25.3.0-dist \
  /nix/store/apgq9rq70s48gzxz6jxvl55xf1jlhyhj-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.azure-mgmt-storage
- azurefox
- python314Packages.azure-mgmt-storage
- scoutsuite
- prowler

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.azure-mgmt-storage
- azurefox
- python314Packages.azure-mgmt-storage
- scoutsuite
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage
- scoutsuite
