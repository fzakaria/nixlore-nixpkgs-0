From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: 23.26.3.0.0 -> 23.26.4.0.0
Date: Fri, 30 Oct 2026 05:06:40 +0000
Message-ID: <580793.c6515452920@nixpkgs.nixlore.dev>
In-Reply-To: <580793@nixpkgs.nixlore.dev>
References: <580793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580793#issuecomment-6515452920
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580793`
Commit: [`aba467c54887d6fa018e125e9f531944f929d287`](https://github.com/NixOS/nixpkgs/commit/aba467c54887d6fa018e125e9f531944f929d287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aba467c54887d6fa018e125e9f531944f929d287..pull/580793/head))
Merge: [`82c30305e762b64baf50cf46ba2abfb662c6f507`](https://github.com/NixOS/nixpkgs/commit/82c30305e762b64baf50cf46ba2abfb662c6f507)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006291785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3rcpdc95i4l3fx1xh52hm6d4lr73w8w-php-oci8-3.4.1 \
  /nix/store/175rlx6vmnnszw9p9kd4g6jcwa25yinl-php-oci8-3.4.1 \
  /nix/store/xda1gd2h1bambfwhpz8xkwbvcchd40gd-php-oci8-3.4.1 \
  /nix/store/q4hpw1i3m3dnwjq9h5hpqaqyzihs128y-php-pdo_oci-1.2.0 \
  /nix/store/17k7lds20fgz0g64sbrsi2mkxp2s7g6y-php-pdo_oci-8.3.36 \
  /nix/store/6x3zlvawhd1mbi7na47rrr6w5g37gv8l-php-pdo_oci-1.2.0 \
  /nix/store/pd4cjd9myy9qldyyd95jpa5104phks85-php-oci8-3.4.1 \
  /nix/store/m41vz1kcnp4v3cb4ys1r56paifmm53fa-perl5.42.3-DBD-Oracle-1.83 \
  /nix/store/gbd5dv9plpanaj04xsadb5bqayxgf95v-perl5.42.3-DBD-Oracle-1.83-devdoc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3dhvhv9pmf5rhhbxfy9a5h4nd1sh5s94-php-pdo_oci-8.3.36 \
  /nix/store/n82hj1dbw1ga7b7x8xxlcwigpd6dqfk3-php-pdo_oci-1.2.0 \
  /nix/store/ivipf2gz3cj4p8lzraq5f8x6bhwr20sf-php-oci8-3.4.1 \
  /nix/store/as737qpajz1i169wcg3408x2lhgf9yna-php-oci8-3.4.1 \
  /nix/store/1j3qasjymqxj2wv6lrgwz00imvlgigjm-php-pdo_oci-1.2.0 \
  /nix/store/q4wwdxm27slmr1ivjb31g9yvx3hz5ld1-perl5.42.3-DBD-Oracle-1.83 \
  /nix/store/4d6k31fjf8krn0j8zrm98xli5p0wy9pc-php-oci8-3.4.1 \
  /nix/store/s3jj9hqpih88gnxz4l8anslpfr3hfz5k-php-oci8-3.4.1 \
  /nix/store/g2ba6vmi556gylbh8qjpj0cwlx6vb10x-perl5.42.3-DBD-Oracle-1.83-devdoc
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.cx-oracle
- python314Packages.cx-oracle

  :white_check_mark: 8 packages built:

- perlPackages.DBDOracle (perl5Packages.DBDOracle)
- php83Extensions.pdo_oci
- php84Extensions.pdo_oci
- phpExtensions.oci8 (php85Extensions.oci8)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- php86Extensions.oci8
- php84Extensions.oci8
- php83Extensions.oci8

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.cx-oracle
- python313Packages.cx-oracle

  :white_check_mark: 8 packages built:

- perlPackages.DBDOracle (perl5Packages.DBDOracle)
- php83Extensions.pdo_oci
- php84Extensions.pdo_oci
- phpExtensions.oci8 (php85Extensions.oci8)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- php86Extensions.oci8
- php84Extensions.oci8
- php83Extensions.oci8
