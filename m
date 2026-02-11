From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.mypy-boto3-*: updates
Date: Wed, 11 Feb 2026 21:49:34 +0000
Message-ID: <489449.c3887409625@nixpkgs.nixlore.dev>
In-Reply-To: <489449@nixpkgs.nixlore.dev>
References: <489449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489449#issuecomment-3887409625
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489449`
Commit: [`38422b56ca5d5035588c08e487990920ab7578c9`](https://github.com/NixOS/nixpkgs/commit/38422b56ca5d5035588c08e487990920ab7578c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38422b56ca5d5035588c08e487990920ab7578c9..pull/489449/head))
Merge: [`b723c3b35a9fad9a7f6ac2bbcdd69e0884d75d4a`](https://github.com/NixOS/nixpkgs/commit/b723c3b35a9fad9a7f6ac2bbcdd69e0884d75d4a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21923970560

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/77vxzgr4ccd7dvz76pzazb5gcda7yhhs-aws-sam-cli-1.153.1 \
  /nix/store/fi6vqhrrppm7hphndjj75zj6hckn67wy-aws-sam-cli-1.153.1-dist \
  /nix/store/f9yhf71gl08fn1ysgni74bnp4zacvxbi-python3.13-boto3-stubs-1.42.46 \
  /nix/store/mfg6fs7g387jbc0lz5z72843qcmh492l-python3.13-boto3-stubs-1.42.46-dist \
  /nix/store/v0ry8d9gj7ij760g8jickl3vdwziph3k-python3.13-mypy-boto3-connect-1.42.46 \
  /nix/store/d957kg14sk8zv8wcfxa255hi2x5hji33-python3.13-mypy-boto3-connect-1.42.46-dist \
  /nix/store/p1wbqm5v5j184rigal7ymc78ys0rh66p-python3.13-mypy-boto3-eks-1.42.46 \
  /nix/store/9q13d412hs8d31c8mswwmpkjf6gmi8yp-python3.13-mypy-boto3-eks-1.42.46-dist \
  /nix/store/43dn2j9zhbrzl5yb764g5dc1qga0q2sw-python3.13-mypy-boto3-kafka-1.42.46 \
  /nix/store/v6ly86vvmc00cb51w7l2fnf3s1kwswvx-python3.13-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/pbvafpwgy0g6mjn6kjb267l1hy6dkg16-python3.13-mypy-boto3-rds-1.42.46 \
  /nix/store/782hw7kijl1xgn9s28k3dhapb25rir0l-python3.13-mypy-boto3-rds-1.42.46-dist \
  /nix/store/757sd7lqrp07m2cjciilhk3w47d1f52c-python3.14-boto3-stubs-1.42.46 \
  /nix/store/5m3qyay5di71cyq3l9q2hg9835p1cvmp-python3.14-boto3-stubs-1.42.46-dist \
  /nix/store/1jk3r728kcha3wpww24ahn32fpfd5c1d-python3.14-mypy-boto3-connect-1.42.46 \
  /nix/store/h8rq5sywzw6bxz63qpcddfwhmxkji2xy-python3.14-mypy-boto3-connect-1.42.46-dist \
  /nix/store/mbd9pgxx95dsl0awr3zsjw2n29ilf43v-python3.14-mypy-boto3-eks-1.42.46 \
  /nix/store/vznixb6hhkdnixggn087n2frbx9j1b2i-python3.14-mypy-boto3-eks-1.42.46-dist \
  /nix/store/47agz1hg53ch44ddwafmx3k7s2m8rf6w-python3.14-mypy-boto3-kafka-1.42.46 \
  /nix/store/8291fdkdhgxl3x0m6fx0sk1jwf1l7qz1-python3.14-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/9x7p1dgmfzaiszkqwxwgps3ihwwlyrdb-python3.14-mypy-boto3-rds-1.42.46 \
  /nix/store/jh27d4fw2gmpr3s9ylb81zxnf789cb95-python3.14-mypy-boto3-rds-1.42.46-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zlc7250m91ad2f2hxym0cb7gfyg91whv-aws-sam-cli-1.153.1 \
  /nix/store/031q550fwm4z568wwxbkp91xpvya4gx7-aws-sam-cli-1.153.1-dist \
  /nix/store/4gn7fmlxlfqjw7y2lfsy96xqn3w2bsp4-python3.13-boto3-stubs-1.42.46 \
  /nix/store/87f5zi39176lb803ccs0r6rry244g8aw-python3.13-boto3-stubs-1.42.46-dist \
  /nix/store/dddwpf3wj1b4iahvi5wwav6mifyal8dx-python3.13-mypy-boto3-connect-1.42.46 \
  /nix/store/nyc578078sz9lspniwia38393b2dygka-python3.13-mypy-boto3-connect-1.42.46-dist \
  /nix/store/vbwqnbwn9jpbb1cjrvgz4f5n43wvp24j-python3.13-mypy-boto3-eks-1.42.46 \
  /nix/store/i43b6swiip9nvmdja8v0g5r9n0fjkcwr-python3.13-mypy-boto3-eks-1.42.46-dist \
  /nix/store/x423ppiyl024mdkd4c5l77z1ssrnc9vg-python3.13-mypy-boto3-kafka-1.42.46 \
  /nix/store/6pzf1fm1d2rl89bw7l24xh4pydmp3as9-python3.13-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/m0afi9v00z07k9jscd11mgw74j9l0pbf-python3.13-mypy-boto3-rds-1.42.46 \
  /nix/store/4s9br9dan8v6b6hhbdq0rd7y7wa1n5jv-python3.13-mypy-boto3-rds-1.42.46-dist \
  /nix/store/dzzczk2zak0hf6hrl7hq8ks5vg1sbfnv-python3.14-boto3-stubs-1.42.46 \
  /nix/store/g3inf99w1x44mmsh1jhvxj7h7absbr7h-python3.14-boto3-stubs-1.42.46-dist \
  /nix/store/5rgcm6n0w55mqccximccr1ma9k2y6f0y-python3.14-mypy-boto3-connect-1.42.46 \
  /nix/store/s35blc3n3gxg9x32xy7ck68i1gcjykpg-python3.14-mypy-boto3-connect-1.42.46-dist \
  /nix/store/xnqkvmw4zgjqiy5gcg5hd9xhc2dzj3k2-python3.14-mypy-boto3-eks-1.42.46 \
  /nix/store/bpf4rzfh9vw4zmhg78gyxnw7svsdqs2s-python3.14-mypy-boto3-eks-1.42.46-dist \
  /nix/store/1gbb2wwqsli8w0dyhasn7934lxai4nj7-python3.14-mypy-boto3-kafka-1.42.46 \
  /nix/store/mda7py4kz85dis90samp631sikvx5vpr-python3.14-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/j63gq9988mfrirzw8w86xq57w3d75vic-python3.14-mypy-boto3-rds-1.42.46 \
  /nix/store/habhr3sip3xgavkjcsd80y4ja4a4a062-python3.14-mypy-boto3-rds-1.42.46-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489449-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a6gd8gcdws4yndxyr0ka076iwgxy8qsc-aws-sam-cli-1.153.1 \
  /nix/store/dhhz75n141wisvsfzn71r0gjvn6xixv6-aws-sam-cli-1.153.1-dist \
  /nix/store/b90c4vw8q4g79yn4wfcwga7cfb5pbm7p-python3.13-boto3-stubs-1.42.46 \
  /nix/store/mbpq94dpzj1lg4bbj3sjmb7qmbkxnrmp-python3.13-boto3-stubs-1.42.46-dist \
  /nix/store/5mri2xbn1lr7qkshlm8wv1yni1icq0hp-python3.13-mypy-boto3-connect-1.42.46 \
  /nix/store/j5ir3i0dmcka9byskrsq42lrb41lj2kw-python3.13-mypy-boto3-connect-1.42.46-dist \
  /nix/store/lrhaabz076c25ffchn4mmwpba32kndns-python3.13-mypy-boto3-eks-1.42.46 \
  /nix/store/a9y57d3fvg7qa82pxssmhk0p77kvx75l-python3.13-mypy-boto3-eks-1.42.46-dist \
  /nix/store/0fpgzzaj9km052wh8j4g0sw8k1zj9cc0-python3.13-mypy-boto3-kafka-1.42.46 \
  /nix/store/cf0ahad41dawq2x8fz5nf0afvwr9v43q-python3.13-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/a1is9hzwlnyfzcvflrdjl6c254fa5b7w-python3.13-mypy-boto3-rds-1.42.46 \
  /nix/store/ifm3s1bap6qha0sq1hsvcj9hw8szp5g1-python3.13-mypy-boto3-rds-1.42.46-dist \
  /nix/store/sla9fvq88ld94js5akvcyp24nmidpv4h-python3.14-boto3-stubs-1.42.46 \
  /nix/store/yrpkpk7wgmqinl5xq73kk54zydzh7vzx-python3.14-boto3-stubs-1.42.46-dist \
  /nix/store/qr6qhk0r8900r2vkjnwngfqn9jdff9r2-python3.14-mypy-boto3-connect-1.42.46 \
  /nix/store/xah1w6yvkdf7fwi1qhy22i2wpnaim472-python3.14-mypy-boto3-connect-1.42.46-dist \
  /nix/store/gg526r0cfjb261rp7nb5cl5qwd2b7wwj-python3.14-mypy-boto3-eks-1.42.46 \
  /nix/store/6rxq5kg3dxh2gsacri7bypv2002fmk1d-python3.14-mypy-boto3-eks-1.42.46-dist \
  /nix/store/y1paqgibsyb4x4fqpsg8c18gb1lkz3za-python3.14-mypy-boto3-kafka-1.42.46 \
  /nix/store/lj1nimyb41m28cb4y29fkgai51vpllqq-python3.14-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/y0yc33wjxcn42zxx0ganf50b08ydi8v7-python3.14-mypy-boto3-rds-1.42.46 \
  /nix/store/h4mcvwy08d9hnr1s4xjx5v2i6bh0hpl2-python3.14-mypy-boto3-rds-1.42.46-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mv9v5fr5hnmm2ipg9a643am7gfki6mjv-aws-sam-cli-1.153.1 \
  /nix/store/wcjj4kmp7ljydrs2lwm9kgfx0g9gbnb8-aws-sam-cli-1.153.1-dist \
  /nix/store/fn73pxmvj8c9bbcslncq5bdz49vyk4hn-python3.13-boto3-stubs-1.42.46 \
  /nix/store/yhvbn8pdajzmn4f0asq4bqv1z666kxs7-python3.13-boto3-stubs-1.42.46-dist \
  /nix/store/y5c1ip5mzknjlflz3xb9fc0v39f65qbn-python3.13-mypy-boto3-connect-1.42.46 \
  /nix/store/ixrd7709qkk671dpj1sapgfd28hr3rgf-python3.13-mypy-boto3-connect-1.42.46-dist \
  /nix/store/bxbqzbafl4l3h4z64p5apc9mf4i8j300-python3.13-mypy-boto3-eks-1.42.46 \
  /nix/store/qc1hwqcn7m3jhf6skwqzyplqxhahxc52-python3.13-mypy-boto3-eks-1.42.46-dist \
  /nix/store/ay5igzlp41zibdfq939rjj39j6xwv62g-python3.13-mypy-boto3-kafka-1.42.46 \
  /nix/store/20qj7f96jfjdxac0n01a4cpym8r3fvaw-python3.13-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/7vsq713sks6vym3qhpm8pljnfhghqwh9-python3.13-mypy-boto3-rds-1.42.46 \
  /nix/store/3wqfp6nx6xizxl572kcl15pk9g4bm3vl-python3.13-mypy-boto3-rds-1.42.46-dist \
  /nix/store/p96h7m7320wd056dlhzw1yj0619lbqwv-python3.14-boto3-stubs-1.42.46 \
  /nix/store/hn52pgjz7vmfpf771a7vavrajw691bh7-python3.14-boto3-stubs-1.42.46-dist \
  /nix/store/i4myd9k49mdfd5wmsb1vrri9l2pfkw0z-python3.14-mypy-boto3-connect-1.42.46 \
  /nix/store/q28pqzss2yyl05qfqyg2dgkknjmw3xdy-python3.14-mypy-boto3-connect-1.42.46-dist \
  /nix/store/cpf9xydspp76v1fwisava86zglaiql3l-python3.14-mypy-boto3-eks-1.42.46 \
  /nix/store/qgsxmdcp88nlk95picr3n8fzzq9wznca-python3.14-mypy-boto3-eks-1.42.46-dist \
  /nix/store/0vr7zkcvavh1j2knkw1ja2ciixv8168c-python3.14-mypy-boto3-kafka-1.42.46 \
  /nix/store/z41gxq0ma79njwrfd9ni89p2jd9ivrqx-python3.14-mypy-boto3-kafka-1.42.46-dist \
  /nix/store/jlamy8xa4igix37qg1yxpq4vw5chcrcj-python3.14-mypy-boto3-rds-1.42.46 \
  /nix/store/z0fa95zz8b1kj0dh3m5k7rrdpj8lshy6-python3.14-mypy-boto3-rds-1.42.46-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-eks.dist
- python313Packages.mypy-boto3-kafka
- python313Packages.mypy-boto3-kafka.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-eks.dist
- python314Packages.mypy-boto3-kafka
- python314Packages.mypy-boto3-kafka.dist
- python314Packages.mypy-boto3-rds
- python314Packages.mypy-boto3-rds.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-eks.dist
- python313Packages.mypy-boto3-kafka
- python313Packages.mypy-boto3-kafka.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-eks.dist
- python314Packages.mypy-boto3-kafka
- python314Packages.mypy-boto3-kafka.dist
- python314Packages.mypy-boto3-rds
- python314Packages.mypy-boto3-rds.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-eks.dist
- python313Packages.mypy-boto3-kafka
- python313Packages.mypy-boto3-kafka.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-eks.dist
- python314Packages.mypy-boto3-kafka
- python314Packages.mypy-boto3-kafka.dist
- python314Packages.mypy-boto3-rds
- python314Packages.mypy-boto3-rds.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-eks.dist
- python313Packages.mypy-boto3-kafka
- python313Packages.mypy-boto3-kafka.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-eks
- python314Packages.mypy-boto3-eks.dist
- python314Packages.mypy-boto3-kafka
- python314Packages.mypy-boto3-kafka.dist
- python314Packages.mypy-boto3-rds
- python314Packages.mypy-boto3-rds.dist
