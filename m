From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 14.6.0 -> 15.0.0
Date: Sun, 29 Nov 2026 05:50:53 +0000
Message-ID: <594881.c7251494934@nixpkgs.nixlore.dev>
In-Reply-To: <594881@nixpkgs.nixlore.dev>
References: <594881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594881#issuecomment-7251494934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594881`
Commit: [`14d557a8e24d940d51ee13401c08b61372be0527`](https://github.com/NixOS/nixpkgs/commit/14d557a8e24d940d51ee13401c08b61372be0527) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14d557a8e24d940d51ee13401c08b61372be0527..pull/594881/head))
Merge: [`4e2f7a4df404e2a579881ecf4d495eced2ac31cd`](https://github.com/NixOS/nixpkgs/commit/4e2f7a4df404e2a579881ecf4d495eced2ac31cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229938448/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0d6vrj45h4lxvq4kqzn81xj2zkfngzrw-python3.14-molecule-26.8.0 \
  /nix/store/2h10nr83khgcvbqx9wjhzii51wyjji3r-python3.13-pyinfra-3.9.2 \
  /nix/store/rs7n3s7rh1xzv1rh9pnl2fjm6aqsgj2v-python3.14-dynaconf-3.2.13 \
  /nix/store/54k5a2kidmrzc4fxcny2bra15w38hmb6-python3.14-dynaconf-3.2.13-dist \
  /nix/store/ikfzcav4whzwcl7kybifzhb74zpvmccj-tft-cli-0.0.40-dist \
  /nix/store/kkldsclnf6w2gzvviyxdg6cli43hdfb0-python3.14-ansible-core-2.21.5 \
  /nix/store/x45g8p407vdc6apgskf16n58cgckana8-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/f6p3gs1vjj6z4az9qsf7irsqzgwx6sa9-ansible-navigator-26.11.1 \
  /nix/store/b74g4ys0w3f6sgn8yrsfyny9q5qh4j9n-python3.14-ansible-compat-26.11.0 \
  /nix/store/w9h5p0fxx6pl4vgcq1gxpgnxn203kqli-python3.14-molecule-26.8.0 \
  /nix/store/814j8hap3hqx9yn4ci7b90rgn1h2k0mn-ansible-navigator-26.11.1-dist \
  /nix/store/f0r8kf50ysbv16kvi0dlipp3bljyzcs8-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/ln143vczq3h4c2bdcwrfijqkxci0i4jz-python3.13-ansible-runner-2.4.3 \
  /nix/store/q428mgl16hwn6v037krvksjfzk7135z1-python3.14-ansible-vault-4.1.0 \
  /nix/store/01ixvj3fsjx5sq87k6hlbm44k87m0gnz-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/38g7c9lf8rw8dbm7rrijbhgqrpsyvgxn-python3.14-pyinfra-3.9.2-dist \
  /nix/store/qk6g67mghbrygqdms16kp64yq26mrbb5-python3.13-molecule-26.8.0 \
  /nix/store/ykqakz418k2wqinr11sy7566zmmrp6r6-python3.13-dynaconf-3.2.13-dist \
  /nix/store/319harjjj2hfkpfxrl9cwl22wwwsq9ir-ansible-lint-25.8.2-dist \
  /nix/store/vddcc82hkd9nar2b1568hw445dxp08b3-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/n4n6k5llazmjd9619k14yzinahxn9q1l-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/0v2pp5gn8c7yz9c56r1if3m111zdyznw-python3.13-pyinfra-3.9.2-dist \
  /nix/store/s24mz38ps46k9wh64s5kkd8cy7jnl9cj-bbot-3.1.0-dist \
  /nix/store/damr7gsvk4a8c8zki7wiivl6xzn990a5-python3.14-ansible-core-2.21.5 \
  /nix/store/hfq3zm7zq3bvxp3f1781jw1gi8mhrd1k-python3.14-molecule-26.8.0-dist \
  /nix/store/7mahi4py6ycl2dv3nmzp1fszpjkfa2jw-python3.14-ansible-15.0.0 \
  /nix/store/plply4fi8a6lrfp2m8wixssw3bp0y1ig-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/bmplikkc4ak2dm2qgdlk22wgkjk5kxhd-python3.13-ansible-core-2.21.5-dist \
  /nix/store/ik0qq2h427jpafczw83wpc3k8r16kn17-ansible-doctor-8.4.4-dist \
  /nix/store/0aw2ys3smdv5d3dgk95crmaarawl93fg-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/85wzrvc16pi2a08jhq9h2psbfaj34svh-python3.13-dynaconf-3.2.13 \
  /nix/store/ad9wd2ww12y43wd9cy0zv8kfxa5f394z-python3.14-ansible-runner-2.4.3 \
  /nix/store/4npj4781l112xp3i9wy6in2da5cavfq2-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/vmcasqz44s8j9yxc0pfa7f3q8h71ixa8-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/lnnv3wvryhd9m52qh55qybzj3c4zk9qn-python3.14-molecule-26.8.0-dist \
  /nix/store/hjbb0y4y2rmkclsan1rrqfgq4ji7vq9b-python3.13-ansible-core-2.21.5 \
  /nix/store/sa3nqb6n3wyxhfj5awhy2ixa2lmphi57-python3.13-ansible-15.0.0-dist \
  /nix/store/kc1gp9981d8bbdqcyh3ky53nz4v8x6qr-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/dri4blcqjr89aajj6fxbcbsnyxa8v8hw-ansible-lint-25.8.2 \
  /nix/store/4kk9ywxwc4g50zy3msl265chzxx1nqaq-python3.13-molecule-26.8.0-dist \
  /nix/store/cwzcia5pyafkykaxw2v6y8i7p8hjy4ak-python3.13-ansible-compat-26.11.0 \
  /nix/store/xsq2hpy06igmcchy1iinvk83gprgpgjm-tft-cli-0.0.40 \
  /nix/store/2r75y4dqn3d4lg9pznib7m268hki550i-ansible-doctor-8.4.4 \
  /nix/store/h7d61xycjh2nkbby6ykcbjn12fwn6nli-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/60v8j90jjfb01qzcr72w5il0h5jdrj3d-python3.13-ansible-vault-4.1.0 \
  /nix/store/d9fh5vniz2zic56hc7gsxwk9zrq53mpq-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/smlj6myqs2ljvp054rxz879i6zyb21cg-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/7ypplnmf1ka1zczqq9wbb60ggfq4s68p-python3.14-ansible-core-2.21.5-dist \
  /nix/store/898f7k4mp86wwhw07fm3bv8vvrxdgjqv-python3.14-pyinfra-3.9.2 \
  /nix/store/i4gzwfpfwqswg985jdmzc2r0xk6gavj4-bbot-3.1.0 \
  /nix/store/fq0xjga7s5gq9ivc6g0lpqkikmwvnab6-python3.13-pytest-ansible-26.6.0 \
  /nix/store/asf5vg2l0pkz88pdkrxf3d699rqiccyh-python3.14-pytest-ansible-26.6.0 \
  /nix/store/kxm7w5g995sdznwl0irch0i1xx6kskqm-python3.14-ansible-core-2.21.5-dist \
  /nix/store/bxqji37gnd54fis3q9qdbalnv0b3k612-python3.13-ansible-kernel-1.0.0 \
  /nix/store/3j3sjnd8m3xbi61y17pj5vxvbvzfk40c-python3.14-ansible-15.0.0-dist \
  /nix/store/ppjzbgz91jif63gkzkhxg1z4i3rr7qck-python3.14-pyinfra-3.9.2 \
  /nix/store/y3ypkpsp00fiz0cadw4kgg5hgd09ifnv-python3.13-ansible-15.0.0 \
  /nix/store/hwrwix9w9yc333vsyjsxn59kb84ql58b-python3.14-pyinfra-3.9.2-dist \
  /nix/store/mwax9d2gy6908jxh86b48657grvwj1rr-python3.14-ansible-kernel-1.0.0 \
  /nix/store/8dlhwaddlywyj3124wnmpp1s33p0impk-python3.13-ansible-vault-4.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0w5qsa9yh9zj55kx3anv3s59y9qxhjxi-python3.14-molecule-26.8.0 \
  /nix/store/nxlm8x0yq5qqlda3bkqkng189ial2q8g-python3.14-ansible-compat-26.11.0 \
  /nix/store/szmn180q3wdwwj0519zd0mn73y7bj66f-python3.14-ansible-core-2.21.5 \
  /nix/store/zlh2hz5za16lgygx33vxj35djc0lgp16-python3.13-ansible-kernel-1.0.0 \
  /nix/store/zmvajmx8r57xnl7pg00zq3lrjr8i7gyf-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/wh2f074zs0nrplvpdm34nsm4045ckw27-ansible-navigator-26.11.1-dist \
  /nix/store/0flybx4vaj85d9p66jy5k9njkjpn5xil-python3.14-ansible-core-2.21.5-dist \
  /nix/store/k270xfa1y0fsar0hkd6ma1qppz5l8ky5-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/2mf9f48f703fp86jb255j3k4rg8wq09w-python3.13-ansible-runner-2.4.3 \
  /nix/store/pfzizbc7mxcakcyk8hz02q2lsai7vmk3-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/z79jzmhs86sxmh4d3ky1p1rh8br2nvzl-tft-cli-0.0.40-dist \
  /nix/store/v5aa9pnhc5bq0kywxim0rlahamq4gbma-python3.13-ansible-15.0.0 \
  /nix/store/by5wi9ma53bkyzyy4767rf5y0dmy1bnk-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/j9dzb5mm8rb7wk2px7k6j8h1wi88637j-python3.13-ansible-core-2.21.5-dist \
  /nix/store/n122xxg9l0l7wc02vj1s8q7xixjhcgjy-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/8qn0cb9g44h6nlaq8jd1lx97q3z96vhl-python3.14-ansible-core-2.21.5 \
  /nix/store/sq70w6p0bifrqwj7srrg2jamwpm89ai1-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/r6zzb8kfysbjv3nvv9j1jb3587cr7bds-python3.14-ansible-core-2.21.5-dist \
  /nix/store/15jahmhhk66waznkkyjcv09sy7zwxcb0-ansible-doctor-8.4.4 \
  /nix/store/crc7515k1qfivkxi1ccrw6pb3ypqrj4k-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/b6al54rikdm2w77x6vrph9l5sgfzdnx8-python3.14-molecule-26.8.0-dist \
  /nix/store/bw4jh9j8fvmqaxc9ji47fwwmhrndd9r0-python3.13-ansible-vault-4.1.0 \
  /nix/store/w9j2743461wzgv3hn5r3d1j09y5bqlqx-ansible-navigator-26.11.1 \
  /nix/store/zd9a4m7517jawfx3qd97wdxs99v5afci-python3.13-ansible-15.0.0-dist \
  /nix/store/b9110f02i17b17b3mh7rbqzv68apdqd2-python3.13-pytest-ansible-26.6.0 \
  /nix/store/igq8yc5x7cz1a1r7s787m27jvalh7jir-python3.13-ansible-core-2.21.5 \
  /nix/store/6g379v6glxp3r0nfd0z3b97898n97nrj-ansible-doctor-8.4.4-dist \
  /nix/store/m5ndcbixb158qpwbfsd77qm29wzrf5vh-python3.13-dynaconf-3.2.13 \
  /nix/store/qfg7gp4rqb969vnk4hqsl217yg69yq2p-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/rkanyyv5qsrsdlg682428rfjzdn5k96l-python3.14-ansible-vault-4.1.0 \
  /nix/store/di32midg9a83w8q1zlxh14wp3vcnf6x9-ansible-lint-25.8.2-dist \
  /nix/store/p7v56m9j4zirhrccrbwfpc7w7a2g13xz-python3.13-dynaconf-3.2.13-dist \
  /nix/store/ji4sxk2qv5jc4s94m53vkza17p8mncgn-python3.14-ansible-15.0.0 \
  /nix/store/6l74wrqlj2zsx36dmhbxph7sl7g063c7-python3.14-pyinfra-3.9.2 \
  /nix/store/s88fnp8hrw65kqk836zqaw78hx6p2hj5-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/6phzsrn9y3ycpdf2lmn7c1z5ib0kqq9z-python3.14-pyinfra-3.9.2-dist \
  /nix/store/5mi840hqbnrg49l7nh5lpv4j6syci3qd-python3.13-molecule-26.8.0-dist \
  /nix/store/x2lpvmxg8g4mjmsndhfr96xjlfwj4n0n-python3.14-ansible-runner-2.4.3 \
  /nix/store/rcfjmcrfbq553d3f4z3x0d3qbccv6l8p-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/nrlj282472ddh5sv6k2hjwhc41wdbr3d-ansible-lint-25.8.2 \
  /nix/store/98swivzm6fab7mxakr318d1hzigbg3b3-python3.14-dynaconf-3.2.13 \
  /nix/store/82qzrh71ar794zr3difkvpmhwvi38f73-tft-cli-0.0.40 \
  /nix/store/77f4kckdb8q330zf99hl41py8ip1hmd1-python3.14-ansible-15.0.0-dist \
  /nix/store/9546mbzrg1n2df279390fmihdpkzs2gz-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/mi1gm2gp3c6k877y0lvy29cjv6fqgchz-python3.14-pyinfra-3.9.2 \
  /nix/store/qyqiydprymj5val71kjsvvd229p0m0mq-python3.13-ansible-compat-26.11.0 \
  /nix/store/b7p0h9rb8ajny1p80j3wq56xd6fwy5np-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/kdgadf3sdcd6cj0mi91s5kbn5cq3pqki-python3.14-dynaconf-3.2.13-dist \
  /nix/store/j4r6g4pnvdk26lazkzaz891dxky8zyqj-bbot-3.1.0-dist \
  /nix/store/m1pn0kl663jgv3jdgj7bn9rbqyslcldx-python3.14-pyinfra-3.9.2-dist \
  /nix/store/xzkffys8sybybdshmjq1q1n4x5za79ai-python3.14-ansible-kernel-1.0.0 \
  /nix/store/rj4ndi0sc09d71p9jspkif905bcd3bdk-python3.13-pyinfra-3.9.2 \
  /nix/store/h26bvbrlx53mvzh00yis77zva3vcr82a-bbot-3.1.0 \
  /nix/store/85jrsfxh0623zbqsm76l4mvqwshvyrjh-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/s0r4s0dgm29r7c2v2ib0hkj4386nydw5-python3.13-molecule-26.8.0 \
  /nix/store/jhn9paky4zp32awlsa4azw6xrny27qb3-python3.13-pyinfra-3.9.2-dist \
  /nix/store/yhgfbs3wchqld8z70pavjcxpigdy95zh-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/j9m61my9mdrgxih3vq2nby86d4byay9r-python3.14-molecule-26.8.0-dist \
  /nix/store/yi5nk6hf6bmpna1bsfrs11ib4l1hp0dh-python3.14-molecule-26.8.0 \
  /nix/store/fkhqaddl5a7rs8pxylq4xdsdw51crn57-python3.14-pytest-ansible-26.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yik5gci16yv34akrhyzgsm4hrn0f7b78-python3.14-molecule-26.8.0 \
  /nix/store/h6xzx3ra03sc6d7jd5qvz9kk3b8mwk7d-tft-cli-0.0.40 \
  /nix/store/9i16kcsq1w2vqfsr0qfnmbnaxj2lcw2c-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/6dcv8aimcsdddf4in4grqqmdxsfc6ymf-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/pb3f2iszr2nhwf8h9szf0z185qhzr0c7-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/b0f7qc4ixjrzdgnihj0acc10hjvn8fcb-python3.13-pyinfra-3.9.2 \
  /nix/store/rr68yfsdlw07j3j5mhfjfh2gsir0xdn6-python3.14-ansible-15.0.0-dist \
  /nix/store/0ps87w6vbxqkqz7cmzlgbrxk17d28vf5-python3.14-ansible-core-2.21.5 \
  /nix/store/pzqd1vy6gshiynmgzg1zm7644lx7cms7-python3.14-dynaconf-3.2.13-dist \
  /nix/store/yjxhsz68ymfcmf7v5nxlfamradz441am-python3.13-dynaconf-3.2.13-dist \
  /nix/store/wxs7j1r89d7ajviddh6pkmxvks0r14w7-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/xmsdx862xbx2xj8zgmkn1b3r6cs5bna5-ansible-lint-25.8.2 \
  /nix/store/a7ian24fdna3wv576hnj087jlz5z3vpz-python3.13-ansible-kernel-1.0.0 \
  /nix/store/p72swdrgc1qkkk0g1nw1r6fx3n900v1k-python3.14-molecule-26.8.0-dist \
  /nix/store/dkpyzxhfxjxv9cgdnh4q48pm54d1lnj9-python3.14-pyinfra-3.9.2 \
  /nix/store/z5a5mvirczx12x1k6fvvgzwp23dps5qh-python3.13-ansible-runner-2.4.3 \
  /nix/store/57jdi585wlb33j0nbn9c9g9fkc7i4gk7-python3.14-pyinfra-3.9.2-dist \
  /nix/store/7gqhgxv5crdxfb2zh6dfj3amjxlav4qw-python3.14-dynaconf-3.2.13 \
  /nix/store/riphjqii87jf5aiczdx8wchc9pm43x1w-python3.14-ansible-runner-2.4.3 \
  /nix/store/ks9yr5x7zza5fvb0kmd1w1yf75h1knxx-python3.14-molecule-26.8.0-dist \
  /nix/store/d1ral72lrqi8h1vish94sy63lwm6v7ah-python3.14-pyinfra-3.9.2 \
  /nix/store/a8kmrxhmqv21j7a5rxj8vrjzj5mmhqpn-python3.13-molecule-26.8.0-dist \
  /nix/store/gq0zhfq7p9qli0df0k4ivvlya4gvnxrz-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/aqv04px5rcndgn332hhdkb3969dy5wc6-python3.14-ansible-kernel-1.0.0 \
  /nix/store/4qw3b898l73lll9g9shrwdnfgpld2jj4-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/c4i8rzpi0zhl5k5kppshx7pcbw8nrhd2-ansible-navigator-26.11.1 \
  /nix/store/bhqvc4fyag1z2xcsal9v85lbf4p8i4ax-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/1hjf16j48xygy7903p3bfv62as1qb090-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/3f4r5ik57yg4p8k2lxjzy1qkbv4cgz1j-python3.13-pyinfra-3.9.2-dist \
  /nix/store/hg2l5ryj4ky944cijwqnzr7n1xbpl9bd-bbot-3.1.0-dist \
  /nix/store/imivqv1bv25k4wmh3rl7wfk8p0i2w6sq-tft-cli-0.0.40-dist \
  /nix/store/blbjfq39085dw3fm3izps8qdh0vlrz5r-python3.13-ansible-core-2.21.5-dist \
  /nix/store/phz7g0dz9h7jwipys4r4hdan23ppd9hl-python3.14-molecule-26.8.0 \
  /nix/store/fwpi4nzzc9dvp875zxchc2i32x59lnsd-python3.14-ansible-vault-4.1.0 \
  /nix/store/6z0iwz2kqapyji2bfihgfjvamzg92h6l-python3.13-ansible-vault-4.1.0 \
  /nix/store/345pxp4wmc74zx6mil3blyma91kn1rwd-python3.13-molecule-26.8.0 \
  /nix/store/2mkr9x4w0lqx3pb1gplziv01jn6hm96j-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/6x3g8dsn9wfmzlhdm5z12zcsj3jfci3v-ansible-doctor-8.4.4 \
  /nix/store/2jlp92jgclp1prd5sh2xb7c0791nr4sq-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/im9bwq2izrj8wgkigr167cps3jrhw8ib-python3.14-pyinfra-3.9.2-dist \
  /nix/store/77ca8j9i1shq61yzd8db4575vzxpfmxi-python3.13-ansible-15.0.0 \
  /nix/store/c43qqjnp2bfg54ig4vmdqd9h9xrh026y-python3.13-ansible-compat-26.11.0 \
  /nix/store/yd6f7jx3rv24dggsxjimbcgfq5j92wbp-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/k0m3qcafg3m9g272im0fnpf3x2qa4r9d-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/zwk4n0jqcj26lcdvkgy2gjpqxfvpianf-python3.13-ansible-15.0.0-dist \
  /nix/store/izdpljq89474f6i89xpnywbsz4vyl8cw-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/2swxmv5h8lw8ya04gqjkapgqsgidvykz-ansible-lint-25.8.2-dist \
  /nix/store/4jqzq7ap1biq6q98r76pf769k883363i-python3.14-ansible-compat-26.11.0 \
  /nix/store/ymfyn5044l8ygvfh95dxz3yn79vh6qx3-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/i15a42n2ixp6y6yjr1pjnyxclv433iw8-ansible-navigator-26.11.1-dist \
  /nix/store/m1iqzm2fnsbhgpn30w1y8727rpg1n6gz-python3.14-ansible-core-2.21.5 \
  /nix/store/j63v3ix5pbvk4pykizz1f9hjzlwg9brb-python3.13-ansible-core-2.21.5 \
  /nix/store/87krngqcmy34x2940xp8i2wxfcd85hzj-python3.13-pytest-ansible-26.6.0 \
  /nix/store/1bwanb1xywaj5bzj7n4jjxzbarxwpcwb-bbot-3.1.0 \
  /nix/store/mf35yrsl7r1xzqvdq6iavi50nfjayi25-python3.14-ansible-core-2.21.5-dist \
  /nix/store/s0rx8b6w97z67b012xxh54d3jljnf6zi-ansible-doctor-8.4.4-dist \
  /nix/store/44x8cdxbxp7fd0msv1ydsvs9xphs721g-python3.14-pytest-ansible-26.6.0 \
  /nix/store/c9rvzh00dj6an3zvz5mx8wgh47s1hry7-python3.13-dynaconf-3.2.13 \
  /nix/store/95aa4w61vbj6xlqcwkr0bvzxjgdwbpx4-python3.14-ansible-core-2.21.5-dist \
  /nix/store/dz0k529vn3v25qz7mrwljvz17wqixymb-python3.14-ansible-15.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- scap-security-guide

  :white_check_mark: 30 packages built:

- ansible
- ansible-doctor
- ansible-lint
- molecule
- pyinfra
- ansible-navigator
- bbot
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-core
- python313Packages.molecule
- python313Packages.dynaconf
- python313Packages.pytest-ansible
- python313Packages.pyinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pytest-testinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python313Packages.ansible-kernel
- tft-cli
- python314Packages.ansible-kernel

---
### `aarch64-linux`

  :x: 1 package failed to build:

- scap-security-guide

  :white_check_mark: 30 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- ansible-navigator
- bbot
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-vault
- python313Packages.ansible-runner
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.dynaconf
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ansible-kernel
- tft-cli
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 30 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- bbot
- molecule
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- tft-cli
