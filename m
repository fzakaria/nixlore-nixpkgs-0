From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmdb: 2.2.1 -> 2.3.0
Date: Fri, 17 Jul 2026 06:04:06 +0000
Message-ID: <542802.c4999529034@nixpkgs.nixlore.dev>
In-Reply-To: <542802@nixpkgs.nixlore.dev>
References: <542802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542802#issuecomment-4999529034
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542802`
Commit: [`441a0046695058c1c11b39cd09db61e1b10ca3bc`](https://github.com/NixOS/nixpkgs/commit/441a0046695058c1c11b39cd09db61e1b10ca3bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/441a0046695058c1c11b39cd09db61e1b10ca3bc..pull/542802/head))
Merge: [`40875ff4314d049799346f5990e4da97a78e09f5`](https://github.com/NixOS/nixpkgs/commit/40875ff4314d049799346f5990e4da97a78e09f5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29556510559/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jxcf5waccnkqbf60nadnps5q7fyc46z6-python3.13-webdataset-1.0.2 \
  /nix/store/jdz4rz8y4wqbbhjz573akzmkqhw2r4gk-python3.14-webdataset-1.0.2-dist \
  /nix/store/vx7483skk1i1nlhp930kidf0fixz6yi9-python3.13-lmdb-2.3.0 \
  /nix/store/9pk867nfg9naihsfl34iybd1hvyjw9ch-python3.14-open-clip-torch-3.3.0 \
  /nix/store/77gq9iwlnhw1ipagn2z1y1skkckri274-python3.14-webdataset-1.0.2 \
  /nix/store/16bdag3hskd7iz58bk2l2imda175arp5-python3.13-paddleocr-3.7.0-dist \
  /nix/store/s0dm263b8z76b7md1zrhzln3z0xpir7p-python3.13-paddleocr-3.7.0 \
  /nix/store/cskgdqyd4mx4smsb0k1b3pv2qqviawd1-python3.13-open-clip-torch-3.3.0 \
  /nix/store/gwrhld60qfk5zzcdg9ma0vq1pgzxyjvm-python3.14-lmdb-2.3.0-dist \
  /nix/store/nz5gpsfn86498ayw3amw3pwrd7z28l9s-python3.13-wikipedia2vec-2.0.0 \
  /nix/store/0882p81jc8wlj9c08v60r1y5hylyjr6g-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/ja1az3gp27gpll3c73y387hcrlz2id5l-python3.14-open-clip-torch-3.3.0-dist \
  /nix/store/bdimgrpmlzwi6002nfszy24bllprw41z-python3.14-lmdb-2.3.0 \
  /nix/store/4mdv3m1rim8n5fbhqfwkhv2mavbmh95d-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/lfrk0zdgv3lvws1jfyh44n9c3610bsfc-python3.13-webdataset-1.0.2-dist \
  /nix/store/lb93cwm8hnmkzj4h6km1vmjqbyplknzl-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/k92wf95g8mbfwfaqv0zhmqqbyg5dmn1g-python3.13-lmdb-2.3.0-dist \
  /nix/store/81zk86s44rsv49z2ck3vvbdyy29w33m1-python3.13-wikipedia2vec-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7vgdja8b7vj4y6injq8b4a4cgqjadncp-python3.14-webdataset-1.0.2 \
  /nix/store/v974s4milf5d5mbpfv6w6idgbx15lc0c-python3.14-open-clip-torch-3.3.0-dist \
  /nix/store/xg9x1dzd5fmp1glmscsdzil38ssnpmdb-python3.13-webdataset-1.0.2-dist \
  /nix/store/8mdc864kis7arc2854jp85is7l683q2q-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/avdk90az552azgfxsvav7bfsaq3rcbzp-python3.14-lmdb-2.3.0 \
  /nix/store/gcz19n8cqbcxlv715fn2kd1px2gsy4w9-python3.14-open-clip-torch-3.3.0 \
  /nix/store/b1g5n5wng4y415v3pkplvbj0mg6b5nal-python3.13-webdataset-1.0.2 \
  /nix/store/qkswxhc43s0zd2spdmdvx32qlycvw465-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/nj327cfj4g6kxkn600jgxfrgl868l7i2-python3.13-wikipedia2vec-2.0.0 \
  /nix/store/whcnx6vlbqihk39v5xhq27f38wwgxbk7-python3.13-wikipedia2vec-2.0.0-dist \
  /nix/store/zicdjca795pzzjv2gqn4jmcgzhn5sqq1-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/x1dpy6bk0fkzygz2pha37fn5f7d0qphg-python3.13-lmdb-2.3.0-dist \
  /nix/store/kxyzx359mpl8pa93hv37v7v79hphyhvg-python3.13-open-clip-torch-3.3.0 \
  /nix/store/ld0pr67zq7yaxwvvbww0d850ldri86ra-python3.14-webdataset-1.0.2-dist \
  /nix/store/myndyy1ps0qa3klf4apiilbycnr1jvms-python3.14-lmdb-2.3.0-dist \
  /nix/store/r8myjbhn6if45184415a8rm8pm80r8gs-python3.13-lmdb-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n56r3fmx6lml9fypgzf7g8aapnzh60fw-python3.14-lmdb-2.3.0 \
  /nix/store/49yzlnrn5n4dlms08vq601abs8hqmgq2-python3.14-open-clip-torch-3.3.0-dist \
  /nix/store/i41mlw7qw08i36m973hhdc3f1mn6rqn2-python3.13-webdataset-1.0.2 \
  /nix/store/9mfjsfmcxbygzdfqr85kxn83zsv18kr6-python3.14-open-clip-torch-3.3.0 \
  /nix/store/79gcmdvf3k131sjc5888w1fmjikdfb5w-python3.14-webdataset-1.0.2-dist \
  /nix/store/hv1n4sm9gc1fyv1sxpy62iykypq31mjw-python3.13-paddleocr-3.7.0-dist \
  /nix/store/blx54kvn6dnk22n9dvkhb5q0y7d6r26i-python3.13-webdataset-1.0.2-dist \
  /nix/store/igyzk3fc34w1zjw7lwxhg189yinba8jq-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/fjgd8ijhhr8icyl8avcylhab3daikxf2-python3.14-lmdb-2.3.0-dist \
  /nix/store/4ywjiijjxzapckvd2ic53zdcy6rs2ryk-python3.13-wikipedia2vec-2.0.0 \
  /nix/store/c06pakc25izqg5vbraf4ss2327zmclbz-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/s1n7x44f6cpv6qj1silssbivks0m69jj-python3.13-lmdb-2.3.0 \
  /nix/store/1vq5mqc7svm7iv3vzgkw8jj27z3piyp0-python3.14-webdataset-1.0.2 \
  /nix/store/s9r0jsh8rwln7fmiyqbdp615g40nsfby-python3.13-wikipedia2vec-2.0.0-dist \
  /nix/store/s5c425g0ww7icnwx5h70gw7phdmnn8v7-moonraker-0.10.0 \
  /nix/store/z2hin85yhxk0ln2wkxvy4nad2wpngriw-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/jxkkhww0hap94hmshzvwqvdl3wi25wf9-python3.13-lmdb-2.3.0-dist \
  /nix/store/qsfa51j7aljr097ihwac60qvzbz5yf2c-python3.13-paddleocr-3.7.0 \
  /nix/store/lf2dzjqxmr4mdvkigk77r97fl8hniz7d-python3.13-open-clip-torch-3.3.0
```
---
### `x86_64-linux`
:x: 7 packages still failing to build (also failed on master):

- moonraker
- python313Packages.mace-torch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mace-torch
- python314Packages.mmcv
- python314Packages.mmengine
:white_check_mark: 9 packages built:

- python313Packages.lmdb
- python313Packages.open-clip-torch
- python313Packages.paddleocr
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python314Packages.open-clip-torch
- python314Packages.webdataset
- python314Packages.wikipedia2vec

---
### `aarch64-linux`
:x: 1 package failed to build:

- moonraker
:x: 6 packages still failing to build (also failed on master):

- python313Packages.mace-torch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mace-torch
- python314Packages.mmcv
- python314Packages.mmengine
:white_check_mark: 8 packages built:

- python313Packages.lmdb
- python313Packages.open-clip-torch
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python314Packages.open-clip-torch
- python314Packages.webdataset
- python314Packages.wikipedia2vec

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages still failing to build (also failed on master):

- python313Packages.mace-torch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mace-torch
- python314Packages.mmcv
- python314Packages.mmengine
:white_check_mark: 10 packages built:

- moonraker
- python313Packages.lmdb
- python313Packages.open-clip-torch
- python313Packages.paddleocr
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python314Packages.open-clip-torch
- python314Packages.webdataset
- python314Packages.wikipedia2vec
