From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 14.4.0 -> 14.6.0
Date: Fri, 06 Nov 2026 05:41:50 +0000
Message-ID: <573447.c6677903172@nixpkgs.nixlore.dev>
In-Reply-To: <573447@nixpkgs.nixlore.dev>
References: <573447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573447#issuecomment-6677903172
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 573447`
Commit: [`022924bc2f41d549db0f9c1dcc1ba991f04899f7`](https://github.com/NixOS/nixpkgs/commit/022924bc2f41d549db0f9c1dcc1ba991f04899f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/022924bc2f41d549db0f9c1dcc1ba991f04899f7..pull/573447/head))
Merge: [`bfcc55375df810cd51f0a2ab5236f3d1fc5fec6b`](https://github.com/NixOS/nixpkgs/commit/bfcc55375df810cd51f0a2ab5236f3d1fc5fec6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42167362571/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cy64gk445r98krjvjc7fmqrj6q1vrx9-python3.14-ansible-core-2.21.5 \
  /nix/store/b40131ni5yx0q7sn8zf07yw0s7hvd520-python3.14-molecule-26.8.0-dist \
  /nix/store/kdbpih1a52ia8d5jsryvaiakjf8r4zg4-python3.14-ansible-kernel-1.0.0 \
  /nix/store/mndp3rpq2c1jrxyk0jknllk26r8ym8kp-python3.13-pyinfra-3.9.2-dist \
  /nix/store/j9m7xch8c52f59ymird0sb0fxzfvaza8-python3.14-ansible-core-2.21.5-dist \
  /nix/store/nfzkjnj82hr73p0fximfmbxmy4rmxqnr-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/x2gkhbqh1zg6idvl9jcwfgx9ys81vhg9-python3.14-pyinfra-3.9.2-dist \
  /nix/store/rw2lgqvym0qcaw97k4i08hp3h9myxn3j-bbot-3.0.2 \
  /nix/store/zy10p3hq0s6v96six35pnjppgs0ns10h-python3.14-molecule-26.8.0 \
  /nix/store/7a5zka715y7xv1gssrmz5s0m0vgb9q3s-python3.13-molecule-26.8.0 \
  /nix/store/sz6fwymm9snwqjjf9rxqv6r7qg04c8a6-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/b894637543lsvskh5mdmmxm3l2sqs3qi-python3.14-ansible-14.6.0 \
  /nix/store/1jyp8xpwpqd2izv6dj6dh44g43avr6r9-python3.13-molecule-26.8.0-dist \
  /nix/store/nbn5d9qh05bwi8vxbijk0jqfq8q7br54-ansible-navigator-26.10.0 \
  /nix/store/pak7wv7q2lsnn8fpqpzp1zdk1b9xyml6-python3.14-ansible-runner-2.4.3 \
  /nix/store/l999blh17zkrbz7jjgjydqdcgm6k410y-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/fgnlbyr2pav8z7466qnhpsw70jx3gk0z-python3.14-molecule-26.8.0-dist \
  /nix/store/njxq859z6fygnw8h2ay8h9nvlg642hwk-ansible-lint-25.8.2 \
  /nix/store/24q1d778kawjp41qspn5r37hfzd3d0p3-python3.14-molecule-26.8.0 \
  /nix/store/4xifijk5gmycf3vi62mqly9r27l3j6g4-python3.14-dynaconf-3.2.13-dist \
  /nix/store/5lhx0y7ns7s44ka9sx1cgh9lhs7c3spd-python3.14-ansible-core-2.21.5-dist \
  /nix/store/fdl2cf9sqcqvw8vz4bspxgg68zykiqjm-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/pfsdcsv97apdfpnqacpjv2cfjai9x9jk-python3.13-ansible-runner-2.4.3 \
  /nix/store/zjnqhjgrj31xvkx4sk8fjfqp58fh9zr5-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/a09s7d91sn2dq9z5560rvgg29xkizj08-python3.13-ansible-14.6.0-dist \
  /nix/store/kaki99z5si1q870szcj32mzi35j2ywlv-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/2zgz104va8nc0xmjz01r1nhcrh62lfkl-python3.13-ansible-vault-4.1.0 \
  /nix/store/zph6asvk8p762ppavxgih82vhl762hyr-python3.13-ansible-kernel-1.0.0 \
  /nix/store/80ky3ivw4c91n9y13rpy795w4hj15cll-python3.14-pyinfra-3.9.2 \
  /nix/store/cisc07di6bhq9jx90c49f2cfxad9b7g3-ansible-doctor-8.4.3 \
  /nix/store/j6gm6yz2ig86pc70pzqmvn9p1m912gfk-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/0rq4qv0yp3y9fvn05bx44fpxqs08w76c-python3.14-pyinfra-3.9.2-dist \
  /nix/store/lh67fm1wmz1irp7x7iy9ifbdqb932cm0-python3.14-pytest-ansible-26.6.0 \
  /nix/store/n5mlvrihl27ckb3vy3wfmxbl0r8hpdvr-python3.13-pyinfra-3.9.2 \
  /nix/store/js1f2ggpipfr7zrsb2qpfqnv8k7njzgx-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/9a2wccjx53y6rsc519vadg8js9dxazv6-ansible-doctor-8.4.3-dist \
  /nix/store/bkcga59dxgsdq9f1bjkwkjbchwycnzpw-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/jvb5l647lz9ap73mmb081dv3w38j2g7f-python3.13-dynaconf-3.2.13 \
  /nix/store/msvd075kk6kz4i3adp9bxc005m0mccbw-python3.14-ansible-compat-26.10.0 \
  /nix/store/kg1cgi42y4556vms895dvcrs9wrql38b-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/zz25njx08v6jy3khgic8la3hcq88ml5w-python3.14-ansible-14.6.0-dist \
  /nix/store/sl94njk06r20111i9x3c6c1s69gg7bhp-tft-cli-0.0.38-dist \
  /nix/store/nn1ldrkmpkj4vjx7n6p8ixi59fksad9a-python3.13-ansible-core-2.21.5-dist \
  /nix/store/96x6nazwzskqf7mm0f77rafxyh2cbgsv-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/inhfz0bwc23mb3whayhgws6bspxcwh8g-ansible-lint-25.8.2-dist \
  /nix/store/ajndjzwjmhh0jqrzr7liq6aha065vcla-python3.13-ansible-14.6.0 \
  /nix/store/ymw4i3s9y3yvfsmkbjpsl3wznd4nwx77-python3.13-ansible-compat-26.10.0 \
  /nix/store/l60ygi8h8g55kwpqfmpzci4wrzny3mwn-python3.13-dynaconf-3.2.13-dist \
  /nix/store/vi84nl235hkg0539wnx0qc3z3vz8xyj1-python3.14-pyinfra-3.9.2 \
  /nix/store/74g522hjlnc1s5z2ips1mvbqlkxqwv8h-python3.14-ansible-vault-4.1.0 \
  /nix/store/8054mxvqxkn0b07rlbyhb03rvcg90ywj-python3.13-ansible-core-2.21.5 \
  /nix/store/861hxb24vs7v08r493ba9acgisj0013a-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/llakhv8i5f782lja44w0sxi3ng8wklrl-scap-security-guide-0.1.82 \
  /nix/store/0v4x2raj5a697i2ld2zv4iszgl8wh429-python3.13-pytest-ansible-26.6.0 \
  /nix/store/1lm2p7pghvc2z9vphmizav304wn9avfz-bbot-3.0.2-dist \
  /nix/store/2ww5knpkfpgbhf999qh9s2800q0hgxln-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/0sxiw04a3xpq27xy65yhxn1f1ggyicfl-python3.14-ansible-core-2.21.5 \
  /nix/store/j95g45wf8aca8n0bzi7yygal6c5bsca2-python3.14-dynaconf-3.2.13 \
  /nix/store/lwsrdbchyl5r6f4ba4qakk0yk9cb93qn-ansible-navigator-26.10.0-dist \
  /nix/store/xjdfp60hnjv2vp3hqx2k979fqbbdkmpy-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/pxndvlfr2g1fsvm8b4szqf0c3dv4kk4y-tft-cli-0.0.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7pcfhpqrp03qf64iwf2g1x5wyk4940xg-python3.13-pytest-ansible-26.6.0 \
  /nix/store/yjj2q5v0pdxm1fdvxgynq4ynqz973nzi-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/7hlg0447i5yb09jjfjlc0g5lbv3dxxp4-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/6idqm1gnd3ly1m37cnx60d8v07z4bpvw-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/g1jmrl0l04v45pbc3x5mbkpj5q20syal-tft-cli-0.0.38 \
  /nix/store/bx3an7axsiyrashym8s8sayhpl0mz048-python3.14-ansible-core-2.21.5 \
  /nix/store/4286ih8r78dh141yjrkfrx6750m7ghd0-python3.13-dynaconf-3.2.13-dist \
  /nix/store/zmw311khj4wpifn0z0rrq0a7kl91am38-bbot-3.0.2-dist \
  /nix/store/a2s8xpchivdj62lqc9g5znhxnnkilpl9-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/h28jn4mgzjyif1ccm0xa46lxcc4jvjlb-python3.13-ansible-14.6.0 \
  /nix/store/xy6lz247zxdglmvljldk5gqnla3hmh5l-python3.14-ansible-core-2.21.5-dist \
  /nix/store/vpq88szkxsp6zhi886zxm3gsxz8x0dhg-ansible-doctor-8.4.3-dist \
  /nix/store/m36m4pfhrfijhf2s7z8fwb0zl2fjn1dr-python3.13-ansible-kernel-1.0.0 \
  /nix/store/hlvq4zfmdads1vgzr9xq8mffvxlyhjxf-python3.13-molecule-26.8.0-dist \
  /nix/store/6714vllsl4xwz2mj5k6pwgjbl0x4wix0-python3.14-molecule-26.8.0 \
  /nix/store/xa9mvz5hgv2kgnq6rlzrwg055h320vz0-python3.14-ansible-compat-26.10.0 \
  /nix/store/040lfpwqnn217m0rjqpvl1457n91nmja-python3.14-pyinfra-3.9.2 \
  /nix/store/ryarvck427wj9ia6xqcg52q9wq668ksl-python3.14-ansible-core-2.21.5 \
  /nix/store/shyfkgw6kl8jbb8i6rl22znvmw6dmbjh-ansible-navigator-26.10.0-dist \
  /nix/store/zrk6hmqdpzhrg41h9ffpd0jrlgavvpfv-python3.14-molecule-26.8.0-dist \
  /nix/store/s02n51sg20cfnrb1nr0zylaz7qfsjl7y-ansible-doctor-8.4.3 \
  /nix/store/yiwa77k37pz0971md1cciv02mlm6pi8a-python3.13-molecule-26.8.0 \
  /nix/store/ylscnws4pki4bh410jc8y10b15sfdm7l-ansible-lint-25.8.2-dist \
  /nix/store/6r6f0hw6jg7wwz6mmczgl4z0qbjdwrsd-python3.14-ansible-14.6.0-dist \
  /nix/store/l8diy2l8cmg47caby9vn35svq7s1x652-python3.14-ansible-core-2.21.5-dist \
  /nix/store/7bablng34xhdlhf502mfd6s7f0gfrjjs-python3.13-pyinfra-3.9.2 \
  /nix/store/1d1l3w7pf8lnacnp1kb70brhlyvmp1b5-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/h1lny80lm10nvmgiwgpmvk47h6zr57i4-tft-cli-0.0.38-dist \
  /nix/store/8q884diqjjwq3scyq9fwiw5qx503kzii-bbot-3.0.2 \
  /nix/store/k95vmyl3abkxk15n6bm15dr1bz93bmhg-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/gp7jrx2f1lnc8k5ilbk3917bdrc7rrv0-python3.14-ansible-14.6.0 \
  /nix/store/dypwcg4bjm7sl3yi5ddx2s04mhgq5acy-python3.14-ansible-kernel-1.0.0 \
  /nix/store/kmm5ans6xi749jpw8birclrl5313zihc-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/zn96j7zjdiwqshjvj2dq6ykcbcs86gpr-python3.14-dynaconf-3.2.13 \
  /nix/store/0dddign7flj0wcggjb096ldwnw33kcf2-python3.13-ansible-vault-4.1.0 \
  /nix/store/m4qzysvv15l1d6znkf67664yjcar1kmc-ansible-lint-25.8.2 \
  /nix/store/dmg1ifpb9z0qm67pm9bg04mpvcf3x04k-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/qbmxlsznyvnj7x764dzfb9qiqd167anf-python3.13-dynaconf-3.2.13 \
  /nix/store/31pdzf09fn27cpglxb17h1ql780gakfk-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/z6xq0p564np195ba5g9dslyx0fhkijx0-python3.14-ansible-vault-4.1.0 \
  /nix/store/vdz0gv78zgxzb94pbp00ak3xcg24iz6l-python3.14-ansible-runner-2.4.3 \
  /nix/store/k8qp1rv3bgiqafag6s95y9f9kywlp76g-python3.14-pytest-ansible-26.6.0 \
  /nix/store/mss4bi17b74k4xyj49wf2rgzns5f79rj-python3.13-ansible-compat-26.10.0 \
  /nix/store/jcalxm6p7vhc45yr600s745sd8mmfpab-scap-security-guide-0.1.82 \
  /nix/store/bjn7n0jiyk8x2swah3x6n3wb1nw9pblj-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/dal4za46a7swflspdpa0mknqiyp60m74-python3.14-pyinfra-3.9.2-dist \
  /nix/store/rgviqz59ig9a5slg7599gdhzsc3vv4lk-python3.14-molecule-26.8.0 \
  /nix/store/kvlwhm0917k7ssz1fjmf10lmqwwqjdni-ansible-navigator-26.10.0 \
  /nix/store/pkk1i83y2924rdrhrxvfrpxwvxwpi15c-python3.13-pyinfra-3.9.2-dist \
  /nix/store/27h4havvxfsr5wbhx5dxv17j99bdj7ki-python3.14-dynaconf-3.2.13-dist \
  /nix/store/wp939966iksizvvvwb39hjss3vdxak8d-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/ky28lf8ka40s4k1n8mz0g7vag5h7cwgl-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/wj8fqwrdbp3rrjk8jf9ss51hg0h0hj7j-python3.14-molecule-26.8.0-dist \
  /nix/store/l123pknghj8xd060v5r1lj5mpiqwcyqq-python3.14-pyinfra-3.9.2-dist \
  /nix/store/hgf34cqilh5r4fix2283arfarr4wc8ih-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/b7i2wb0j58rbjixn3qjqi9ljvgps1ild-python3.13-ansible-core-2.21.5-dist \
  /nix/store/lpn7n9gvwbzhsy198d40rsv36fkpfxaz-python3.13-ansible-core-2.21.5 \
  /nix/store/gfdhzjxqcx7b3ddk57n5fkfif20lkxy5-python3.13-ansible-runner-2.4.3 \
  /nix/store/y1dfanw7bw6zrgq6mi35jyakssvkvj41-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/a9ddh07q81gv2x8glljsjdw25jwrpapj-python3.14-pyinfra-3.9.2 \
  /nix/store/mvhwpy46hbzgi27w0r1fkakk4887j1qy-python3.13-ansible-14.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv6yvidgka0mjpm6zcpjpra0vh3lr2h8-python3.14-molecule-26.8.0 \
  /nix/store/63nba4h76j42wki1vv4v4rjdsawf7cdk-tft-cli-0.0.38 \
  /nix/store/b6y8vq519bfi94509npvxizws11wkcdg-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/bc28kiz7aj83rfxfw0vn57phv64bjd86-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/0h2y1yq090girb4nsd5px7kds40h6x3n-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/bgx2s3psvl636y9qbc9mznna7zkyk9wa-python3.13-pyinfra-3.9.2 \
  /nix/store/386v0cvmbjgq62fi4y52j0akf16p08dk-python3.14-ansible-14.6.0-dist \
  /nix/store/jl1jxn49wvbyhfhm3ggcj8fg6p4dc27b-python3.14-ansible-core-2.21.5 \
  /nix/store/nvsx8mq3l70njh4nbnxvp13sycs9lv70-python3.14-dynaconf-3.2.13-dist \
  /nix/store/h7rba6anc4kcdhq4pp4mxrw0di0kda6p-python3.13-dynaconf-3.2.13-dist \
  /nix/store/n00ky1gymx1ihl5ksha71958ad854i6q-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/v3hzwn3wsh4mxcxxw7n5v69y2jj9q9lx-ansible-lint-25.8.2 \
  /nix/store/xcvz1mc4igny1f4s9l17qv630xry9wpf-python3.13-ansible-kernel-1.0.0 \
  /nix/store/211g44x1s54hgfi4yx4qg0302z0051yn-python3.14-molecule-26.8.0-dist \
  /nix/store/1h1qw0pbyb79fa6p3yj7m13av1y4ww25-python3.14-pyinfra-3.9.2 \
  /nix/store/c1bal82ayiijh5zpnqcjz5bgk0cf8djb-python3.13-ansible-runner-2.4.3 \
  /nix/store/f8j6hh6np364175spaghbxqssxrwfjn7-python3.14-pyinfra-3.9.2-dist \
  /nix/store/qjpf5vlyqb6m9m4qva6s5m06cgcvv00n-python3.14-dynaconf-3.2.13 \
  /nix/store/3ksda6nqmlwc31rkchkda6vc1mpcfgw5-python3.14-ansible-runner-2.4.3 \
  /nix/store/q1rii5dz5q9a4dmsl4bc9ssqbwnc84xy-python3.14-molecule-26.8.0-dist \
  /nix/store/qglxp80j9yv9l4j2pj76mblfdwbqji92-python3.14-pyinfra-3.9.2 \
  /nix/store/y4wimy6dh1ni26agbsxp72jahy04gxcy-python3.13-molecule-26.8.0-dist \
  /nix/store/d2llxh2zrbxiwlnfflxfpcc6rzfgddwa-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/j1d2mm68xik0rv8nxscd6di6x70f7x9h-python3.14-ansible-kernel-1.0.0 \
  /nix/store/i1zz9s7nw0xzrb1jjn96jv96xidm1yps-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/hsg7r28awazd5hmd5kyhp3d1kd76cm2r-ansible-navigator-26.10.0 \
  /nix/store/mv2c46rb7r8ax3j3krx3g915xfabr306-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/qjr7b4kq9p0g44bglh8lbqz3b4nffz8l-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/i9gkch6jiyhadz3mhz7sb8am0icavk4z-python3.13-pyinfra-3.9.2-dist \
  /nix/store/jzk32zna18571x3zfa5xwn6sn1z6fx3v-bbot-3.0.2-dist \
  /nix/store/nhslix15dfyfd9r2kk5pxyif2dbih70d-tft-cli-0.0.38-dist \
  /nix/store/kmf80d8nqhkygdpv5kh8f18qqzyvjkfw-python3.13-ansible-core-2.21.5-dist \
  /nix/store/2j1rzkimh1kkwcw1is3x39hr2k31zh3y-python3.14-molecule-26.8.0 \
  /nix/store/d0pb7s1nw6dvk0riwiyyndmwgbjwc92b-python3.14-ansible-vault-4.1.0 \
  /nix/store/5dbnwfhlrn7bif2s1xhcp396blak2sy2-python3.13-ansible-vault-4.1.0 \
  /nix/store/fwmvhycvkvwn74mcz5r7xbk4li3h18l9-python3.13-molecule-26.8.0 \
  /nix/store/wk2zmc3jnydsm62r1rygmcg1vs6llxmj-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/k565nwj43m8bmn6yx6dy54cf5yzxhizm-ansible-doctor-8.4.3 \
  /nix/store/z3039smamjmigkdbxkyiwawkpwjviylf-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/k9xgzwbxi4wcnnhb8krnhdpqqp46pj64-python3.14-pyinfra-3.9.2-dist \
  /nix/store/33n7lci2z90knin83b02sbpjyjxm6sv1-python3.13-ansible-14.6.0 \
  /nix/store/x901pmmffsprpqnbkpc7qmcdn241a825-python3.13-ansible-compat-26.10.0 \
  /nix/store/y303ik8kpc6d27hrjbpfcnn35ysgvsyh-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/a2rq7k3ylqfzqxdz3lkwkvy4b2pn887w-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/rxsxg3gc419yli1kxc8rcnq4ai116411-python3.13-ansible-14.6.0-dist \
  /nix/store/25kr7mmvyl6dw1hvcyxi31r15hvnw1jn-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/davfhp6vcgr75vgw7axqj8idn4aaky3k-ansible-lint-25.8.2-dist \
  /nix/store/yp8y1ndgsps65cbdbs9fn4nfda6mm2py-python3.14-ansible-compat-26.10.0 \
  /nix/store/zwa4m020yr0cjsqv07mdpxinycgfhh1b-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/810s27v646xaxh2bl5qp0ymf24k5pbrq-ansible-navigator-26.10.0-dist \
  /nix/store/62a9cnvzj8k1c0lx0rmldc9qsqrm0zf2-python3.14-ansible-core-2.21.5 \
  /nix/store/g46c99klfxrl04pnb11giq4cab7i3aaa-python3.13-ansible-core-2.21.5 \
  /nix/store/mgzbing91v6r4hdhv56nzbldhmbwpqdb-python3.13-pytest-ansible-26.6.0 \
  /nix/store/wjhbl5rh2pf8djq4q6xyf2cig3vzc77j-bbot-3.0.2 \
  /nix/store/53dh0psgmjya7lcx64srknb1jpr99gz7-python3.14-ansible-core-2.21.5-dist \
  /nix/store/5yvwnmsi72qqgj7d99i5c60bdbvm9rk9-ansible-doctor-8.4.3-dist \
  /nix/store/jj59531qlnz54i0c8h6hyiy3k6a7arvr-python3.14-pytest-ansible-26.6.0 \
  /nix/store/js95sy0d0yqh78l2i5xvhkj2daf8g7rm-python3.13-dynaconf-3.2.13 \
  /nix/store/3jwi5n8wkk0xa1kl4xrk8fnx61yhmb2p-python3.14-ansible-core-2.21.5-dist \
  /nix/store/dky39h090y5iaf3j7r53mcwwm7qsm810-python3.14-ansible-14.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- bbot
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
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
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- scap-security-guide
- tft-cli
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- bbot
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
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
- ansible-navigator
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
- scap-security-guide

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
