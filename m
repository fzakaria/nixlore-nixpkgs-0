From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvm-libs: 23.11.0 -> 23.15.0
Date: Mon, 02 Nov 2026 09:52:15 +0000
Message-ID: <571755.c6574124388@nixpkgs.nixlore.dev>
In-Reply-To: <571755@nixpkgs.nixlore.dev>
References: <571755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571755#issuecomment-6574124388
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571755`
Commit: [`110b128e03e09102fa2100d1598a5360e90e1d30`](https://github.com/NixOS/nixpkgs/commit/110b128e03e09102fa2100d1598a5360e90e1d30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/110b128e03e09102fa2100d1598a5360e90e1d30..pull/571755/head))
Merge: [`e1d422cbff5c19e0111c599c65d12670eb72592a`](https://github.com/NixOS/nixpkgs/commit/e1d422cbff5c19e0111c599c65d12670eb72592a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423755863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4czsab3835w0kszkp1bkgw14aa61c2ha-pg-gvm-22.6.19 \
  /nix/store/ppqmd1w31hiycyca8dfgi9rp2sqv0jpc-pg-gvm-22.6.19 \
  /nix/store/1c17hsqkcyybpp6363kh6vr0zdw7pwql-pg-gvm-22.6.19 \
  /nix/store/hxga3dh67na0gc2z510gff3ywafkzzcy-pg-gvm-22.6.19 \
  /nix/store/2aqd4i1568wvw44947sk86fd5a1ngcpi-gvm-libs-23.15.0 \
  /nix/store/4bbk14h7amxpc6g25z55r33flllb14fx-pg-gvm-22.6.19 \
  /nix/store/jnc4v8kmm1rb5pcpjd4cfi5xlggpyflr-pg-gvm-22.6.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j4g2nqjhipr6igfkvbyml7cfj3fhibi-pg-gvm-22.6.19 \
  /nix/store/rmgqrcvjc968l9cdg0h2j4y53v3lg4g0-pg-gvm-22.6.19 \
  /nix/store/n9br6z3grwx0hy16gbxxiy5nf1ck6rrf-pg-gvm-22.6.19 \
  /nix/store/4kybgvphb8p8a32vdh60kj82cjrdlyhg-pg-gvm-22.6.19 \
  /nix/store/k3azr1k7ppwayb4fkhycpfnawy5vsfrm-pg-gvm-22.6.19 \
  /nix/store/crd1xpb7qxaqyw98rh2gl406ar4c5sv9-pg-gvm-22.6.19 \
  /nix/store/bp6dfhp1f762birmici9188vbk2by6ab-gvm-libs-23.15.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 7 packages built:

- gvm-libs
- postgresql14Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- postgresql15Packages.pg-gvm

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 7 packages built:

- gvm-libs
- postgresql14Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- postgresql15Packages.pg-gvm
