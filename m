From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patiencediff: 0.2.19 -> 1.0.2
Date: Mon, 02 Nov 2026 10:13:33 +0000
Message-ID: <576244.c6574560345@nixpkgs.nixlore.dev>
In-Reply-To: <576244@nixpkgs.nixlore.dev>
References: <576244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576244#issuecomment-6574560345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576244`
Commit: [`3259e35c11ac75c4c3c976b954d34111d1341e54`](https://github.com/NixOS/nixpkgs/commit/3259e35c11ac75c4c3c976b954d34111d1341e54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3259e35c11ac75c4c3c976b954d34111d1341e54..pull/576244/head))
Merge: [`20f1c11c8b980f5fd27bf3e389d1b3eba0d5982b`](https://github.com/NixOS/nixpkgs/commit/20f1c11c8b980f5fd27bf3e389d1b3eba0d5982b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423007458/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3fjbbb7hpzgkndvgqqxlxpn3khjg45ks-flatpak-builder-1.4.10-man \
  /nix/store/4pjq2lllc0bsvrv7257lmynzz1xsnh1a-nix-update-source-0.7.0-dist \
  /nix/store/6sczy4qkm73zgn72jwbpx577mmmmfyff-vcs2l-1.1.7 \
  /nix/store/01n820iy542m13m13y333hv36wl32bnj-python3.14-check-manifest-0.51-dist \
  /nix/store/wa0pmyqswk1rdz4km25vll8qg112vqiv-vcs2l-1.1.7-dist \
  /nix/store/sx26ska7i94b0l788piihhxdl0pbl1hj-nix-prefetch-bzr-26.11 \
  /nix/store/lzv6r1j0yb6lvcjaayvzcsn30g634868-cabal2nix-2.21.3 \
  /nix/store/vfmzkl6053xp2fggafp8dwnf574128hs-python3.14-patiencediff-1.0.2 \
  /nix/store/64l547bsjf849wdx3fk85nxl9j9arm1b-devpi-client-7.2.1-dist \
  /nix/store/z7f83xzgd99217311rnkxn2r01way9sv-python3.14-breezy-3.3.21 \
  /nix/store/5f4pxscl6likqp123w031mj0scyrsvvj-luarocks-packages-updater-0.0.1 \
  /nix/store/ygkxhwyf09m7wpv4xg3z2zg8g1zpk1wk-python3.13-check-manifest-0.51 \
  /nix/store/fkmqqvy4gw2sbbb1dgk3zmdz2rns94ha-python3.13-patiencediff-1.0.2-dist \
  /nix/store/fq53khl51mrb47xblabg6qkv3p5mhmi2-python3.13-breezy-3.3.21 \
  /nix/store/nx94qh8kr2vaifjzvfss8f7ninvmwzwb-python3.14-breezy-3.3.21-dist \
  /nix/store/vly9fqjrl9lg75failraf5g13hdvjhmn-nix-prefetch-scripts \
  /nix/store/ln0h2bwx8m2agkrrvx2s0z38kjdq9y38-python3.14-breezy-3.3.21-dist \
  /nix/store/3icxcfmsqkqi4sln9gd273h28wirb9dm-python3.14-breezy-3.3.21 \
  /nix/store/7iwjqm7q6nkijlyrvb11khv0cmkhhy64-flatpak-builder-1.4.10 \
  /nix/store/sbqg34ssx4ik9z7ja5wrspazbdv2sgjh-python3.13-breezy-3.3.21-dist \
  /nix/store/s841fd6vxx8mgmifmyxhmcxr0svzmhj3-flatpak-builder-1.4.10-installedTests \
  /nix/store/l6qch690zxds1vzpnvspz5rcj6ygrzxx-hydra-0-unstable-2026-10-27-doc \
  /nix/store/s8wf7fq2p007jwiy6dzb90fayprcxai0-luarocks-packages-updater-0.0.1-dist \
  /nix/store/iv4cws3kyvqi2mibp563ijlnc3bh2h3f-nix-update-source-0.7.0 \
  /nix/store/4pir07i1g5xmyb200sdp1xmcqchy09zy-silver-platter-0.8.4 \
  /nix/store/g5zm2hkvk07lb88wajg8rcixyl48pbrl-python3.14-check-manifest-0.51 \
  /nix/store/bsbsdd90dhc65g1s0hp0i6704hj7fywd-python3.14-patiencediff-1.0.2-dist \
  /nix/store/wi2s28sm231mzvswv2wqklfl03hfk8sn-hydra-0-unstable-2026-10-27 \
  /nix/store/m73izlabg4nprlwxgwrccj7v3bm39ba7-python3.13-patiencediff-1.0.2 \
  /nix/store/c85pf220rn5r31jx32q1s28gvxv38sdi-flatpak-builder-1.4.10-doc \
  /nix/store/jkq4il4ax502k4kgzxrs2hkcbsxmv3w7-python3.13-check-manifest-0.51-dist \
  /nix/store/iy7k9k5ns36l3hfplm269pg1gv77azcr-devpi-client-7.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmrd996r2r9qphg2pcyjwh9rwwhg3sdk-python3.14-check-manifest-0.51 \
  /nix/store/m8cvv4fcnv7dba0wk0if9dmdfz2x7rpz-python3.14-patiencediff-1.0.2-dist \
  /nix/store/xr6rljy0g1350scmmw9naw1cd59x62p6-python3.13-check-manifest-0.51 \
  /nix/store/k803qf2ai97724jn5h8z4kvv618x7r4c-hydra-0-unstable-2026-10-27-doc \
  /nix/store/y6h98dkq298g4q4vfhc6hqsq9vz2qbv2-python3.14-patiencediff-1.0.2 \
  /nix/store/xb7y9pc330z0mq08gyxyijywba6q3ma9-devpi-client-7.2.1 \
  /nix/store/4nbkrcdsmhfspr5m59lwzw4qccsczlg6-python3.13-patiencediff-1.0.2-dist \
  /nix/store/8dd8z5axpbwf08m3iispj9yr5wfc25ir-python3.14-breezy-3.3.21-dist \
  /nix/store/ll4ddwcm9jshigr98ilhfngdkwa5xxcg-python3.13-breezy-3.3.21-dist \
  /nix/store/c4mmb6j4f1vkc1l2pbv1n5q38fyxi1fi-vcs2l-1.1.7 \
  /nix/store/c3wr5ciyz9w1j7h1asdxhv1h7makgfv4-flatpak-builder-1.4.10-doc \
  /nix/store/bd40pm475rrs4npcbmh97bbaj6z0cv3b-python3.14-breezy-3.3.21 \
  /nix/store/nqa738f8cmq41bx648idsgh1sy54f4dn-cabal2nix-2.21.3 \
  /nix/store/abpzc7mnl1izni12d1f4n6gihzfqgz2k-python3.13-breezy-3.3.21 \
  /nix/store/4qsrz8rmz982cz9hww7nz606i2w6if41-flatpak-builder-1.4.10-installedTests \
  /nix/store/l1yr9gk2xn1wjanvsknc49v1b3kzc2nl-python3.14-breezy-3.3.21-dist \
  /nix/store/3q21zxmp971p53j83rgpj4b7d4x247dh-python3.14-breezy-3.3.21 \
  /nix/store/77bwfb8ibcmvz63n2ajpmlvmw2rh6b09-python3.13-patiencediff-1.0.2 \
  /nix/store/pnn3z8rmbfypidi11k6b6fyramcwf6ga-hydra-0-unstable-2026-10-27 \
  /nix/store/n6g5i8hmyd31d726ppyk9cndch1ds9zr-luarocks-packages-updater-0.0.1-dist \
  /nix/store/3snpiw4ak6hg2frsgf5xj1yw5f30piij-python3.14-check-manifest-0.51-dist \
  /nix/store/bwqgjyb7l5h73nydhcnf5kvli9lqjdig-nix-update-source-0.7.0 \
  /nix/store/9dixacckqw8p8hfli8wr56hc8sam7f7d-python3.13-check-manifest-0.51-dist \
  /nix/store/r2bdw2ky7xzabfr38qlwxljm0c414gzc-nix-prefetch-bzr-26.11 \
  /nix/store/c4kq2224rn6g1pyhfia6zddzmkdy957i-luarocks-packages-updater-0.0.1 \
  /nix/store/cmnxjxhwi30h5cr44v0az1vcfx7vwvsf-devpi-client-7.2.1-dist \
  /nix/store/ibix7mrwk3a5qpyi2q07gzdhlppb9v1b-vcs2l-1.1.7-dist \
  /nix/store/mcj3sr87siz25zkgx67nrib99if0x14p-nix-update-source-0.7.0-dist \
  /nix/store/x82yklyr195qiacgnw27ixzk959byq8f-flatpak-builder-1.4.10-man \
  /nix/store/83gbwyv765s57qwic96ncxnwql4m33q6-silver-platter-0.8.4 \
  /nix/store/n22akaqm308hj1wjawzs39hsqiq1gir9-nix-prefetch-scripts \
  /nix/store/qmi7vxi682y7jqbjw6lijxj7fv58az25-flatpak-builder-1.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqpf1h48zbn0x7mwa8nqc2by4swz32q6-python3.13-check-manifest-0.51-dist \
  /nix/store/5vz5kyc7j2r673dbingvxgyivb86s08f-python3.14-breezy-3.3.21 \
  /nix/store/n4kpf5947lhqhhzdhckvhx9n7zd4rkfy-python3.14-breezy-3.3.21-dist \
  /nix/store/f36w9ky9hjqwa4h39ixy2s993v5lij5q-python3.13-breezy-3.3.21-dist \
  /nix/store/wi9bbpdgk4k5mh64jx6arljwid275kbi-python3.13-patiencediff-1.0.2-dist \
  /nix/store/84vibnxa8q2n48xrzz49y8c1frjirz4h-python3.14-breezy-3.3.21 \
  /nix/store/pcc178vfg5ykpq92jp7h0w6m3scj3crf-python3.14-patiencediff-1.0.2-dist \
  /nix/store/4a3ngr9350vr9kqb8a9f1fdfygkhs0dq-python3.14-breezy-3.3.21-dist \
  /nix/store/yjchy7mx7slxx5mb4yv5fkq60s80fr1n-python3.13-breezy-3.3.21 \
  /nix/store/1sy8yfi24j09m74k944zd71c4nkxbdvz-python3.14-patiencediff-1.0.2 \
  /nix/store/81jlpbg7pb30x7y45rvl26br35g28jqr-devpi-client-7.2.1 \
  /nix/store/iihqjxs7sr22d7h3pcwlv66hmnd23nws-vcs2l-1.1.7 \
  /nix/store/rdq6kyssd2iqi860x6f01psb8awvf72r-vcs2l-1.1.7-dist \
  /nix/store/6gp9cciypgscd3blx5rjx4c1w2fhznws-luarocks-packages-updater-0.0.1-dist \
  /nix/store/sav93ywzxa25q612d4n713y0gm8bcm3k-python3.14-check-manifest-0.51 \
  /nix/store/rha9pnyrq7qdxc8dmjli68nlf50wy0s5-luarocks-packages-updater-0.0.1 \
  /nix/store/9sb4j5cs6gqsyjxlmnj6rlyq4qia0fw6-python3.13-check-manifest-0.51 \
  /nix/store/nj06hgqkqimk5yb1zpwnyw24s7lzpf3v-nix-prefetch-scripts \
  /nix/store/ldfqqry1gqnf10d7fbf124wssxrl4byz-nix-update-source-0.7.0-dist \
  /nix/store/v381hw7h3j9kfbn4ika7jyd2nj46l29a-nix-prefetch-bzr-26.11 \
  /nix/store/zyajk8nbjba50lk12mi68mp5bkk4zwai-python3.14-check-manifest-0.51-dist \
  /nix/store/2rn7km78fkjz25hhy6zm6pswi06p7c8v-python3.13-patiencediff-1.0.2 \
  /nix/store/46h6f6scf4kdcn31brizckdvzx8pa6z6-devpi-client-7.2.1-dist \
  /nix/store/jl00y4rm180sgabzavfvi464rsz2nppr-nix-update-source-0.7.0 \
  /nix/store/4xwfw4i1yr9dgs38lasw147id2q79a24-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 17 packages built:

- breezy
- devpi-client
- cabal2nix
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- flatpak-builder
- python313Packages.breezy
- python313Packages.patiencediff
- python313Packages.check-manifest
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.patiencediff
- silver-platter
- vcs2l
- hydra

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 17 packages built:

- breezy
- devpi-client
- cabal2nix
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- flatpak-builder
- python313Packages.breezy
- python313Packages.patiencediff
- python313Packages.check-manifest
- python314Packages.breezy
- python314Packages.patiencediff
- silver-platter
- python314Packages.check-manifest
- vcs2l
- hydra

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter
- silver-platter

  :white_check_mark: 14 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.patiencediff
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.patiencediff
- vcs2l
