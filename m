From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcrc: 0.3.6 -> 0.5.0
Date: Thu, 22 Oct 2026 05:00:12 +0000
Message-ID: <566096.c6333116466@nixpkgs.nixlore.dev>
In-Reply-To: <566096@nixpkgs.nixlore.dev>
References: <566096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566096#issuecomment-6333116466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566096`
Commit: [`afea9d9982a7c47983f0d8186e2c0a6b2b9e8824`](https://github.com/NixOS/nixpkgs/commit/afea9d9982a7c47983f0d8186e2c0a6b2b9e8824) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afea9d9982a7c47983f0d8186e2c0a6b2b9e8824..pull/566096/head))
Merge: [`1edc8b4810a8736128866cc5fccf07613a692ebb`](https://github.com/NixOS/nixpkgs/commit/1edc8b4810a8736128866cc5fccf07613a692ebb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39719371888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9mssgg0hijfzpqvidp35lfyiahaazw9-python3.13-pymavlink-2.4.50-dist \
  /nix/store/czfvix6g4pk99bnzy4ajwsjjy9yi5fs1-python3.14-pymavlink-2.4.50-dist \
  /nix/store/831qcfyn624zpaf5yk836s0vdiqbnzyi-python3.14-pymavlink-2.4.50 \
  /nix/store/xyrbq2fkg7laay4h80qs7848s19l32ff-python3.14-fastcrc-0.5.0 \
  /nix/store/2blc6jjd91banr3kilr1zmlza0169046-python3.14-fastcrc-0.5.0-dist \
  /nix/store/0997zacgq3amp0dm8wmd31rwhdcrhsw6-nextpnr-0.11.1 \
  /nix/store/7lamng1yihalwbpvwiy1sjd8as1hl7rl-python3.14-apycula-0.34-dist \
  /nix/store/6cvap2nq5aa2lgpdk36w9zk7in075hwh-python3.14-apycula-0.34 \
  /nix/store/65icp7kzdgw13gzswv9y61b956a21g4f-python3.13-apycula-0.34-dist \
  /nix/store/h3dcdbjfda20y5kjk8cj54f6sj4fm3y3-python3.13-apycula-0.34 \
  /nix/store/pq0ps1b01vm9aaa9f8i5rjgk88h8axwl-python3.13-pymavlink-2.4.50 \
  /nix/store/l5cc8sr3kmanhkkr027c2164y85r0jq0-nextpnr-0.11.1 \
  /nix/store/13ag9hgsbk6jdwf1izmbhi4sdn1ynz1i-python3.13-fastcrc-0.5.0 \
  /nix/store/d2q72j2j2lpc43kqhi99rlqj989dgdwb-python3.13-fastcrc-0.5.0-dist \
  /nix/store/9imjyzs7ni6hm0y5gy37kspwsi9h0c5w-MAVProxy-1.8.74 \
  /nix/store/7w885231in7gz8zdkksim08xxh93qs08-MAVProxy-1.8.74-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2v0bsm0awkdw9j10iniggcykxwpi4wj-python3.13-fastcrc-0.5.0 \
  /nix/store/y4v5x1pb0vydpnjgjb7a89x5fpn0vbvb-python3.13-pymavlink-2.4.50 \
  /nix/store/4pbx55shb0sn5p4bm8p2l97hs6fbbr8x-nextpnr-0.11.1 \
  /nix/store/hqhsig9nn9vllq92186qc55npaahxkvf-python3.13-apycula-0.34-dist \
  /nix/store/xglfqycvsy2cb8hiij4634ibkbhfqn9s-python3.14-apycula-0.34 \
  /nix/store/gbpahh6xg21gxwvajpmy4xw1rdybdspf-python3.14-pymavlink-2.4.50 \
  /nix/store/flp3dazgbl9gqlm1zcc7wv83712h7mwh-MAVProxy-1.8.74-dist \
  /nix/store/c8n27wh23yyrrvsf5bn3k7ryxghhcajp-python3.14-fastcrc-0.5.0 \
  /nix/store/dwcrxihbmfbm2wm644g37s4qslwq4gx5-python3.13-apycula-0.34 \
  /nix/store/3lfv2sfr977mzb5dbw7br19m9apx96m6-python3.14-apycula-0.34-dist \
  /nix/store/q8ss1hmwkab46cdjfl0npdf6j91qvhhz-nextpnr-0.11.1 \
  /nix/store/3wbrw0qgvb9yal602caxdh4627fs8r54-python3.13-pymavlink-2.4.50-dist \
  /nix/store/lqh3qva9gn2a914kjx4pmxd6krkfsy3l-python3.14-fastcrc-0.5.0-dist \
  /nix/store/rwx7ly3rx4mspwvq3gs4588zzwzqj8b2-MAVProxy-1.8.74 \
  /nix/store/7n4vifvfccvgg4bya8kczlqr9v6619p6-python3.13-fastcrc-0.5.0-dist \
  /nix/store/d4hp3v1brs4dyz94l94dzdl06gw0081y-python3.14-pymavlink-2.4.50-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3p88h36zggjw45gzl3wrx9xs75pjx4x-python3.14-apycula-0.34 \
  /nix/store/8nss9dwqbli6hq4g9y2wygb23f2pzipl-python3.14-apycula-0.34-dist \
  /nix/store/yn899g5b7bb17268mi6izy9kshx06d8j-python3.13-fastcrc-0.5.0-dist \
  /nix/store/fx16jlkjfjmzm5fl93f6gv3a7mghwdh8-python3.13-apycula-0.34 \
  /nix/store/ayzfb9r85601h96vxm8ri2w5xcsb9acf-nextpnr-0.11.1 \
  /nix/store/j68ybr8s8njhd8bz946298adn7nb3rbd-python3.14-fastcrc-0.5.0-dist \
  /nix/store/4c27sd0d2ggxhl3va976kd7wb9gkizvy-python3.13-pymavlink-2.4.50 \
  /nix/store/30ncpnap6ki0zabnsdzkmh0c55d90i31-python3.14-fastcrc-0.5.0 \
  /nix/store/n4ln402njxk9cr77s347ha9ib5dymwxa-python3.14-pymavlink-2.4.50 \
  /nix/store/hvv01bsbyv3236ddjy2hmf0kdivrcmqq-python3.14-pymavlink-2.4.50-dist \
  /nix/store/34747jcm6g14xg9l37i41zpc3vc0fn3x-python3.13-pymavlink-2.4.50-dist \
  /nix/store/j0jifl28dcbzicc33iiyxvrlsd0q1pkl-python3.13-apycula-0.34-dist \
  /nix/store/k6ssyk5a6zisxrfgb46k30srs3557p4i-python3.13-fastcrc-0.5.0
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- glasgow
- cynthion
- nzportable
- python313Packages.cynthion
- python314Packages.cynthion

  :white_check_mark: 9 packages built:

- nextpnr
- nextpnrWithGui
- python313Packages.apycula
- python313Packages.fastcrc
- python313Packages.pymavlink
- python314Packages.apycula
- python314Packages.fastcrc
- python314Packages.pymavlink
- mavproxy

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- glasgow
- cynthion
- nzportable
- python314Packages.cynthion
- python313Packages.cynthion

  :white_check_mark: 9 packages built:

- nextpnr
- nextpnrWithGui
- mavproxy
- python313Packages.fastcrc
- python313Packages.apycula
- python314Packages.apycula
- python313Packages.pymavlink
- python314Packages.fastcrc
- python314Packages.pymavlink

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- cynthion
- glasgow
- python313Packages.cynthion
- python314Packages.cynthion

  :white_check_mark: 7 packages built:

- nextpnr
- python313Packages.apycula
- python313Packages.fastcrc
- python313Packages.pymavlink
- python314Packages.apycula
- python314Packages.fastcrc
- python314Packages.pymavlink
