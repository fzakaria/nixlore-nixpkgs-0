From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqltrie: 0.11.3 -> 0.12.0
Date: Mon, 30 Nov 2026 20:36:19 +0000
Message-ID: <595672.c7291187150@nixpkgs.nixlore.dev>
In-Reply-To: <595672@nixpkgs.nixlore.dev>
References: <595672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595672#issuecomment-7291187150
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595672`
Commit: [`d6e9a7ff90648ef1908fd8bb986a58fe914e0a79`](https://github.com/NixOS/nixpkgs/commit/d6e9a7ff90648ef1908fd8bb986a58fe914e0a79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6e9a7ff90648ef1908fd8bb986a58fe914e0a79..pull/595672/head))
Merge: [`e3d98e16da121eda599c8b6099e711febaee7704`](https://github.com/NixOS/nixpkgs/commit/e3d98e16da121eda599c8b6099e711febaee7704)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46501641945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5fjhqx1i4cq08jmv1i1c3g16g652jaj-python3.14-sqltrie-0.12.0 \
  /nix/store/88p8q2r33maxmbc73dqgjhhnvy4k8xkq-python3.14-dvclive-3.49.0 \
  /nix/store/4525fp93g6gpx0f8v7d3855kkh58z9v1-python3.13-dvclive-3.49.0 \
  /nix/store/b9jm05zcmif5ywah5wpsk3b4xyjq6z7b-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/0r97c5cnw99nf589y7bpyfd4q5fmmg9z-python3.13-dvc-data-3.18.3 \
  /nix/store/waqv5s4rkqhfllf1vwlaq7980qimyr01-python3.14-sqltrie-0.12.0-dist \
  /nix/store/9laphfyrr1ll28vk5hf603pyli29azkz-python3.14-dvclive-3.49.0-dist \
  /nix/store/0qgxzj51qdcb8nlr0mvsjz0iqg1m9ljl-python3.14-dvc-3.67.1-dist \
  /nix/store/5sw183ny8bg9jdfwwwrvpj6whz4aj60c-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/q6lcs9fwyk9v46lrq2l8wwzdm0spxfc6-python3.14-dvc-3.67.1 \
  /nix/store/7ayvkqn70lhr735n26rq6lc0k3bfnk18-python3.14-dvc-3.67.1 \
  /nix/store/r6m618g1qfs5ylzgskazy927jqjmqkjh-python3.14-dvc-3.67.1 \
  /nix/store/r7in57yg29xvnwm7xyv4xqg7dmy8p6b0-python3.14-mmcv-2.2.0 \
  /nix/store/0ccsardm363g07jm5c1cnixs74h0dnwz-python3.13-dvc-3.67.1-dist \
  /nix/store/v4q4qza9wx4mzkhjb72bpd1d86z59hzs-python3.14-dvc-3.67.1-dist \
  /nix/store/7ihv8ygkjm7i90v8qy7ncd27mpfzw0kc-python3.14-mmcv-2.2.0-dist \
  /nix/store/w38yx0hcyxxzg5nhi5ln6nnivn5xiix7-python3.13-dvc-3.67.1 \
  /nix/store/0rx81vgjqfif0wa14ypvrv3hp4pk9r99-python3.14-dvc-3.67.1-dist \
  /nix/store/3wx8g76vl0rrnhx9y11gjpjq37m9vham-python3.14-mmengine-0.10.7 \
  /nix/store/0h9a8smsahlfw7anqwl3xkmpdix8f1h9-python3.13-dvc-data-3.18.3-dist \
  /nix/store/0mrjhd1dj1nzv7w33qvgchw5d1b8hzrq-python3.14-dvc-data-3.18.3-dist \
  /nix/store/1wxh73xqsvck8inqp74b5121l8cdgyjk-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/q3i6cwd9i9nrk98lcg8iyf23x2zfapx3-python3.13-dvclive-3.49.0-dist \
  /nix/store/dv7r691gxgjh07j3dc9kczh6fl3wkb5k-python3.13-mmengine-0.10.7-dist \
  /nix/store/z9003nj11naxjljw5gs6d9drk1d1mxpq-python3.14-dvc-data-3.18.3 \
  /nix/store/6g2476c7kw4mnxwxfnhf1yj8mpi94ddi-python3.13-sqltrie-0.12.0 \
  /nix/store/i15fi72xgijar7isx8sicp4pzw4kcrm3-python3.14-mmengine-0.10.7-dist \
  /nix/store/0d87ms2p159yva2hxm1822zv9k38cghw-python3.13-mmcv-2.2.0 \
  /nix/store/qfzq945r73dignpi81lynmnssdm51vda-python3.13-mmcv-2.2.0-dist \
  /nix/store/0zhyazgzy59k011cw2fvj90jg0r62wdd-python3.13-mmengine-0.10.7 \
  /nix/store/99fdnv62dw0zc0c617iq34gp1dpm8098-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/1gj7y69s139dg4vjdp6h45w3yij51rn5-python3.13-sqltrie-0.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iymg8x7120a8xsvacg8nrx289nch1iwr-python3.14-dvc-data-3.18.3 \
  /nix/store/gixi07c7f31wg3j6zxn1x9kb7f5qcrzy-python3.14-dvclive-3.49.0 \
  /nix/store/s513dsfgspy5vicavhhc7j73shgcy9mz-python3.14-dvc-3.67.1-dist \
  /nix/store/3a0cr7qpmhsj13a18yj8rs0hj38vc6n8-python3.13-dvclive-3.49.0 \
  /nix/store/0dacmh8rlczkc000lysfvlpqi9jfiyii-python3.13-sqltrie-0.12.0-dist \
  /nix/store/8rj8khhnics366k07q0q3sbzx0wlsqby-python3.14-dvc-3.67.1-dist \
  /nix/store/ni3cbrhyv3z0x40m8mq0jqdis4bd29dd-python3.13-dvc-data-3.18.3 \
  /nix/store/lsc040597idy5v4f69sg52ggwxrxrmhc-python3.14-mmcv-2.2.0-dist \
  /nix/store/r4c0dy800zw0qd3b5zrqsgsjhvsibq3v-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/5nal03qz38fih8f3448sypcxq5savhh9-python3.14-dvc-3.67.1-dist \
  /nix/store/0rhj6xzgr2xxlp9y3pi548n13l5smg9p-python3.13-dvc-data-3.18.3-dist \
  /nix/store/nsziglbap8vw7cssx58h7p08asxm62xv-python3.14-mmengine-0.10.7 \
  /nix/store/vvzfy13r1frkmhd0gnvjak5qjzq9crni-python3.14-dvclive-3.49.0-dist \
  /nix/store/2g2w55b48rvyawljhwsjdig2g0mli2yj-python3.14-dvc-data-3.18.3-dist \
  /nix/store/cn3n2h70k8qn0yxa5ynx6q9hf22vp456-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/vis2k75yk93djmfpwlacm087yg9hxsl8-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/lb71ph37z7cgq64j8xckwpr1avrnbx9r-python3.13-dvclive-3.49.0-dist \
  /nix/store/iwphncwkmgma48rxi4y66vi0g90lp9y7-python3.13-mmcv-2.2.0-dist \
  /nix/store/6f0aynibx2829gyqfcakb25nvkgq82kn-python3.13-mmcv-2.2.0 \
  /nix/store/v3gj2j8l874hxn6d70q6c3q5c3csg9pi-python3.14-dvc-3.67.1 \
  /nix/store/a7g9rp2d4ba6sqf6irvjilkplhr6czjc-python3.14-sqltrie-0.12.0-dist \
  /nix/store/c3b30qvkqs9gbj3a528hgyhv4bg7vbc2-python3.13-dvc-3.67.1 \
  /nix/store/g4djc7833nf6glnqlk6dbn87bz5nyznf-python3.14-dvc-3.67.1 \
  /nix/store/0p5ixq2376m0j258invxhvcaqfnqwkkh-python3.14-dvc-3.67.1 \
  /nix/store/nfzw6m41jw123nw3djnky80826r2sagw-python3.13-mmengine-0.10.7-dist \
  /nix/store/dk3kx5r0wvbl9lhckmskcbvykx5li7kh-python3.13-dvc-3.67.1-dist \
  /nix/store/340x9dyp5x91xi5kkv788mji4iwbxi74-python3.14-mmcv-2.2.0 \
  /nix/store/ngxnjxjikcyri2hwi7p1a7s6p0i9j5ic-python3.14-sqltrie-0.12.0 \
  /nix/store/bhiyb87n6sd0b41bx5fyj2pwhzjc4pxq-python3.13-mmengine-0.10.7 \
  /nix/store/qs6s21wpfx0459j57z9dqqp1mk67dlzc-python3.14-mmengine-0.10.7-dist \
  /nix/store/7wy7hnb0w286bixl6jm0x0wfm7znn4an-python3.13-sqltrie-0.12.0 \
  /nix/store/cdd3f7xkq1gpq26am18w6kp7ghirm0h4-python3.13-dvc-hdfs-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zch1by5sh8g75mxpm05g4lwc5776cx9v-python3.13-sqltrie-0.12.0-dist \
  /nix/store/wcizqnr74szbnaj6l8ip9d6liaca44cb-python3.14-mmengine-0.10.7-dist \
  /nix/store/dxjik976f12fpzrql3x5pn8lp5v1c7zf-python3.13-mmcv-2.2.0-dist \
  /nix/store/icxz017lhakvcczr22pv46x2ffzxvvnk-python3.13-mmengine-0.10.7-dist \
  /nix/store/ib6raacj1q2yhw57xv3bk18p48vkap7i-python3.13-mmengine-0.10.7 \
  /nix/store/c1qyyk9xngw0gii02k87v0wg47x115hh-python3.14-dvclive-3.49.0 \
  /nix/store/906hpvsbiy25kc7bv5q2jk9i52f65ars-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/4hv453v80zra7wbq4y7qwv8vsl4ip05c-python3.14-dvc-3.67.1-dist \
  /nix/store/b794qcjxmngz1mz42ak023rd4fhklfmk-python3.13-dvc-3.67.1-dist \
  /nix/store/i6whhyc9cgpxzcapax88lma6pppmgyzq-python3.13-dvc-data-3.18.3 \
  /nix/store/qklwshkd6l0k8ycgs4z0g082cqmv2ahb-python3.13-mmcv-2.2.0 \
  /nix/store/xhdwf6x76aczgxfrdn5q2mm57q70s83z-python3.13-dvclive-3.49.0 \
  /nix/store/mb9ai1320vqdbli1rncbx4k194kpm9hh-python3.14-mmcv-2.2.0-dist \
  /nix/store/b1ld2v53nsgrqs9cq5s448mfdqwj1gy8-python3.14-dvclive-3.49.0-dist \
  /nix/store/h0av5n6vvwxl7fkmg9abrvyka8jsl7ym-python3.14-dvc-3.67.1-dist \
  /nix/store/y2548knqf27i5scjlxzirdqi54wpwbfp-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/fanj0a14l8gqbb2nsfsvgrc7m605dl7b-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/08hngraksik31agl8vqkvdsppmrqzq6y-python3.13-dvc-3.67.1 \
  /nix/store/8qf8dy3z9ndgs0p78sg27dymwf85lfvn-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/c3gb22376wmdxdn5fazb7nqkbdh7zjr7-python3.14-sqltrie-0.12.0 \
  /nix/store/6ia1n10v288qdgnbq6iakj4j3wglvvxn-python3.13-dvclive-3.49.0-dist \
  /nix/store/2d1lm9ln39hk9qhph66nz1rpj9sp2zi8-python3.14-dvc-3.67.1 \
  /nix/store/w0dxpzv9qvr5vzl9vg7wsb477nskci13-python3.14-mmengine-0.10.7 \
  /nix/store/gmaa7f5akj6c9g8q0bsn53r29rcb50jc-python3.14-dvc-3.67.1 \
  /nix/store/pv78gyp4fzqlzvf2v453nb49r2wc3rb9-python3.14-sqltrie-0.12.0-dist \
  /nix/store/4kzn1w87fw3pgyzyf34ckvg57bl2rbqv-python3.14-dvc-3.67.1 \
  /nix/store/cx6hmid1bg0v57n9ga44cnxbi66n3dgp-python3.13-sqltrie-0.12.0 \
  /nix/store/ff96jbwrcrg1dpcx8rw23qxwaq47qga6-python3.14-dvc-data-3.18.3 \
  /nix/store/biw7109zza26zhlsdbvcpfc0vzmfg56q-python3.14-dvc-data-3.18.3-dist \
  /nix/store/040inpw8rcb3b4ahd2p7ksq8wiv3ak6n-python3.13-dvc-data-3.18.3-dist \
  /nix/store/3wkwqbyc0fafh1q0nlxllfz84wnlvrs6-python3.14-dvc-3.67.1-dist \
  /nix/store/rkg161xs88zji8wiq30qb1kkfg56i744-python3.14-mmcv-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.dvc-data
- python313Packages.dvc-hdfs
- python313Packages.sqltrie
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sqltrie
- python313Packages.mmengine
- python313Packages.mmcv

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.dvc
- python313Packages.dvc-data
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- dvc
- dvc-with-remotes
- python313Packages.sqltrie
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.sqltrie
- python314Packages.mmcv
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 16 packages built:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-data
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sqltrie
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sqltrie
