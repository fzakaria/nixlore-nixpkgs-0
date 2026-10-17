From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bidsschematools: 2.0.0 -> 2.0.1
Date: Sat, 17 Oct 2026 21:19:01 +0000
Message-ID: <575369.c6241256705@nixpkgs.nixlore.dev>
In-Reply-To: <575369@nixpkgs.nixlore.dev>
References: <575369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575369#issuecomment-6241256705
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575369`
Commit: [`565987b0085a9dba384dbeec45e30bb4bf231d1a`](https://github.com/NixOS/nixpkgs/commit/565987b0085a9dba384dbeec45e30bb4bf231d1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/565987b0085a9dba384dbeec45e30bb4bf231d1a..pull/575369/head))
Merge: [`0eba3c0da94f1da0c39b04b2f68f3e75acee5bfc`](https://github.com/NixOS/nixpkgs/commit/0eba3c0da94f1da0c39b04b2f68f3e75acee5bfc)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39069621959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/hvif6m3zhqk0hg53zxyh06cngsgh84j5-python3.14-niworkflows-1.14.4 \
  /nix/store/wj8ldxad1nqwvrjd6ds4pw3vl4wxdi3x-python3.14-templateflow-25.1.2 \
  /nix/store/1ixj61nv0b0ariazabxqjbw39mdschz2-python3.13-pybids-0.22.0-dist \
  /nix/store/zdyf8c46i9cr2q7imqisziv271l49sbh-python3.13-bids-validator-1.14.7.post0-dist \
  /nix/store/69fkdqdb0byqpw76hbb9pf3134sfl5c3-python3.14-templateflow-25.1.2-dist \
  /nix/store/w1ywg2ia24w638rdra4kmha6sl6dvpcg-python3.14-bidsschematools-2.0.1 \
  /nix/store/3dq639py7p9b0nvvw9vsb61y24jwy8sq-python3.13-bids-validator-1.14.7.post0 \
  /nix/store/i9k2z1q0110xqamz0fh1vccrrfjrgp42-python3.14-niworkflows-1.14.4-dist \
  /nix/store/02jncrfq3bd69bx8ga7c32clgrk3lnnp-python3.13-bidsschematools-2.0.1 \
  /nix/store/8wkvrw55f8dqcl2gzd6ldjzmrg6wqfi9-python3.14-bidsschematools-2.0.1-dist \
  /nix/store/ld56nqwpvgik1kw8by5zx1c7wa48kpvz-python3.13-niworkflows-1.14.4 \
  /nix/store/97kmg6lsk5xw1axwdqm2byl5vw58wlab-python3.14-bids-validator-1.14.7.post0-dist \
  /nix/store/fb4z5jbgd6wy7l2h6mhfmhnp3pkaqxxh-python3.13-templateflow-25.1.2-dist \
  /nix/store/mrinjfmzdg4nwrhp0hiya7c2ynbx7cnd-python3.14-pybids-0.22.0 \
  /nix/store/xf6azznwxsvvc5ac5mwbyablm72d680l-python3.14-bids-validator-1.14.7.post0 \
  /nix/store/jkzcly4y3xyjggg27j2h85phc9wwvi0v-python3.13-templateflow-25.1.2 \
  /nix/store/ahf87vam71sff5lhwhwzvamfvh3nfq6r-python3.14-pybids-0.22.0-dist \
  /nix/store/yzql0wsm0jx37mfw5llbwz9vm1r7w8ax-python3.13-pybids-0.22.0 \
  /nix/store/7jpqik1bavwdjvc0kxn1n0491nw0d2pb-python3.13-bidsschematools-2.0.1-dist \
  /nix/store/sspn3ra956gmjir0hg2magdxrkq7wnx9-python3.13-niworkflows-1.14.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/2lvn217y9ypvb6cbv8gwrxl78x6sg4s8-python3.14-templateflow-25.1.2-dist \
  /nix/store/w1cf7c0rx346bjmmn7ihj2kdcm336aiz-python3.14-niworkflows-1.14.4 \
  /nix/store/jbgjvrwraf775az47607khrri2lj8wmm-python3.13-niworkflows-1.14.4-dist \
  /nix/store/b0s41hk06kfnj802m7bminwckckvahkf-python3.13-bids-validator-1.14.7.post0-dist \
  /nix/store/zjyzvd7zzmhypf793nji9xabmnpkhafn-python3.13-niworkflows-1.14.4 \
  /nix/store/bakqqlzbkwyzqrcs1wnsjfs0s0x76jd8-python3.14-templateflow-25.1.2 \
  /nix/store/9j3zzfkjnd03w07rxpv0h8f9vlfagfjm-python3.13-pybids-0.22.0 \
  /nix/store/0pw9lvy5yrys5yxqr60hf4m25jzqgcd4-python3.14-niworkflows-1.14.4-dist \
  /nix/store/v2g2z35nx2pcv7dchd14vhi5v0afdwlp-python3.13-bidsschematools-2.0.1-dist \
  /nix/store/3655limn9sdq03nwyjh5gb887jpkdqd1-python3.14-bidsschematools-2.0.1 \
  /nix/store/jsqfb5jw1hhpa6p1325hal319gka1n32-python3.14-pybids-0.22.0 \
  /nix/store/byyhdm9cnwwip5lcxsaj3d4fmlszxr0x-python3.13-templateflow-25.1.2-dist \
  /nix/store/4dcn6x4z7276b12256sn4irh68flzic1-python3.13-templateflow-25.1.2 \
  /nix/store/2rvi79kcaz7hx09ij7xykj2x9r13lc71-python3.14-pybids-0.22.0-dist \
  /nix/store/6xbdlm8nwgla24nhghy2rz2i08s9jhx7-python3.13-bidsschematools-2.0.1 \
  /nix/store/9dcqg5800kgw5jqksv83a2n3j0y2wzmb-python3.14-bidsschematools-2.0.1-dist \
  /nix/store/f2lz3fmi0pfb7d9d7s15125bcdzhwwsp-python3.13-pybids-0.22.0-dist \
  /nix/store/41hgaqms51kw3dlfgym74ga7gkrnk9jc-python3.14-bids-validator-1.14.7.post0 \
  /nix/store/kwd1ig03zw3d2nlf2xqrv9iqapiqm3bq-python3.14-bids-validator-1.14.7.post0-dist \
  /nix/store/fcgl1absgp7na5gqc56gzsmc0s8h48wp-python3.13-bids-validator-1.14.7.post0
```
---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- python313Packages.bidsschematools
- python313Packages.bids-validator
- python313Packages.pybids
- python313Packages.templateflow
- python314Packages.bidsschematools
- python314Packages.bids-validator
- python314Packages.pybids
- python314Packages.templateflow
- python314Packages.niworkflows
- python313Packages.niworkflows

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 10 packages built:

- python313Packages.bids-validator
- python313Packages.bidsschematools
- python313Packages.niworkflows
- python313Packages.pybids
- python313Packages.templateflow
- python314Packages.bids-validator
- python314Packages.bidsschematools
- python314Packages.niworkflows
- python314Packages.pybids
- python314Packages.templateflow
