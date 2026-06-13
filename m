From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mypy-boto3-*: updates
Date: Sat, 13 Jun 2026 17:24:52 +0000
Message-ID: <531255.c4699246579@nixpkgs.nixlore.dev>
In-Reply-To: <531255@nixpkgs.nixlore.dev>
References: <531255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531255#issuecomment-4699246579
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531255`
Commit: [`ec86f8300f87a1c75e8b0f7cdf081b62903023ae`](https://github.com/NixOS/nixpkgs/commit/ec86f8300f87a1c75e8b0f7cdf081b62903023ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec86f8300f87a1c75e8b0f7cdf081b62903023ae..pull/531255/head))
Merge: [`726eca4dc3b6b726e53d24193834df2c18ef8a50`](https://github.com/NixOS/nixpkgs/commit/726eca4dc3b6b726e53d24193834df2c18ef8a50)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27473302991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ysg07w6d48cz3pq8achqcj0rq63zhwid-python3.13-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/gfwjs90r2g11xsx9zpab6spz8722x7i3-python3.13-mypy-boto3-glue-1.43.29 \
  /nix/store/gad5cyadzj9348lzlpxpbn8sdfsl176z-python3.14-mypy-boto3-eks-1.43.29-dist \
  /nix/store/2i5bvla9pdm8fcgqkpdmbmvb4pkm56fg-python3.13-boto3-stubs-1.43.29-dist \
  /nix/store/xrb5p1x13zsr1qkxj7wvjrj9vv7c9mhg-python3.14-mypy-boto3-iam-1.43.29-dist \
  /nix/store/k35lq30n5ixr3j39j5vbayd1vim7xkd0-python3.14-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/d3kpchwrck3b3qmxz9hdvvih6raddd0i-python3.14-mypy-boto3-glue-1.43.29 \
  /nix/store/2pli0jncml22r82ndb655kiznfk06n4i-python3.13-mypy-boto3-eks-1.43.29 \
  /nix/store/jizdb7r7ycmm0zvxypfns9iqyddxjjh7-python3.14-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/08igmhfn4gx2ykqpl344fmm6yhskh2d7-python3.14-mypy-boto3-firehose-1.43.29 \
  /nix/store/16jhvhp7ffasry5n0048p51xzplldg9k-python3.14-boto3-stubs-1.43.29 \
  /nix/store/2swvir8lvn2ygsnyvi4hrbq5jv07rqpm-python3.13-mypy-boto3-acm-1.43.29 \
  /nix/store/iw0nam2arhdli8damgmdqnafl1wp3j85-python3.14-boto3-stubs-1.43.29-dist \
  /nix/store/9aqw3ds1j1fy96m1i8p279msxr0llvp0-python3.14-mypy-boto3-acm-1.43.29 \
  /nix/store/1h9wf4s4mxjhlfrxa2b7qhygx4k2wgw1-python3.13-mypy-boto3-iam-1.43.29-dist \
  /nix/store/dwr8lqizkplp9znqijh8n9z0mm90aaw6-python3.13-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/b2jppsx71yr0jyrdwjd3cysklah8v7dw-python3.14-mypy-boto3-eks-1.43.29 \
  /nix/store/zzmwyhfm144kx6l884qbiq7hz3mp4vlh-python3.13-mypy-boto3-firehose-1.43.29 \
  /nix/store/dnv5c9br64c02ggz3hza1px29axh03by-python3.14-mypy-boto3-iam-1.43.29 \
  /nix/store/kcxz70jpd7s6c4nc067f7blkzkjl4r5s-python3.14-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/w99sdq18rd8h23sl4vp6w5vs772p0zdv-python3.13-boto3-stubs-1.43.29 \
  /nix/store/mid1rz8mrpa13iavmv5ylkggi7zxi486-python3.14-mypy-boto3-acm-1.43.29-dist \
  /nix/store/wavcrpalqnmn1gpg2kq6d90rg5s4xjsd-python3.13-mypy-boto3-eks-1.43.29-dist \
  /nix/store/wi1h0v7gl241l9mvf6hlrfsx1q70r9h2-python3.13-mypy-boto3-glue-1.43.29-dist \
  /nix/store/24xcvc1nav6a5a1pd27w8iy9490l5m4c-python3.13-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/1fbzm3pz9kgx561fl01a9klj0kx5jan1-aws-sam-cli-1.160.0 \
  /nix/store/5ll5cbazk5a9zsga9qy3dg64rliznays-python3.13-mypy-boto3-iam-1.43.29 \
  /nix/store/im9z92v4r6005s68yvv3j46g1mfbl5cp-python3.14-mypy-boto3-glue-1.43.29-dist \
  /nix/store/xyg648a9hynmzkh2sdixjbjckw2lf4jg-python3.13-mypy-boto3-acm-1.43.29-dist \
  /nix/store/4xf2z9f18bj06wzkzksdfgbsv88q7kis-aws-sam-cli-1.160.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p2rc9b6w9z7p55nmzqvxb52m3jn8rsda-python3.14-mypy-boto3-firehose-1.43.29 \
  /nix/store/301b8ms457cr6vpvq75pgl119zzakg42-python3.14-boto3-stubs-1.43.29 \
  /nix/store/kqhgpvwbhf9c2rwk47pfix5xqqxrn93f-python3.13-boto3-stubs-1.43.29-dist \
  /nix/store/5vz4xxn818mp8dbpy2srywvqiggf4al7-python3.13-mypy-boto3-acm-1.43.29 \
  /nix/store/45vn30ga2v671g60vkd0rwg0kiqbd7qm-python3.13-mypy-boto3-glue-1.43.29 \
  /nix/store/n56iiabjx4gdg4qf1lvjh3abavahqwba-python3.14-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/d98jxrq4pygn832rxqp5lm89ywwp8n28-python3.14-mypy-boto3-acm-1.43.29 \
  /nix/store/h6m5979di723na13p9kdhxpp32r0gaaq-python3.13-boto3-stubs-1.43.29 \
  /nix/store/fv9v5gkwbqswbynwbawz9h0ql1nw1v7d-python3.14-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/471hb8nwvqi4ph3l9br476shn14dgdl4-python3.13-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/jxr1g08cg300bhqfxg15lpznx3fvkzq8-python3.14-mypy-boto3-iam-1.43.29-dist \
  /nix/store/0g1cv3dcgb8cyx0zqgj6dykq6zdpfc1l-python3.13-mypy-boto3-iam-1.43.29 \
  /nix/store/wy4hiy3pdn4b6maxqxhcl7x84lzi76g2-python3.13-mypy-boto3-eks-1.43.29 \
  /nix/store/97za6v50l3jjc5cxr2jdzvxzj5jwi6dz-python3.14-mypy-boto3-eks-1.43.29 \
  /nix/store/2y87byb1rfjh5jfmfixq87ihz1l0liyq-python3.14-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/bjs1wjkb0h50pinrp8xxpjzr09f7mnli-python3.13-mypy-boto3-glue-1.43.29-dist \
  /nix/store/a2n384m5zjmvxxrs337wwip58b202w4r-python3.13-mypy-boto3-eks-1.43.29-dist \
  /nix/store/6fziirqw9ydmprq6nwbqgknpqya8ncdi-python3.13-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/y1jxxmh4a4gsmq1a1ryn60m2h4h0532k-python3.14-boto3-stubs-1.43.29-dist \
  /nix/store/4a8nbz7i957wqvakd7z0s4grbbgigqgs-aws-sam-cli-1.160.0-dist \
  /nix/store/3wj14pp61h1a1kfg60r1bfdgzfwgrmml-python3.14-mypy-boto3-eks-1.43.29-dist \
  /nix/store/86bs8x8fvh7h54vvgndkq1ljbkw5djj9-aws-sam-cli-1.160.0 \
  /nix/store/hla99zdya2iwwc2km6k6cv6lr03y6gn3-python3.14-mypy-boto3-glue-1.43.29-dist \
  /nix/store/ii8zh37kcvj5am1jyv4ydz0skpn4kfk2-python3.14-mypy-boto3-glue-1.43.29 \
  /nix/store/1000dvjr1sxv19avcslrc6wvarkvl1xb-python3.14-mypy-boto3-iam-1.43.29 \
  /nix/store/q95cx0963h8pjr848gw2fqlx5pbla83k-python3.14-mypy-boto3-acm-1.43.29-dist \
  /nix/store/66chvx0scc7y0lbgpilgrbwql1kk94sf-python3.13-mypy-boto3-acm-1.43.29-dist \
  /nix/store/5y7a07927ks6p6qsfgz5jy2pw5gf8ygq-python3.13-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/00svy3s4q1av86na78bvqag2s7b99bp4-python3.13-mypy-boto3-iam-1.43.29-dist \
  /nix/store/91i15hhpams9dl9qs5a7bwk9jbl391xf-python3.13-mypy-boto3-firehose-1.43.29
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c85bl8pdlslxlnbyxas6xgdcdn34cizr-python3.13-boto3-stubs-1.43.29-dist \
  /nix/store/4wk2p291vz5il95nkfn7g2lvb46vj8kp-python3.14-mypy-boto3-firehose-1.43.29 \
  /nix/store/35r82ixlbij67wq2rnqy97c5h4kk3ffl-python3.13-mypy-boto3-iam-1.43.29 \
  /nix/store/iisn4mmg116bg5z816l46q11xzzh680b-python3.14-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/3fsv9k73b5fdvvnk26i70rih2lhk3cg5-python3.14-mypy-boto3-iam-1.43.29 \
  /nix/store/x509ngz9b9m965nix39p9i8wkz019wpk-python3.13-boto3-stubs-1.43.29 \
  /nix/store/42149q0pwd54232lsqk5mc0whxqg09nq-python3.13-mypy-boto3-firehose-1.43.29 \
  /nix/store/20hxwr4x4ssllpsgl7ff412m7bwxs9bl-python3.13-mypy-boto3-eks-1.43.29-dist \
  /nix/store/kzvbxlla8y06crn3dc8pclvh4i7ys1ck-aws-sam-cli-1.160.0 \
  /nix/store/y7698ys68ickqrj8xrgv3pr8g99xmv0x-python3.13-mypy-boto3-acm-1.43.29 \
  /nix/store/2bcxfzmyg5sf6psy88l4vdmd3l8i3s10-python3.13-mypy-boto3-iam-1.43.29-dist \
  /nix/store/fbvh3a2xzzk3a50wqvsymdg36bfd8fgp-python3.14-mypy-boto3-acm-1.43.29 \
  /nix/store/zi49q4nr9mf6ff0zc0zc8ysjr9v63id1-python3.13-mypy-boto3-eks-1.43.29 \
  /nix/store/1v3j3m9b7qrsgcdxj8p3pfq2hi31jlbk-python3.13-mypy-boto3-glue-1.43.29-dist \
  /nix/store/nwgyw6rcdrf1lky6gvd1bmzm4shsqfh7-python3.14-mypy-boto3-eks-1.43.29 \
  /nix/store/zgs2s5m6azk0xph03qf91ig84cxda73x-python3.14-mypy-boto3-iam-1.43.29-dist \
  /nix/store/id3cw8mi34dz4avhicd48g68ggw7ka49-python3.14-mypy-boto3-eks-1.43.29-dist \
  /nix/store/mxgjfxzybn6dr1llnv6fqbqa8fb7mqqr-python3.14-boto3-stubs-1.43.29 \
  /nix/store/06f6znla7zw4xcfpmig2l7p3y4jm3dcn-python3.13-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/v8q68hc73ri3mafaziq8w0x3q03s9nx3-aws-sam-cli-1.160.0-dist \
  /nix/store/9q5v2j2iz0329n64gsfzm1p8m5q9r08p-python3.13-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/ksrscb989wp4z2kiam2m96bihmbp7nwd-python3.13-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/lclyywjpam4aywbkvhmszb10zxskyh1v-python3.14-boto3-stubs-1.43.29-dist \
  /nix/store/gb9sv069xw967v55nqx9f35qjil1w9lh-python3.14-mypy-boto3-acm-1.43.29-dist \
  /nix/store/qikzgnqivv8mjic7gn89isiyj8ij3fmy-python3.14-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/m1cv2wwrjna64x2kkkyz00rycgf5sqgj-python3.13-mypy-boto3-glue-1.43.29 \
  /nix/store/0xmvk4bch5y20nnvxrbhp4wqk1z0c0rs-python3.13-mypy-boto3-acm-1.43.29-dist \
  /nix/store/95j8jv5pcxaf54qam87rrqhzbc1pqwvv-python3.14-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/g8rg3zs7admc66w0rya7bzdq6nvh6vzy-python3.14-mypy-boto3-glue-1.43.29-dist \
  /nix/store/y0xk47hmixf2z7w04cabdpmy8y3vfg0k-python3.14-mypy-boto3-glue-1.43.29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4mq8w3984wyfd9pam64rb2vrq46n6lin-python3.14-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/1ilpgpnmc65f0gzwsfh45pvjli70nsf8-python3.13-mypy-boto3-glue-1.43.29 \
  /nix/store/9n497wib2gagh506w0m8spp0gd4hmg96-python3.13-mypy-boto3-sagemaker-runtime-1.43.29 \
  /nix/store/56ffl20ld4g4cnb41qvhj8haqb9rjfkm-python3.14-boto3-stubs-1.43.29-dist \
  /nix/store/3jr4cx5zfs75l48lyrsvdliay3gwap62-python3.14-mypy-boto3-iam-1.43.29-dist \
  /nix/store/yksfl9kr8xwfk4pz9f1cnw20d5krbwj4-python3.13-boto3-stubs-1.43.29-dist \
  /nix/store/v4ggn763127mqpk89ni1rsjw1nrd9pzl-python3.14-mypy-boto3-glue-1.43.29-dist \
  /nix/store/aqybpvi1k6dnyj0fjs09a7pwkqxf1j6m-python3.13-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/wiwj0v8rc2vkqccrdjcpamxr07rkrr5i-python3.13-mypy-boto3-acm-1.43.29-dist \
  /nix/store/d438mlcvxpxjysjmd7f0clm9d0b7xb6z-python3.13-mypy-boto3-eks-1.43.29 \
  /nix/store/byxxf8js5804flmr0qc7xqn2mpga0ss0-python3.13-mypy-boto3-firehose-1.43.29 \
  /nix/store/1y16nc1zc24l3szxacix183w8vl8fypp-python3.14-mypy-boto3-sagemaker-runtime-1.43.29-dist \
  /nix/store/ggfa0n7q258gnbdn7x1x5k5dcajy1asd-python3.14-mypy-boto3-eks-1.43.29 \
  /nix/store/ny8pjwjz0ikrzkrz0yxxs5g6hdf3g213-python3.14-mypy-boto3-eks-1.43.29-dist \
  /nix/store/r74y1h6nm8bmnwb8vb4sakk92gddgbc3-python3.13-mypy-boto3-glue-1.43.29-dist \
  /nix/store/hkagcbj8dp602ksqy4w8dlzk8b6iq6hg-python3.13-boto3-stubs-1.43.29 \
  /nix/store/i0ayjrjkpg4yd3sniar8q9s6vs0r5mq8-aws-sam-cli-1.160.0-dist \
  /nix/store/jklnkdgf8ry6yg3a0mnbhvkpg518xlgw-python3.13-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/1svma0ivp3xq3r2579pjkd0v3ks52qdi-python3.14-mypy-boto3-glue-1.43.29 \
  /nix/store/j3p0mygnklbwjhw5cknn5xajdkwvdvlw-python3.14-mypy-boto3-firehose-1.43.29-dist \
  /nix/store/y41h1k2724b4sqsswh3rxdca7y0wp32j-python3.14-mypy-boto3-firehose-1.43.29 \
  /nix/store/4g3csbszsn85lakkhyds72saj8xa72rf-python3.13-mypy-boto3-eks-1.43.29-dist \
  /nix/store/sk0q3xnjn17sxd1v39g1wjzj972nmm7f-aws-sam-cli-1.160.0 \
  /nix/store/5azci1qgml1pazx28mdfmzamjm1h9x8h-python3.14-mypy-boto3-iam-1.43.29 \
  /nix/store/zxsxpxr415ynxnjv5smf0ymdzllp8bvv-python3.13-mypy-boto3-iam-1.43.29-dist \
  /nix/store/al9fybanl9bwcin8jznnj7z4ljgzd7xh-python3.14-boto3-stubs-1.43.29 \
  /nix/store/8klpxhvbhr6a03aph7hyz5qzzabm5q4q-python3.14-mypy-boto3-acm-1.43.29 \
  /nix/store/1ch4v68cdd4dqdqs7a4f0v3hyjdn1p8i-python3.14-mypy-boto3-acm-1.43.29-dist \
  /nix/store/v8dbq6qa5019r9qywcmxnd6wwj512xal-python3.13-mypy-boto3-acm-1.43.29 \
  /nix/store/ai165xdk86fyy5f60w758xpc7wl75bkq-python3.13-mypy-boto3-iam-1.43.29
```
---
### `x86_64-linux`
:white_check_mark: 15 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-acm
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-firehose
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-iam
- python313Packages.mypy-boto3-sagemaker-runtime
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-acm
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-firehose
- python314Packages.mypy-boto3-glue
- python314Packages.mypy-boto3-iam
- python314Packages.mypy-boto3-sagemaker-runtime

---
### `aarch64-linux`
:white_check_mark: 15 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-acm
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-firehose
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-iam
- python313Packages.mypy-boto3-sagemaker-runtime
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-acm
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-firehose
- python314Packages.mypy-boto3-glue
- python314Packages.mypy-boto3-iam
- python314Packages.mypy-boto3-sagemaker-runtime

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 15 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-acm
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-firehose
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-iam
- python313Packages.mypy-boto3-sagemaker-runtime
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-acm
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-firehose
- python314Packages.mypy-boto3-glue
- python314Packages.mypy-boto3-iam
- python314Packages.mypy-boto3-sagemaker-runtime

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 15 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-acm
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-firehose
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-iam
- python313Packages.mypy-boto3-sagemaker-runtime
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-acm
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-firehose
- python314Packages.mypy-boto3-glue
- python314Packages.mypy-boto3-iam
- python314Packages.mypy-boto3-sagemaker-runtime
