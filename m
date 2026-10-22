From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl-lock: 9.1.0 -> 10.0.0
Date: Thu, 22 Oct 2026 07:35:07 +0000
Message-ID: <568867.c6335369924@nixpkgs.nixlore.dev>
In-Reply-To: <568867@nixpkgs.nixlore.dev>
References: <568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568867#issuecomment-6335369924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568867`
Commit: [`89cc39dfe28cfa6adbe8e71b5ea19229d165726b`](https://github.com/NixOS/nixpkgs/commit/89cc39dfe28cfa6adbe8e71b5ea19229d165726b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89cc39dfe28cfa6adbe8e71b5ea19229d165726b..pull/568867/head))
Merge: [`ea7e7dd91db12f8748d8444626c35265b0394975`](https://github.com/NixOS/nixpkgs/commit/ea7e7dd91db12f8748d8444626c35265b0394975)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39632930868/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3rsdysxinwcwrmk3s055w46mjdaayvdp-python3.13-dvc-3.67.1 \
  /nix/store/5akqjp9sxasnplk9i2cd0sna53kjnyb7-python3.14-dvclive-3.49.0-dist \
  /nix/store/0xg0dcnvm8q0sznq2j5acgmdll85gna4-python3.14-mailman-3.3.10 \
  /nix/store/nky538b9sfkp98in8v65c3sk9lnlrki6-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/7b27yrr7rcw546w6xfcj8p5hd4b6rrsl-python3.14-hyperkitty-1.3.12 \
  /nix/store/prhhb13s2aw0jfv8j6756jqkfj7cahsw-python3.14-dvc-3.67.1 \
  /nix/store/npfa2hyzlszpkqj5y1zljjalmx7hw137-python3.14-mmcv-2.2.0 \
  /nix/store/g2chhby4wqa69gx1gb9yfr1j47vz6dai-python3.14-mmengine-0.10.7-dist \
  /nix/store/67l903xry5yr82n4mw386k4rlridwb7r-python3.13-mmengine-0.10.7-dist \
  /nix/store/rg23mk64c4zq6hyjwhdngydyf3x0nnlh-python3.13-mmcv-2.2.0-dist \
  /nix/store/9isim0815w0cyqqlbiblqjb2bl5c3xbx-python3.13-dvclive-3.49.0 \
  /nix/store/c7pi062z897gicq185j1pfrmn1dayja3-python3.14-dvc-3.67.1 \
  /nix/store/qf4syccqpyzr8ml4fh0im4wakzh1n8ms-python3.14-dvc-3.67.1-dist \
  /nix/store/awxsijh4ahgzidjypxhl5sz4x7glx3w2-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/07x8v37g23avkbgy346zrdp2b2pjs6s9-python3.13-flufl-lock-9.2.0-dist \
  /nix/store/dfwd5qvn33g9m3ihf7gclqnhh8wjccmn-python3.13-flufl-lock-9.2.0 \
  /nix/store/2ycnj2x4b06rmx09vm1y6fmzijn4jv4m-python3.13-dvc-3.67.1-dist \
  /nix/store/yn85s7db1ipdxsbl7d4jm7ppr8npl3ck-python3.14-dvc-3.67.1 \
  /nix/store/7a1gcq0vzwz3zmavyjv1afkclgi6v3ka-python3.13-mmcv-2.2.0 \
  /nix/store/v9r0id8cv0xxvf76fiikfa7zczahilck-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/3z5s80wad1znfzpx8281jcig41lr0jjd-python3.14-dvclive-3.49.0 \
  /nix/store/jsnq6pj55z92x6jm8j5l9f8kc0b7zf7g-python3.14-dvc-3.67.1-dist \
  /nix/store/npgda2l5cdkr96qfz521nrqi5vk1nxaj-python3.14-flufl-lock-9.2.0-dist \
  /nix/store/hhq9hmb0w8p82h7kwxzw0v7i19zyxvy3-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/lc6ijryhk2m72dddxgi9c8ixml9pza2j-python3.13-mmengine-0.10.7 \
  /nix/store/qbw5zrnyldv3fa6xinjk9pw8h4w1rnkd-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/21dml1xsbr1a6gr9vm3qlxwkj5hknxdn-python3.14-mmengine-0.10.7 \
  /nix/store/2axbjmw33rwnybmi3axn4dpb05j9p3b7-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/5rj1bmgicc0dzkd09z58g1fb86wq7g3w-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/lv7ykxz6zkhzxnk69n9rmk0y0js3dh8f-python3.14-dvc-3.67.1-dist \
  /nix/store/a2s17pf7m3gk0fcwb0cgc1vxlf77950d-python3.14-flufl-lock-9.2.0 \
  /nix/store/23p33a315ii4309lf27s9jxarn49d801-python3.14-mmcv-2.2.0-dist \
  /nix/store/29rplzkp7sq65y98bmp3rm5jxvbqkp93-python3.14-mailman-3.3.10-dist \
  /nix/store/fvqpkvm1xg2rf1cq6qnm7160rzczv3z5-python3.13-dvclive-3.49.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7kq8dgzszzj2a8nl72px5yb8g6h1bp76-python3.14-dvc-3.67.1 \
  /nix/store/1m6a5is698b67ijrqis37x1k0j1l2jsf-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/za58q3j041awdmzj1yiaah2zpjbv4522-python3.14-flufl-lock-9.2.0 \
  /nix/store/42mfvgwyws1rdy2rxpnidrasisp35xsy-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/glbmp2ni5fi56sy67940dmwwqgcrdznh-python3.14-flufl-lock-9.2.0-dist \
  /nix/store/qka6pbh1r1rrd4ypkwb4mmijan2if51j-python3.13-flufl-lock-9.2.0 \
  /nix/store/qidmvb8apgp3k2qdrn61xfmfclpgxhvk-python3.13-dvc-3.67.1-dist \
  /nix/store/yyrvcgxcvnxnpb5837r3mjyqfcc9lfsz-python3.13-dvclive-3.49.0-dist \
  /nix/store/hr6rxqji32f4c3mqic0qz2qhs2rilvhl-python3.14-dvc-3.67.1 \
  /nix/store/d293jg4vw1634n0wn8fgv9g58yr3k5g2-python3.13-dvc-3.67.1 \
  /nix/store/pmzxj0wl6yhz1bniq415yxkv1g1qh2jz-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/cq5vx3776rbfap9iasmpq4vwi3j9zv76-python3.14-mailman-3.3.10-dist \
  /nix/store/51qsp142vlx13k75sf2k5cky896gh3jf-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/p83b0q896zmaixa48gz8zx9s4yjgkjff-python3.14-mmcv-2.2.0-dist \
  /nix/store/nazj3xsmmlid4dpk3xbazscd4xg450h7-python3.14-mmcv-2.2.0 \
  /nix/store/2aa8078mp2vjqdzqg6y88mdwwbp0rwi6-python3.13-mmengine-0.10.7 \
  /nix/store/jz6g7xpa735hf9w3fkw0vjdgr72g3az0-python3.14-dvc-3.67.1-dist \
  /nix/store/35c2fg9g9m9yf5sj9gkq98z1alj5wxnp-python3.14-mmengine-0.10.7 \
  /nix/store/mzn62d5ji407956j25q42wm1m8k8adrg-python3.13-flufl-lock-9.2.0-dist \
  /nix/store/xbk7xai4n0hgdnsk2y2fqhgxkngh3p6k-python3.14-dvc-3.67.1-dist \
  /nix/store/jjcaxgn82mynj3p12888r0phwmq87d0f-python3.14-hyperkitty-1.3.12 \
  /nix/store/gdbyllfvzlw9bnfqbv31b1skyk10qcbm-python3.14-dvclive-3.49.0 \
  /nix/store/lick9l9pssdr2d8dz6lcz7z6j4ysf84k-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/4bmb0bhrssf0lmjxr0jhl09d8xd6fcs5-python3.13-mmcv-2.2.0 \
  /nix/store/85kg1jk78msz8mi74jrfy9rl685k4w41-python3.13-mmcv-2.2.0-dist \
  /nix/store/3cww92qlmccix6q2zzbkb1dk7qhkkw77-python3.14-mmengine-0.10.7-dist \
  /nix/store/pv3pm64ygmyg6jawwhv3s115rhzh4rjv-python3.14-dvc-3.67.1 \
  /nix/store/n100l2k0pwa141i31cd20m389rwb98w9-python3.14-dvclive-3.49.0-dist \
  /nix/store/15cvgawkig1asaljfcqv6kq280nanffj-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/bp37s36r60nc6szgmwmlxzghkki0yrpf-python3.13-mmengine-0.10.7-dist \
  /nix/store/rlw70ldwh3scl9g6gw2limjdx5naaxg4-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/2ydls1m0hw69li3yfz8h0678ywa33fyz-python3.13-dvclive-3.49.0 \
  /nix/store/6yj2xn1kvji618cn2wl6hf3myry0zmk4-python3.14-dvc-3.67.1-dist \
  /nix/store/ha9kajwmbj8925zrs14q3qzrc3d6zmzg-python3.14-mailman-3.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j50fhva9nsy0ncdi2520li19rl9bp50z-python3.14-mmengine-0.10.7-dist \
  /nix/store/qyykknajs8w6m0parfv2jal9bmhardl7-python3.13-mmcv-2.2.0-dist \
  /nix/store/gnlhkvgfazm8mhi4rmmgxdp0psj8ax0g-python3.13-mmengine-0.10.7-dist \
  /nix/store/1vx47fkzc5xjpmf6wqar631hmxx68bx9-python3.13-mmengine-0.10.7 \
  /nix/store/vm2chcx327vai4aizxfgd720sanb175d-python3.14-dvclive-3.49.0 \
  /nix/store/zprmlsc99idyr97kl9bimiqkri7yrjyr-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/q0x6s1c9rgmm0as9q1v1jn42ll3lp7p3-python3.14-dvc-3.67.1-dist \
  /nix/store/ab6rphh9isc019jadghqhb1jxrc6pj8g-python3.13-dvc-3.67.1-dist \
  /nix/store/02pslxar3xw9b3773d0d6yxczxykchmd-python3.14-flufl-lock-9.2.0-dist \
  /nix/store/zdmqyppqypy9k0wkgv2n6qq058yiw34j-python3.13-flufl-lock-9.2.0 \
  /nix/store/bq697lyy67fqxz9ix5qj04w84d7nxp0i-python3.13-mmcv-2.2.0 \
  /nix/store/ydc1jbbwlg6y3bk9r9rhhj5d5x902gf0-python3.13-dvclive-3.49.0 \
  /nix/store/2aix7sxjqjix7miy605b6snl327xh68g-python3.14-mmcv-2.2.0-dist \
  /nix/store/78ssavmmla164vm6p2j74xzmmjpshylc-python3.14-dvclive-3.49.0-dist \
  /nix/store/kipx533p768mvlizapnk29dxx16n44j6-python3.14-dvc-3.67.1-dist \
  /nix/store/dpvdxxdqbsigmz8j24pnf9gz760k07mp-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/kin3bgwrbb7y9nyc6pkjg2aqnr087m9x-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/9j5mqhssbapi8qyg44cm9x8angwxc82l-python3.13-flufl-lock-9.2.0-dist \
  /nix/store/a4lv5zsm16s7ka6vrqpanpsxzw3ccbgl-python3.13-dvc-3.67.1 \
  /nix/store/xnhmj04lj2aj0kfjs2qf7q32w010sybb-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/8gy1cpmw6kcjlqavhanlskxwi3jgrdam-python3.13-dvclive-3.49.0-dist \
  /nix/store/0wbs821vsv90kbjxav6b6jfxb1vyiiyd-python3.14-dvc-3.67.1 \
  /nix/store/am7c9xzr21dhipidp8kqc525nzbgrm8g-python3.14-mmengine-0.10.7 \
  /nix/store/4ygmc3hixwjvyh7bl2rapng6rqx7skjg-python3.14-dvc-3.67.1 \
  /nix/store/9nbqwxb57wjv5frmf34yb4mlz9a17zp6-python3.14-dvc-3.67.1 \
  /nix/store/d6irfhapf01dgm7pgpqck56i5cm2hnr0-python3.14-flufl-lock-9.2.0 \
  /nix/store/4xxa763j0hz60m5yqcby7fk3yv2mrmdd-python3.14-dvc-3.67.1-dist \
  /nix/store/p3hr2pfyjqprimg72pg92yqa65d2zpws-python3.14-mmcv-2.2.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mailman-web (mailmanPackages.web)

  :white_check_mark: 17 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- mailmanPackages.hyperkitty
- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.flufl-lock
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.flufl-lock
- python314Packages.mmcv
- python314Packages.mmengine
- python313Packages.mmcv
- python313Packages.mmengine

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mailman-web (mailmanPackages.web)

  :white_check_mark: 17 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- mailmanPackages.hyperkitty
- dvc
- dvc-with-remotes
- python313Packages.dvc-hdfs
- python313Packages.flufl-lock
- python313Packages.dvc
- python313Packages.dvclive
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.flufl-lock
- python314Packages.mmcv
- python314Packages.mmengine
- python313Packages.mmcv
- python313Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.flufl-lock
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.flufl-lock
- python314Packages.mmcv
- python314Packages.mmengine
