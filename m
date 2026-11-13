From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb-apache: 2.31.0 -> 2.32.0
Date: Fri, 13 Nov 2026 08:36:19 +0000
Message-ID: <587206.c6848121710@nixpkgs.nixlore.dev>
In-Reply-To: <587206@nixpkgs.nixlore.dev>
References: <587206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587206#issuecomment-6848121710
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587206`
Commit: [`2a7d58709644d1025a331115778c15c6f2b5243b`](https://github.com/NixOS/nixpkgs/commit/2a7d58709644d1025a331115778c15c6f2b5243b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a7d58709644d1025a331115778c15c6f2b5243b..pull/587206/head))
Merge: [`d097c3cb58f611741d72d856c54732bb31adcbb8`](https://github.com/NixOS/nixpkgs/commit/d097c3cb58f611741d72d856c54732bb31adcbb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43392989774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gq9krrhvyxczarg9rmdxj08w6kvglwlk-timescaledb-2.32.0 \
  /nix/store/0xxi6j9040l767azbvayg6isnkmf6pnd-timescaledb-apache-2.32.0 \
  /nix/store/kxy9ppns0bc2ygcybj8i46p07gag2xha-timescaledb-2.32.0 \
  /nix/store/nv25lcvgrfnc5idydyrkxily04phpzsw-timescaledb-apache-2.32.0 \
  /nix/store/n8mvdfwmk90x63ypavavfknpwsri56xs-timescaledb-apache-2.32.0 \
  /nix/store/26f0marci89fjn46y56kvcd2fq2csvqq-timescaledb-2.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mszga703hf7ggv1nl83f7hsn4rm9ggcp-timescaledb-2.32.0 \
  /nix/store/xsapkc13j7s85hwmj10q72zfz55db2gy-timescaledb-2.32.0 \
  /nix/store/gksg38f716ywbsqpffb14bh00m5gvhx2-timescaledb-apache-2.32.0 \
  /nix/store/63yq3jbm2a63wkd0jmd65f9aglgcmj83-timescaledb-2.32.0 \
  /nix/store/rkr4978qnqjlp4dg2q7jca3ih1ivlhsx-timescaledb-apache-2.32.0 \
  /nix/store/2hg2sjg6i80sp5is5fimf8n4gjj80q7z-timescaledb-apache-2.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aiylkpf0c90g37cqcs2mwgg1h6f1hns8-timescaledb-apache-2.32.0 \
  /nix/store/jhx7csf90fywhld65qm28vjx7maik7sn-timescaledb-apache-2.32.0 \
  /nix/store/ladhl3hyql2101qxndbr4agy5ymg0qpd-timescaledb-apache-2.32.0 \
  /nix/store/1z1cvcw7giznf19m3ja9awpqi62f70jj-timescaledb-2.32.0 \
  /nix/store/lpdkwyjpjbma4ym3ka89wwdpka581wsa-timescaledb-2.32.0 \
  /nix/store/1yfxsj3apkx3lw494i0cgzvn94d4a190-timescaledb-2.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb-apache
- postgresql17Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql17Packages.timescaledb
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
