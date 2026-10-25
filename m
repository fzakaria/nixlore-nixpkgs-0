From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wcmatch: 10.2.1 -> 11.1
Date: Sun, 25 Oct 2026 03:46:33 +0000
Message-ID: <576204.c6393102161@nixpkgs.nixlore.dev>
In-Reply-To: <576204@nixpkgs.nixlore.dev>
References: <576204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576204#issuecomment-6393102161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576204`
Commit: [`596371f3a60034c884ae0c69c780fc753b3d2d39`](https://github.com/NixOS/nixpkgs/commit/596371f3a60034c884ae0c69c780fc753b3d2d39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/596371f3a60034c884ae0c69c780fc753b3d2d39..pull/576204/head))
Merge: [`8f16e3919e7f5934a9a044d316269be731ff4e64`](https://github.com/NixOS/nixpkgs/commit/8f16e3919e7f5934a9a044d316269be731ff4e64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152211972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyrpwim2sfzgv5ci0kj513mppbyc4yhb-git-of-theseus-0.2.0 \
  /nix/store/5bwq4737vwzhzqd0r1crb95dwc6gxhah-python3.14-pyspelling-2.12.1-dist \
  /nix/store/cf0gflb0n11zrysq8a73hl09rks0ydfv-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/cjz95zvjwiin61slgqvklsrgfya4r7ck-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/gcpvjvn1iy5dpvwm33s98rm6s3mkqmmv-python3.13-wcmatch-11.1 \
  /nix/store/3klb7apa0754qqcsqh34nijhy48klmmq-incus-lts-7.0.2-agent_loader \
  /nix/store/d8b3gd8rq175ylad4mykz9x4cp2p368f-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/h0f7zyq4vp90nb5wqdwjk4pb0s2a1q5c-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/sv4349426hjmvblh1ipk2ydji5mz1f34-yatto-1.4.0 \
  /nix/store/98xwbakrk8k0cmwbpm8iziny41w1rqcs-python3.14-molecule-26.8.0-dist \
  /nix/store/3f224yg9apvrzxlw44l1w2zmr2fic305-python3.13-wcmatch-11.1-dist \
  /nix/store/bcb7r7dnvavfi70hay6hilv9n8w70y5k-python3.13-pycasbin-2.8.0 \
  /nix/store/h5ffsnwwf0cyvfip15pnq27qkqqr4nlk-skypilot-0.12.0 \
  /nix/store/ydgmnq080ngkgamznqvmdx8awwjpxn3c-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/ny62wfnzddnllxjffy2hm9xrvzd3h1l4-python3.13-molecule-26.8.0-dist \
  /nix/store/7zq0hjrqwir2j59gzal8ql6v60nhzhgw-scap-security-guide-0.1.82 \
  /nix/store/fgxbhyyb9p1dlsz1k3pxhn97gd158jh4-jj-vine-0.5.4 \
  /nix/store/ai3vzfmggfmf2pqs8rv5im3231791lq0-annot-0.19.0 \
  /nix/store/as91ykqz871dp8bnjh59an3dph2kmmrw-python3.14-wcmatch-11.1 \
  /nix/store/dwp5gy96c38xqcpi2c13xc70k5ycsbrp-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/gdak0wnw6inkg4119lrp55b2422f5sbn-ansible-navigator-26.9.0-dist \
  /nix/store/rg7ifyd0k0kaj4f452hwnp3dasdd0zal-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/yza0drbdyqvnyqa5q5pq7v2i1ihj0bhz-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/hnqczp9m8qg9l4jz09rj42qp15cii63s-incus-7.5.1-agent_loader \
  /nix/store/sqfg67983i531r3hqwi7mvnc8y0b6zk6-incus-lts-7.0.2 \
  /nix/store/jzzpks0l90w73d55g1p2qc9xig7bndgd-incus-lts-7.0.2-doc \
  /nix/store/xvdrb6gz0axh9626l1jhdvj9q9yyxbw1-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/h17wa90ks2y5bx8k6mhc67v7zj3m39dh-python3.14-molecule-26.8.0 \
  /nix/store/8fiz3jd3j75f5i7ky9abrxg49y1xra6n-python3.13-pycasbin-2.8.0-dist \
  /nix/store/icrs19bbhhlv1w8jkja5g3lnm3rg8bwg-mergiraf-0.20.0 \
  /nix/store/pfs2fqx5l6jr1xlka5gs4r7hnyw8giwf-python3.14-wcmatch-11.1-dist \
  /nix/store/5zxsdd4mxnl6bg1ajisd228anjfpsz7y-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/31y9s5502p6khq5i7aj3qxkfvapk3qkv-ansible-lint-25.8.2 \
  /nix/store/5j35jzl5wk1w8m5hnkijjlami3ci35r0-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/wka7wbwiq42k2wc19hxhvbk7jr255mlj-python3.13-pyspelling-2.12.1-dist \
  /nix/store/q5siy4rpd2ai24bpb6n2zangig2k3jb0-python3.14-pycasbin-2.8.0 \
  /nix/store/q87b5z8yapv2098a335v1qyvxa8b82vx-incus-7.5.1 \
  /nix/store/jx2q3w0gk9jfbpjsgwbpx8f61p4qkvmg-python3.14-molecule-26.8.0 \
  /nix/store/2kap8gpp6cnfg129j27h18fsraz1j8n7-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/r4068g151c3y9cnblcqwsb5k3dc5gbpq-python3.14-pyspelling-2.12.1 \
  /nix/store/h5904rc27wla9bk2dwqkinjv7q0siz0g-incus-7.5.1-doc \
  /nix/store/7925a88q042vdr6s93npjp19m42vq95w-blazingjj-0.8.0 \
  /nix/store/lr5rawz4fi5gnbgyd6whwrk7400na23y-skypilot-0.12.0-dist \
  /nix/store/z0z2nfn7sj2fpjs0aglwj2l78dg37ka0-jujutsu-0.46.0-doc \
  /nix/store/8zg1nnl6h57dxhqgh73w3r2g1a3bwqn7-lazyjj-0.6.1 \
  /nix/store/qbr797n9rd5rsffkynx6clb135h612hy-ansible-lint-25.8.2-dist \
  /nix/store/c76c2245rarrrlnnlv2k729jq4hv8m9p-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/n3ywxx77phccg3kv4mclw5c3k89rj7pq-python3.13-pyspelling-2.12.1 \
  /nix/store/vpdgv02q2f40xfmng9f3zbva3ykcxp1k-git-of-theseus-0.2.0-dist \
  /nix/store/dhqsppx9lszwzcgrq0grfzhxgq2mj26b-python3.14-pycasbin-2.8.0-dist \
  /nix/store/14175799rc23jj4cdswag3h8c0sbqr5j-python3.14-molecule-26.8.0-dist \
  /nix/store/p1yblfrp80669sxq7pzmjcs0ah0v1r7w-jj-fzf-0.38.0 \
  /nix/store/5gyrjgy4j7hz8qph1v22dpxzx4kzfck2-ctags-lsp-0.11.0 \
  /nix/store/l2x84sm7psksar44jzx169rdvq8y4cs7-ansible-navigator-26.9.0 \
  /nix/store/zj4vmzng8979996ah8mr8j6g81dp5m10-jujutsu-0.46.0 \
  /nix/store/rq34n330q6xx8677nhr10nil4xpig5mk-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svj8r3zyh0m46x3jb1dw8jgikycgdpwr-incus-lts-7.0.2 \
  /nix/store/ix5xagrxqjawqbvlvnyalbsxwfcwjwy3-incus-lts-7.0.2-doc \
  /nix/store/8gw12rfvqbl7hk35503k91hl1w9armk9-jj-vine-0.5.4 \
  /nix/store/ycj4w0wnl3d18z32sl4jb8h49rjlcyyv-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/5xaqr1mlfihwv2ic8j7nbn6qapb9rj2y-scap-security-guide-0.1.82 \
  /nix/store/zwlqwl7vplsj5ak2j9b2fx3y2wjnb5rb-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/krialjvdb9h8680s34iz9zmcy4b3hzlk-ansible-navigator-26.9.0-dist \
  /nix/store/kzwnhxrphxdlwkfpp6f6fis05d17lxnw-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/56d3178q2wz4dn0jif7nn5b5hj60qc8k-python3.13-pycasbin-2.8.0 \
  /nix/store/wbgs3vd2vnab883bl5vkffg9x9fzsjnb-incus-7.5.1-agent_loader \
  /nix/store/0fgxg36f15mc54y3nzv85s811xnw59rf-python3.13-pyspelling-2.12.1 \
  /nix/store/4cclnnq302k9ga43fr0ryc1xf8ryjjlh-python3.13-pyspelling-2.12.1-dist \
  /nix/store/yzgn2qj622jz9fgccygyxdf8dpfnz6fa-python3.14-pycasbin-2.8.0 \
  /nix/store/vkjrcfqwwhlk1g9k0w1lkjdb9vk4pb3f-blazingjj-0.8.0 \
  /nix/store/rpp9h23gas2387vhycl7i6z4r4pld3iz-yatto-1.4.0 \
  /nix/store/24fqf7819sa4abra9rygwi048czx4cdy-python3.14-wcmatch-11.1 \
  /nix/store/r9wx9sbw52jp5d7adv5jxgnzz4k6y3a8-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/sk7y6lfp2v5l6s96hl6i5cbxn2018i5k-python3.14-wcmatch-11.1-dist \
  /nix/store/nwwsfd98y7asjch2ymzw8w6dm9gfk0xg-python3.14-pyspelling-2.12.1 \
  /nix/store/6zz7d4iz54agahv81gy356q1shpqwy68-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/q7dz1qmkcr9j7lrdh1mxlkyhph776a13-python3.14-molecule-26.8.0-dist \
  /nix/store/d01aglh1l876l32758kzjg7y2jpsia8f-python3.14-pycasbin-2.8.0-dist \
  /nix/store/isyin3a4rajx2x6bk8909yj0h1h2yfds-python3.14-molecule-26.8.0-dist \
  /nix/store/j590mdpfafqcpbzfykx3bisixykbgbr6-incus-7.5.1-doc \
  /nix/store/jmgqkr6z8bllr8q3ihrvy4zz85zr6wqm-python3.14-molecule-26.8.0 \
  /nix/store/21n9cqcwaa6ald9fxpfkbyra9r1kkp68-ansible-navigator-26.9.0 \
  /nix/store/cvnxrnzhz88p4dk5v83sr6yab2g8216w-python3.14-pyspelling-2.12.1-dist \
  /nix/store/403q9mlbm93wl56g4az2p0hxjhy1swg4-python3.13-pycasbin-2.8.0-dist \
  /nix/store/9m308n32f1sy2j131nfb6791d6qhw4rj-mergiraf-0.20.0 \
  /nix/store/dxbribczkg571ncz220i6p98avdvzchn-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/kgwyzry7xrlj1sbafw8gyjywvrpf33zq-jj-fzf-0.38.0 \
  /nix/store/m5x41p7dgll2ypz3zl4vqa5ci02fsv1q-skypilot-0.12.0 \
  /nix/store/8m5cfc2bpw7c49d270rq8zmaqpam0hin-git-of-theseus-0.2.0-dist \
  /nix/store/gzikdrbd2sfk2qjlg9q4l5qpiw2crp98-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/cdxdhdf0ndscg18b1bzn8zni8hwqzgrk-incus-lts-7.0.2-agent_loader \
  /nix/store/3mqv6c4vwpd45jm1wwj61zx1drfslc83-python3.13-molecule-26.8.0-dist \
  /nix/store/my7fczqr7gqrak6fr3b89fgalnkm04f1-lazyjj-0.6.1 \
  /nix/store/5wj9p2bv0vk4pw1ay9kaynl0y6s5s5v0-ansible-lint-25.8.2-dist \
  /nix/store/8vwl289pqm6n5psxvc7f0akcc3nmq95a-python3.13-molecule-26.8.0 \
  /nix/store/nz50mfql3pa92nv5xzvhg5dd8gy6w80q-skypilot-0.12.0-dist \
  /nix/store/8ngpcp7qq7q9jjvd3bczjhgci512dwjk-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/g07dv6li21bf434ixr028zal0b4dsk1v-incus-7.5.1 \
  /nix/store/m0d2xdnm2l4qlm96bf7hdnxqrfh3yig4-python3.13-wcmatch-11.1-dist \
  /nix/store/4g35k6cbgp4wlnihlzmplbj1q4ziiwy7-git-of-theseus-0.2.0 \
  /nix/store/p0nc09cpz1iwh048frhhy16yvyjlll5l-ansible-lint-25.8.2 \
  /nix/store/nalmgwkyds976myddr7kbgqmckrzv8ac-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/0pgvgnh8szf3i86bwsj2r8zmb3ljg6mc-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/c69hrkpplgwqr1dl9da4fjigz8p4pivs-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/7b54cmk773rn7xff6g3vqncfwr6idpgd-annot-0.19.0 \
  /nix/store/i9mnddn2aj1fc4qlg2qll4mvry91lz18-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/bcljsbxgmpszxkp1y0d2ca8d3ybbx3wy-jujutsu-0.46.0-doc \
  /nix/store/8jmv1lz48gardqmyflgl32qan6fszxkb-python3.14-molecule-26.8.0 \
  /nix/store/npvxa05ahhxvq8ik51g31qmp54s0pgnc-jujutsu-0.46.0 \
  /nix/store/zxxqx4bb3kn6d3lpj4q4659bzxi2wmpy-ctags-lsp-0.11.0 \
  /nix/store/yabfrmnnfx7933zws41byxbcl018vy5q-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/xi5wd1wj56v9xcaalcrik5ijdknic9kx-python3.13-wcmatch-11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qqpklwbmlpfc01s01graj2hyplyxl648-python3.14-molecule-26.8.0 \
  /nix/store/81jllwxmxyy7a7nm8bgswbvwc6qm36h7-python3.14-pyspelling-2.12.1 \
  /nix/store/h6ppvvpjfgca4kjwyshpygsmq1bmrwc5-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/3z3xp9bv0921ws3q9l0vdvmmwq7vnv98-python3.13-pyspelling-2.12.1-dist \
  /nix/store/ldcy4c9gf5sg3jcycqnk2612phfwhsb1-python3.13-wcmatch-11.1-dist \
  /nix/store/gk89lgqd8gmkkds79sy02f2zllxyl4w7-git-of-theseus-0.2.0 \
  /nix/store/s1h09gyr32sn7idy2c3cby14hpcdrq60-ansible-lint-25.8.2 \
  /nix/store/4s0nw9xri4livi6hqgbzbvrl0hjarsmm-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/c35y2vji661sdd47mmdgkn419w1hdli3-python3.14-molecule-26.8.0-dist \
  /nix/store/fw1j5pr28fjrpjc695xsyv8xi3q2wvf5-python3.14-molecule-26.8.0-dist \
  /nix/store/dyr4jgb6xm3wk6yh8l9lmz3w059g6i1b-python3.13-pycasbin-2.8.0-dist \
  /nix/store/38nls1pigjmdnwrk0caawzc73fymwgn2-python3.13-molecule-26.8.0-dist \
  /nix/store/581m2ca93ylvkn0a0wr3gz2w85846wkx-python3.14-pycasbin-2.8.0-dist \
  /nix/store/ciww3yivvwfbmv1gy6ki79m6nqv6fnqg-python3.13-pycasbin-2.8.0 \
  /nix/store/8yld090xa67qmv8q32br3rvd1ys8kghz-ansible-navigator-26.9.0 \
  /nix/store/ci1wmn4jgdgcxfb5i6ahmzhj1mjjvz88-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/46pigqpgfmn23jbqgypxqhajl5b6qkrl-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/b155l0xqrja9d8pqn4iyh3bnnv7rizm6-python3.14-molecule-26.8.0 \
  /nix/store/7qrw8kqh60r5bx2im80xkz8x23hbbrjs-git-of-theseus-0.2.0-dist \
  /nix/store/0kii2siv67dlnsnyixalfa956pgxdcga-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/4288xfc06h3qhq8ywixd6aq53pzbg3l8-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/ygmjpag5f6n7byry4k23p42n1gqsl3gb-python3.14-wcmatch-11.1 \
  /nix/store/qsj5ss7fsihq0ly5k228ydfzrcfja2a5-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/apxzv83pf81hgzy9a14gzr28qjxapzhi-python3.13-molecule-26.8.0 \
  /nix/store/m4b588fw8m9icx0z785b3gpnr33w2qw9-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/hxy3g2dds5rdjr56ax756nvdb4xm8jii-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/8ssgb7vcmgwkb9waswpa82g3czfk6lay-python3.13-pyspelling-2.12.1 \
  /nix/store/0vg8h1cvaq29mdbjkklxk48gmijq936v-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/dpdzmd8qsa70mimxm47q453732qd0qga-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/04ajnqqfirj7dlk03896ly9y4vxp6smi-python3.14-pycasbin-2.8.0 \
  /nix/store/lww67xjldz7nmkg0xqaibz5mqick66fs-python3.14-pyspelling-2.12.1-dist \
  /nix/store/7k8fw13xyfzm25r3l3pryw115zp3flyb-ansible-lint-25.8.2-dist \
  /nix/store/26hyy4jssh65mnbpklfyzc8rr7w3rb0d-python3.13-wcmatch-11.1 \
  /nix/store/ml5rji4mr95yz3xc3fnlkl73jpnsmk9w-python3.14-wcmatch-11.1-dist \
  /nix/store/f1k18j1yp1nyc1jwb5cciz0gf7s4yziy-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/fq2dzqxadf3f1q760a1kiip1qla7kr7n-ansible-navigator-26.9.0-dist
```
---
### `x86_64-linux`

  :x: 18 packages failed to build:

- bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.bump-my-version
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python313Packages.whispers
- python314Packages.semgrep
- python314Packages.libsast
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 32 packages built:

- ansible-lint
- ansible-navigator
- ctags-lsp
- blazingjj
- annot
- git-of-theseus
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- incus-lts
- incus
- molecule
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.wcmatch
- python313Packages.sqlalchemy-adapter
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.wcmatch
- python314Packages.sqlalchemy-adapter
- skypilot
- vimPlugins.kenjutu-nvim
- yatto
- scap-security-guide

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.bump-my-version
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python313Packages.whispers
- python314Packages.semgrep
- python314Packages.libsast
- route-detect
- python314Packages.whispers
- semgrep
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 32 packages built:

- ansible-lint
- ansible-navigator
- ctags-lsp
- blazingjj
- incus
- incus-lts
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- git-of-theseus
- molecule
- annot
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
- skypilot
- scap-security-guide
- yatto
- vimPlugins.kenjutu-nvim

---
### `aarch64-darwin` (sandbox = true)

  :x: 28 packages failed to build:

- annot
- blazingjj
- bump-my-version
- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- python313Packages.bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.libsast
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- skypilot
- swaggerhole
- vimPlugins.kenjutu-nvim
- whispers
- yatto

  :white_check_mark: 18 packages built:

- ansible-lint
- ansible-navigator
- git-of-theseus
- molecule
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
