From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ntc-templates: 9.2.0 -> 9.3.0
Date: Thu, 22 Oct 2026 13:56:21 +0000
Message-ID: <564538.c6342543790@nixpkgs.nixlore.dev>
In-Reply-To: <564538@nixpkgs.nixlore.dev>
References: <564538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564538#issuecomment-6342543790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564538`
Commit: [`9e3db41a8df6b9e9c5337052d842c3a8891023a3`](https://github.com/NixOS/nixpkgs/commit/9e3db41a8df6b9e9c5337052d842c3a8891023a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e3db41a8df6b9e9c5337052d842c3a8891023a3..pull/564538/head))
Merge: [`0f4d2a269a777567416a110f48158f1e0d947cd4`](https://github.com/NixOS/nixpkgs/commit/0f4d2a269a777567416a110f48158f1e0d947cd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39782302971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dy8clyf1ap3ijjngqc12rnv9p1k4ap5-python3.13-ttp-0.10.1 \
  /nix/store/21c5kajazqd8f8v8bbp052c2b3vjyw1d-python3.14-pyinfra-3.9.2 \
  /nix/store/3nzgnkwnbpdddgs17pi2vi5sz68vk5ap-python3.14-napalm-ros-1.2.6 \
  /nix/store/4ar072gqhhy75hgrgydpr8adgkwcq9p9-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/p4wblzvfpv6pc0wwidqv5dcn7l7y8jnn-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/skw61cxx86vr32qp6h8q91vnll8vmf5q-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/c1a04qmdw17fwyzw86l4x29bb1fr12m2-python3.14-dynaconf-3.2.13 \
  /nix/store/g7cigr6ps96msfcw2984cspay250afg7-python3.14-dynaconf-3.2.13-dist \
  /nix/store/9wwxirfpnb4l261qg5gwgbwq6p3vwrw4-peering-manager-1.10.4 \
  /nix/store/6wd8rs5wc7wn011h6d7x401ziijgxnpm-python3.13-molecule-26.8.0 \
  /nix/store/vyhq8wk4hma3cb4wyq3rd6fvd0gf7yas-python3.13-ansible-kernel-1.0.0 \
  /nix/store/4p0w1hh8acagc0pxs97y6zihm80cz6s0-python3.14-ttp-0.10.1 \
  /nix/store/7q4vmspwf9qphzpcr5zrg278i2k8py51-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/rcj282rg9ikn4lbhyw20gsmpcz1699xk-python3.14-ttp-0.10.1 \
  /nix/store/y8wphnfpggd44wz86anmggpw36hi6i9r-python3.13-netutils-1.19.2 \
  /nix/store/7byb9da67gj5kja27fimic4a8niwmwi2-python3.14-pyinfra-3.9.2-dist \
  /nix/store/pir4rz3jilp8al6h8kr64s2785c6baa4-ansible-doctor-8.4.3-dist \
  /nix/store/k13fxvdcr84f3yvw0p1vfrlr50cky926-python3.14-netutils-1.19.2-dist \
  /nix/store/5nwp5m326q922kvschqvz6yvsksliw2j-python3.14-ttp-0.10.1-dist \
  /nix/store/9xq9i8p2zga55bfbhbj0hz3a1b4lrj42-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/0fp53kgfb33y7q5j3a1lk0xpx3drjxab-python3.14-molecule-26.8.0-dist \
  /nix/store/0zppl87x8jl9c7jwh6kivkmz5pa1q6nc-python3.14-junos-eznc-2.7.6 \
  /nix/store/k2y7wnizwy5rz224cni7mqv86wjy9ny7-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/wr9d1f6k1riaac0qgpi9s403svwskpwx-python3.14-ansible-core-2.21.4-dist \
  /nix/store/vf711vhxnxjfccqybf8k1rqfkrfmxjvq-python3.14-ansible-14.4.0 \
  /nix/store/1c2dhrylaaj48c0y3b7samrvbkl92w75-python3.14-napalm-5.1.0 \
  /nix/store/yylpklcbycfn0330yncd6sn42gcgyy2c-python3.14-napalm-5.1.0-dist \
  /nix/store/1vgbgh7hkxmcbyzbnk9iydy29yqszm1a-ansible-navigator-26.9.0 \
  /nix/store/zh8lrk80r19kypk5vkh87fazazh2z2rw-python3.14-ansible-vault-4.1.0 \
  /nix/store/2h7yvag7gxban6cjbzlknjra7awgabs5-ansible-doctor-8.4.3 \
  /nix/store/cnzaf7bw6blsc6s8ljq9hj1fvjaq29ym-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/i37zwj512zak18lvqgkb6wvix78069yi-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/fm65jx4s56gcjqhjzi4mh39vbp3xdd85-python3.14-ansible-kernel-1.0.0 \
  /nix/store/sa17gchdsxiqs7h4zi3b1hm5y46q7j49-python3.14-napalm-5.1.0-dist \
  /nix/store/lfr4lcawbnpfjrmlysny3nd63r4nnw3y-python3.14-netmiko-4.7.0 \
  /nix/store/sxqzrz62hpdj1gb1p4q5brq0z26gbadz-python3.14-pytest-ansible-26.6.0 \
  /nix/store/nyidj2b39zbam2344swc63gwa3aalvvc-python3.14-pyinfra-3.9.2-dist \
  /nix/store/nfwjjji6l11kq2fm42pxvnpd34prznps-python3.14-netmiko-4.7.0-dist \
  /nix/store/4x9wcczp5ii086n7f3pgsa7rwsmsf2n3-python3.13-netutils-1.19.2-dist \
  /nix/store/yiaz2xfarznpizvd9p5krfi0imk3a1li-python3.14-ansible-compat-26.10.0 \
  /nix/store/yc3yvp2iqfz0zd4373v3w2yh4if6jidd-python3.14-ansible-core-2.21.4-dist \
  /nix/store/rmiw7khizcpaygq738w5rpnizr4li4sf-python3.13-ansible-core-2.21.4-dist \
  /nix/store/ypwlyyp5chw8zkmarxqwrx18d8r90hp0-python3.13-napalm-ros-1.2.6 \
  /nix/store/0aq9k9jpwp2lvk3qxisp73izby9w1kry-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/2y4d9wrhgn745dcr76wxxhwv65xl8nhv-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/5f7hgpv2m70bzxzb7gnqxywxvwy7zbh8-python3.14-ansible-core-2.21.4 \
  /nix/store/msyfmai0lrbafxia75jpmyd4hr0f1hsi-scap-security-guide-0.1.82 \
  /nix/store/im84vjg3mx5spswyq1f4yinvv0aglmlg-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/2fmmpn7bdj4g2w2z4db66jfdy3zlmp4c-python3.13-pytest-ansible-26.6.0 \
  /nix/store/fvbpgknk60qpd3wp918fnnd46hihnxiy-python3.13-pyinfra-3.9.2 \
  /nix/store/kpk121828xzha0pbi8z1rqrwnckcc633-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/jbg3l6z49kqcwdlb3dhb251mhfrvn5j1-python3.13-napalm-procurve-0.7.0 \
  /nix/store/bzhbcflwc1rmc5q665g1f4k9afd5cgpr-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/zq1ww7yfb2jxdmpf9i4i6zvgavnwpdhv-python3.14-ntc-templates-9.3.0-dist \
  /nix/store/1aiif023041jlyy30kkpsyrlbknszq8s-python3.14-netutils-1.19.2 \
  /nix/store/09pyly9amrkc65704vgmc5jjllssmqpz-python3.13-ansible-14.4.0 \
  /nix/store/w9qrswga8r146a9jnjp5r1x67kqjr5qz-python3.14-molecule-26.8.0 \
  /nix/store/13lv5qmmlx9dai5dzwhfchv2w8q8rd4p-python3.13-pyinfra-3.9.2-dist \
  /nix/store/gs07qyvhyb8pzs79fw88zm7dq7pz4m1r-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/zm88lj34jir2gsx908dgg6hy2d4526bh-python3.13-ansible-14.4.0-dist \
  /nix/store/l357x76ymdg63qa9lvdb3g3nygdkcp2v-ansible-navigator-26.9.0-dist \
  /nix/store/65gnyj03sfwbzwnrisjzkci1ysn7ws49-python3.14-pyinfra-3.9.2 \
  /nix/store/il1ladgks4ysxv12ydbvjvgwyy70ry7s-python3.13-molecule-26.8.0-dist \
  /nix/store/d3x2lxss55rnzw4wmnrcsiiw9gaigsbl-python3.14-ansible-14.4.0-dist \
  /nix/store/lvx6ba26zzcf7qcr9wxmpm58bxhws8d6-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/wddb0b7rvw0bcj9z92487pjxlb5b3sky-python3.14-ntc-templates-9.3.0 \
  /nix/store/n3ww9dx14lk0v3zg7xnh3d99kmbc51aa-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/4srvvjmbb75ggqn0gdi4ndxd6qh61blr-python3.14-molecule-26.8.0-dist \
  /nix/store/g3pxvhxjglv8iiws2lslc0bsc6lbfl7b-python3.13-ttp-0.10.1-dist \
  /nix/store/vmkss8snim1pbmji5yqmia50ab9b0387-python3.13-netmiko-4.7.0 \
  /nix/store/f4cibcar9ly6rsfb9sqm22fgx0c651yc-python3.14-ttp-0.10.1-dist \
  /nix/store/1brmifyn30sr6rifamnpha1h8kmnkmr9-python3.13-ansible-vault-4.1.0 \
  /nix/store/62pkkl6k86dw2lcmsz3l5c976gqyvwrg-ansible-lint-25.8.2-dist \
  /nix/store/bqb0fp4n1c6wq717cywvimivfvjnbh4b-ansible-lint-25.8.2 \
  /nix/store/vliqi7pmax225irz9614s1a4gfy9mlg9-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/9k4dgka1q44w1ck0hc52mmmmprlbn1qj-python3.13-napalm-5.1.0 \
  /nix/store/snak12r9h9wxglp8ma90b0h7rzg0lyij-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/j1xwhrv5jyzz0wq7fgavv2zzs0zbf3zw-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/vshfsnif7cd82mpccd7x87z44v3jwif8-python3.13-ntc-templates-9.3.0-dist \
  /nix/store/g5rmkpbywkdhrikh7gwd811r57zqjd9n-python3.13-dynaconf-3.2.13-dist \
  /nix/store/f5iv2zpbvr9rryw6qrsyiv182kjrlxf6-python3.14-ansible-runner-2.4.3 \
  /nix/store/kwypv3cfdcv0f4dm0m6cww7hfcrq4cn8-python3.14-napalm-5.1.0 \
  /nix/store/lpccjk68b4i8fxw76mqihbwblxkiyx2i-python3.13-ntc-templates-9.3.0 \
  /nix/store/za1p2i8267svwqb18sl7s3fg91sj6v8x-python3.13-ansible-runner-2.4.3 \
  /nix/store/xgxglpdwi96ib3c26kwlfg64qxwjpc4q-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/yhkplim04zmq7f1w7598vnyw069fvssp-python3.13-ansible-compat-26.10.0 \
  /nix/store/qi4lk3y4sdlbm7yll0h72jdpdx0pqqnp-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/g0hmgnc5xvnsymy2l91qq39m84zqvqms-python3.14-napalm-procurve-0.7.0 \
  /nix/store/xqawfpasq76m3ykbyclwf2pb1wiv1cn9-python3.14-ansible-core-2.21.4 \
  /nix/store/cb1x62iwxc8n4vlplfhrp0s9hdknkdlp-python3.13-dynaconf-3.2.13 \
  /nix/store/wk641b7j6fgz1m6j29ywrrpn5lh1386d-python3.13-netmiko-4.7.0-dist \
  /nix/store/c8bkrxgn0njr3gw6l9pkf0k9mhjjl4n1-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/41100r14ay1x1wqhbszspfkkx0hfadsm-python3.13-junos-eznc-2.7.6 \
  /nix/store/722i1sxi31pyag6gyq97b263hp88ag4n-python3.13-napalm-5.1.0-dist \
  /nix/store/zi5v2b5v7kvg2ry9mcs1ak8m9xkchjmx-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/30xgmd3jra67n5042wi18dsid8iik4ds-python3.14-molecule-26.8.0 \
  /nix/store/122d0w5lc4hs7hi9dnvbpibym9623ydr-python3.13-ansible-core-2.21.4 \
  /nix/store/76s1q9xpcgl8ycjfnr9czimw0f3zfr5v-python3.14-ansible-kernel-1.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifirrz0acfbp7ymid8aax3y9xkvp20q8-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/g6j0rsqv03k9jd8nddvvv9pa93shlcfh-python3.13-ansible-core-2.21.4-dist \
  /nix/store/gqkj8f16rqslc36g6pi8qp890x1j0xd8-python3.14-dynaconf-3.2.13-dist \
  /nix/store/25rq4lh4v6ggqg6186c28hx48k0y60f6-ansible-navigator-26.9.0 \
  /nix/store/ycbnw3knyhzrb06kysl2q8bc8lanip49-ansible-doctor-8.4.3 \
  /nix/store/34512qrypg1l6lgn925jdbsg9wwvrznj-python3.13-pytest-ansible-26.6.0 \
  /nix/store/fi3ivjqyiicfzfix4ycf0jw8f9xz170b-python3.14-ansible-14.4.0-dist \
  /nix/store/jkw1igdb7wby7ifp0jlyprg4326wr4dw-python3.14-ansible-kernel-1.0.0 \
  /nix/store/7zjirrc37mf711mi4kk72sykgh9li3lm-python3.13-ansible-core-2.21.4 \
  /nix/store/30d49c6rj0jyzv099s2y44xmwix26wx3-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/1fciln6q0zrmxq0qkgdl2f7xl3sr4b63-python3.13-ansible-runner-2.4.3 \
  /nix/store/jwr0rcx5lpqr57r77zj6i2cc04m5cxvk-python3.13-napalm-procurve-0.7.0 \
  /nix/store/08lvpksr1yvr0xqi6r2bqlddwbigaqz5-peering-manager-1.10.4 \
  /nix/store/lhs6ij58bhd3s7fg86qmhn6q1ddg80si-python3.13-netmiko-4.7.0 \
  /nix/store/88msd1xfqd9cm5xmnwrii4smf1zs6ymv-python3.14-dynaconf-3.2.13 \
  /nix/store/vm2r0ghg5i1888pfjx1gqccy5qi5x9m7-python3.13-ntc-templates-9.3.0 \
  /nix/store/8dbd7jyhfxk7pcpj78xq1mxfibmndsm2-python3.13-ttp-0.10.1-dist \
  /nix/store/43cvywdcs7nb0p97ynnfaja31r39h1gg-python3.14-ttp-0.10.1-dist \
  /nix/store/wpcwkk6x8iwf2vgjl20bh95ijfkw8x38-python3.14-napalm-5.1.0-dist \
  /nix/store/qncwbdp8l0ppywccwy4644k56flx90qv-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/1wmq3nibn2l7qiwdg7n15z9ywn5hc9vq-python3.14-ttp-0.10.1 \
  /nix/store/bjq74raz969g0dbq7c6cvsykb6q28j91-python3.13-junos-eznc-2.7.6 \
  /nix/store/40ms6xyl3chhkg26828wsydimwlsak7j-python3.13-ntc-templates-9.3.0-dist \
  /nix/store/3d5yy0gykbp82ri4c94xsbqrfn4l0x2k-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/91f3xqxcb8n7s4zl9zcmgzzfrd09xby2-python3.14-pyinfra-3.9.2 \
  /nix/store/n6764qpqdzf41g7qszw1klnx8x0zwy9r-python3.14-ansible-compat-26.10.0 \
  /nix/store/zfxrdklrvh51ih6i2rcmvrhyp1y4081l-python3.13-ttp-0.10.1 \
  /nix/store/q4ygd9l6vsn8qc1phd5frd93hdb4k4qi-python3.13-dynaconf-3.2.13 \
  /nix/store/d154wfmp6lvxsacagnfa55awzhzg54ic-python3.13-ansible-compat-26.10.0 \
  /nix/store/g17xclhsklf8d5p341b3j4qijhy78s2q-python3.13-molecule-26.8.0-dist \
  /nix/store/wl4nj5kz4f9sg3m6ljalj96xlnvlf37n-python3.13-napalm-5.1.0-dist \
  /nix/store/a5j1rlkic3dzyxv4q0l0gc0k9hrrn732-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/vyx1608vnryqxkhhy33z3mml0pyxvfr6-python3.13-pyinfra-3.9.2-dist \
  /nix/store/j4996plhv2jbqdq2sd08cf23xlgfzq0v-python3.14-molecule-26.8.0-dist \
  /nix/store/kb534wg0zyn8wbsp356whrhlvm8kyg3g-python3.14-napalm-ros-1.2.6 \
  /nix/store/ixxh3caj743va84di4hc4fr8rc80dglr-python3.14-netutils-1.19.2 \
  /nix/store/vbn73jlal0rf2nw4pfhfpl45br5nil0x-python3.14-netmiko-4.7.0 \
  /nix/store/rc3b3xqnmw8bmnj21c9wmvgq6n8iqad7-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/f206zd2nka4xw175ff1ngbw3g06vzry4-python3.13-pyinfra-3.9.2 \
  /nix/store/bbqbjsd18pa5w40vhcr89k34bg7xc8qb-python3.14-junos-eznc-2.7.6 \
  /nix/store/5sffnzfhb2mdlviqvnw9js0c9mjmjv1r-python3.14-ntc-templates-9.3.0-dist \
  /nix/store/h6kwkxbbz90pfhcx2yqfybadgvkdlpdk-ansible-navigator-26.9.0-dist \
  /nix/store/40bni7q60qvnskp4p8yh1v828bwgc77q-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/nrml0lzzrgsdg38d26fm1zmhppas8dgg-python3.14-pyinfra-3.9.2-dist \
  /nix/store/s2qpiwk8klq4qy17rg8sikj33fc5ai7b-python3.14-napalm-5.1.0 \
  /nix/store/rz8mc7hy7ja5iqs4j5g6abxxi1hc8mbx-python3.13-netmiko-4.7.0-dist \
  /nix/store/lism1p6f5ivpmwxpncb1ih5vddcbg9fz-python3.14-napalm-procurve-0.7.0 \
  /nix/store/szd3w4dd6srapjrnvz7qksikz18y69rg-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/v7wiadyh075dmwpvi24xp2pca69382z0-python3.14-ansible-14.4.0 \
  /nix/store/wdcfhx4ckr5qpsdapdy3la5id49lbsdf-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/r2085pl320yp75lsnvg3jdmh6x5aa7c9-python3.14-napalm-5.1.0-dist \
  /nix/store/1v6467wsdxrdpbgpyz1aqn827qmi0kd0-python3.13-ansible-kernel-1.0.0 \
  /nix/store/g48rg44n9dchqx7q4d6wanp679p0xply-python3.14-netmiko-4.7.0-dist \
  /nix/store/jaiyjiymghfqz9vvl6df83lmggly8rdi-python3.14-molecule-26.8.0-dist \
  /nix/store/vi4xx31zd0dp542vgkp0k63fq6gvhdxb-python3.13-napalm-ros-1.2.6 \
  /nix/store/23zd26g2z6cdb4jy4m7ch59bkip3nx0p-python3.14-pyinfra-3.9.2 \
  /nix/store/ji5a3ql19fsvafqjyaa02x0hhf75va5a-python3.14-ansible-core-2.21.4 \
  /nix/store/pdy3969hd0fg2s4d3lrnr1wy9va0xf49-scap-security-guide-0.1.82 \
  /nix/store/fda4bqc7i10qnjwrnhhb0shrr79f01v5-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/w1fzlx157p2gwxdd5lgwdqg13sm7xjl0-python3.13-ansible-14.4.0-dist \
  /nix/store/4ah3s3i4h79z3bdm31nh2sh6jycrzm50-python3.13-netutils-1.19.2 \
  /nix/store/b4g8abc8bzr07hvnzjga5f5lrs6h0vpp-python3.14-ansible-core-2.21.4 \
  /nix/store/c1wmazygwk7yr780rrv5bkmfq6lfsj3r-python3.14-ansible-runner-2.4.3 \
  /nix/store/kzajxgh8x6pwl63z1fz1v2r3gswxisp2-python3.14-netutils-1.19.2-dist \
  /nix/store/xglar48n184mgvbds58fl9x0xdlzfj9j-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/h3mxi62b29rpns8xcyw9gbsz17mzxj7b-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/ny6lsm95wd5n4dczgvr4mrar0hnm65wb-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/4hijsmpzdkkisnv30vp3r0g11sqs30rl-python3.13-napalm-5.1.0 \
  /nix/store/xb1l203cj54hqhaz4zlss1b8zszn2bfh-python3.14-pytest-ansible-26.6.0 \
  /nix/store/v6bmvwv538s6wdrl2zyz5n4cj92h02z3-python3.14-ttp-0.10.1 \
  /nix/store/sqab3kvhqzbf8y2p0hmhxmghy5m0km6n-python3.14-molecule-26.8.0 \
  /nix/store/vp2jsi1669974lm0nvf4c2nq0sanjd41-python3.14-ansible-core-2.21.4-dist \
  /nix/store/58948yg5nf8w4m6agbz3pfl5k815zys1-ansible-doctor-8.4.3-dist \
  /nix/store/2kq35p79iin1ajjaa660qqmwgxg9vmbs-python3.14-molecule-26.8.0 \
  /nix/store/il0mgg74v4zw0kazxr8qqzycpy7kam2v-ansible-lint-25.8.2 \
  /nix/store/jn4hvwd667nzmgic3m23a03lp294jb2v-python3.14-ttp-0.10.1-dist \
  /nix/store/g1niydrid8rncn1vvnbqixajliwdx712-python3.13-netutils-1.19.2-dist \
  /nix/store/2mhgsbzw4paffrhzqkrrk1sb738z88ws-python3.13-ansible-vault-4.1.0 \
  /nix/store/5d49ci02scw7k026gk4ny8r05a9y0p00-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/jrsqvlk9n4jsyhmw65z79wfw2lxd63pw-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/g0rsp3pkb8zcsph6s15rva7v8q5910dw-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/a6iszir9ips0c8k3hi30iqjd23bs0asn-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/x0ib9gdfn85vn0njmfy7gb6ml7ilma0k-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/carp2lqhna1hq1anvs5xw9sdqpc80xdh-python3.13-molecule-26.8.0 \
  /nix/store/m9gzw9vqjp9y0nwqaaiqlmf26zgmpbi6-python3.14-ansible-core-2.21.4-dist \
  /nix/store/pf7mky745ibx7b51cl1nc18v58np4nh5-python3.13-ansible-14.4.0 \
  /nix/store/j7mqcsn9gjj6r6vvmp90pn2h592l2lzh-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/sg08qkq8k5fpq5ayy62zs99nbnp6y751-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/lffs26w23r2qayqn4apxa0ciwmcz0xdk-python3.14-pyinfra-3.9.2-dist \
  /nix/store/hip9cnp1a2cidrg84y74ybwvlhb2pkmy-python3.14-napalm-5.1.0 \
  /nix/store/w1fy5d5ffda5j0gjbxl29x0hdkrwqxnk-ansible-lint-25.8.2-dist \
  /nix/store/vs90661058s14fyiacm5633v0a9z383s-python3.14-ntc-templates-9.3.0 \
  /nix/store/pm4nnkjkbrnvlnc7msvff4gxc7p7q7zf-python3.13-dynaconf-3.2.13-dist \
  /nix/store/lc2ph1il8jipndqqqpn1162fp6yj4vxb-python3.14-ansible-vault-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbinwhd2h2aqsd4c7izh9vmahyhyp98d-python3.14-molecule-26.8.0 \
  /nix/store/a3adj49f8wskzdqcnlap3d3cj44jkzdf-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/wgpmd9vb16izr4m9wlfyjhy0ncvmzx09-python3.13-ntc-templates-9.3.0-dist \
  /nix/store/j51lbqp5aqpcaxa3ll6x84wan7wvzb2v-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/d5f1xig9lq6pvxlmdr0qlfdpk7pw4qz6-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/hqjxqabcfav0m65zjzvxd14zslzm7bv1-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/gjnx0hx1773cfwamhyxj43n2wnn71gk9-python3.14-napalm-5.1.0 \
  /nix/store/nh4cgwng60j2jgizv2qh78p6ri3p7dw7-python3.13-netmiko-4.7.0 \
  /nix/store/g59a3swi9j6ijjgf2hlhc0ixhrbq1qd9-python3.14-ansible-14.4.0-dist \
  /nix/store/25bxl5d1ckpnzhkzs2lbz2vb4hxypn85-python3.14-ansible-core-2.21.4 \
  /nix/store/pzv10bsqv9mmk9svg2mbr6fhcc27h1y2-python3.14-dynaconf-3.2.13-dist \
  /nix/store/6rpmj3snpqqcy4a3zz8ir2a6d8n3lfdh-python3.14-ntc-templates-9.3.0-dist \
  /nix/store/qa54jxmsy9f9llzhc0sq60d3mb88ckag-python3.13-dynaconf-3.2.13-dist \
  /nix/store/1y4vhscigjkj5p0xilv03vm2i0jgxr23-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/w1pwn9zcjkpnxa9m44w3w74d648680qb-ansible-lint-25.8.2 \
  /nix/store/8ix3p1mfzkga11s6pldvb0w37hgkl9nk-python3.14-napalm-procurve-0.7.0 \
  /nix/store/v6rx15nm8b1sws8y37j3zpxsj2zj1i07-python3.14-napalm-5.1.0 \
  /nix/store/89668k3da60km0kd8x5fnyydsq55ylvd-python3.13-ansible-kernel-1.0.0 \
  /nix/store/dlmlb4088an8d1a875ls2m8ndiv7wgl2-python3.14-molecule-26.8.0-dist \
  /nix/store/g70qh67jg47cv5g8c7ixrrrgjfv23nxp-python3.14-netutils-1.19.2-dist \
  /nix/store/33is52inl3d93l8dz3lv0qlyg3k6j6aj-python3.13-netutils-1.19.2-dist \
  /nix/store/4znqy3a1dqv6hbxazbhb8iwpn0jjvymf-python3.13-ansible-runner-2.4.3 \
  /nix/store/0ra4q7j9ni06nvddvm0ip2ma3ga5l5rr-python3.14-dynaconf-3.2.13 \
  /nix/store/gbqzwfjinji5bmlqilcvlmvqdg8iwykp-python3.14-ttp-0.10.1-dist \
  /nix/store/aghyqq09r42hcf7ryp9sjlr0d4c1kdsl-python3.14-ntc-templates-9.3.0 \
  /nix/store/5rqri03gk5ypp9sfyx5bq4pqvj2h05w4-python3.13-junos-eznc-2.7.6 \
  /nix/store/cs04v2h2qmgi70hiwl1gy5xrv0sp9p9b-python3.13-ntc-templates-9.3.0 \
  /nix/store/ywc6dlfd7rk9xk747prmp6ylgd8jdg3z-python3.14-ansible-runner-2.4.3 \
  /nix/store/bid82mgwj2ldqyj7wa27z0617ib40v4l-python3.14-molecule-26.8.0-dist \
  /nix/store/ba48qirrsgfcznkcdzqn4qp0jsrfx18i-python3.14-netmiko-4.7.0 \
  /nix/store/2ripq470zdpbsk3q1sfky69bq7yibvp0-python3.13-molecule-26.8.0-dist \
  /nix/store/imx6cvyyk7r5qvrwmwp5y1s81pb8pb8w-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/6n6ghr5mqw7f1p2s7z2dzj6jl37jli5d-python3.14-ansible-kernel-1.0.0 \
  /nix/store/wr8pzs65pbdrf4f5gs9v891mcv1q0367-python3.13-napalm-5.1.0 \
  /nix/store/d9nrx5sasxchvzh8m83fmsbxdjici7lj-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/5q5sxdi5ia5n8zpgsz3iqkj1nki4pj6v-ansible-navigator-26.9.0 \
  /nix/store/yqcc2928nxjdyryq6qcmqk0q11x3w0mc-python3.13-ttp-0.10.1-dist \
  /nix/store/4hci2ysq75bgdsxghd2f4j6jdq5k7xpa-python3.13-napalm-procurve-0.7.0 \
  /nix/store/x2y47dd8n6c3c4l5scczwkpy7098zz76-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/1k775ymakmys20xyw7rwvz27jyx8z3j5-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/0wma3lv36n05jnj77ccxnh85dyrl8pz3-python3.13-netutils-1.19.2 \
  /nix/store/ddp6v18ka43qbignz99fwsn8hhwkikfm-python3.13-netmiko-4.7.0-dist \
  /nix/store/fglm5b7h1q1fq5b568ziyj5d19i8m9ms-python3.13-ttp-0.10.1 \
  /nix/store/w41rzgzzpnsn0iwlrykg67lv6h2zc352-python3.13-ansible-core-2.21.4-dist \
  /nix/store/c2g8ippwmllwhzzcckg7jcvd20kzyf1j-python3.14-molecule-26.8.0 \
  /nix/store/xf6p5h7l86mj1cpdfmwddy8vaja6jkp7-python3.14-ansible-vault-4.1.0 \
  /nix/store/v08hi77yjclv8pcxr2z3ll0kqvdcxfid-python3.14-napalm-5.1.0-dist \
  /nix/store/kgx6mzcc8flwsrx3lb7x72w0ff5vy4x6-python3.13-ansible-vault-4.1.0 \
  /nix/store/wbl6y596gqzxjk5s3ihkgam28sf4jf1n-python3.13-molecule-26.8.0 \
  /nix/store/ihvh41v0h0i325zs27h2bhyqw3p9dmwf-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/7d91dpd8abvxmmvrpiy5fhqfz97bz1ms-python3.14-netmiko-4.7.0-dist \
  /nix/store/4i3wfzq66spqhk2l4hgfq4kzs8i2vwd6-ansible-doctor-8.4.3 \
  /nix/store/7cxb4yqkkhk3ybn5gnrzr9fdqh8br8sy-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/zblqb3spqs74v9w8zlfg3y6f93yk00k5-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/kg33qazdxm5r9cx4wkhlmm3sni5xc9xw-python3.14-ttp-0.10.1 \
  /nix/store/5xjii627xpz11wj6ad3n0rqpw2n9bp7d-python3.13-ansible-14.4.0 \
  /nix/store/vqkw3px26rkvz925lg8xmds27vx9bi53-python3.14-ttp-0.10.1-dist \
  /nix/store/0x2cwzxpqbqn9qvw4ijpd4jwf50jnp78-python3.13-ansible-compat-26.10.0 \
  /nix/store/s1xsjg1yshgkdpirhrg7x7iahsrcrylb-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/n6hyqv8yv18ik6alcsq19wvjayfjgz88-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/c012vl6yqb8rbiksnivhpp9kjrzxycrf-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/b0d7xa9wiznwmjr12lpslng43x7dn245-python3.14-netutils-1.19.2 \
  /nix/store/9rzyahys6hn4k7f3d54ym8hs6zasdghw-python3.14-ttp-0.10.1 \
  /nix/store/q8bzd9pmy7d0a9d01wfa2jghjslljapz-python3.13-ansible-14.4.0-dist \
  /nix/store/2dxpvrg7hwv6acf5z1wsypam38dl8c0g-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/v28cf7wxd6lc2gph0516md1aklc8wahx-ansible-lint-25.8.2-dist \
  /nix/store/scsgrjlqwqk94ngi0a6b1ry9gqbng9nr-python3.14-ansible-compat-26.10.0 \
  /nix/store/5vbb9kl89vjykmy5rg1xwhjbrp80xdib-python3.13-napalm-5.1.0-dist \
  /nix/store/mk5kp93w9i14adfc9507lil3vfm2gggs-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/3qg3cay8ygs103f7zx66hzfx9mppqi3x-python3.14-junos-eznc-2.7.6 \
  /nix/store/lzmz2iifbj51v0j661cbl0wkmrvqjqd2-ansible-navigator-26.9.0-dist \
  /nix/store/45r2av7sn6hdq0ns2q0mbzadwy8m6cch-python3.14-ansible-core-2.21.4 \
  /nix/store/518y1m3z6yjzi6kqcrb5fdhqiixnarq5-python3.14-napalm-5.1.0-dist \
  /nix/store/a5q5qdfjrmgy65s7pakhi3hyfx5i7a1l-python3.13-ansible-core-2.21.4 \
  /nix/store/75959xgkkrjbspqlb3ynsc855m79bcmg-python3.13-pytest-ansible-26.6.0 \
  /nix/store/j44dlycavpf77x25x0yazfzxd52z22yb-python3.14-ansible-core-2.21.4-dist \
  /nix/store/2s838l5h03sd7nmygbyjsxr4gy2v8h5w-ansible-doctor-8.4.3-dist \
  /nix/store/zhlxpq0kw59l1cx261w9p2yfzd672df2-python3.14-pytest-ansible-26.6.0 \
  /nix/store/clvjb0fwfbpblz600mxgiv4vdr1150n5-python3.13-dynaconf-3.2.13 \
  /nix/store/89haxm0bbpl6sipvdk3dqkvxmxgz6prh-python3.14-ansible-core-2.21.4-dist \
  /nix/store/6f08z6b6snv96n258500c665xvcx5mdj-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/xkjs3yj1zrvibm63fc6zwz2bbwad49iz-python3.14-ansible-14.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 50 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- peering-manager
- pyinfra
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-vault
- python313Packages.ansible-runner
- python313Packages.junos-eznc
- python313Packages.molecule
- python313Packages.dynaconf
- python313Packages.napalm
- python313Packages.napalm-ros
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.ntc-templates
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.napalm-hp-procurve
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.ntc-templates
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- scap-security-guide
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- bbot
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup

  :white_check_mark: 48 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- peering-manager
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-compat
- python313Packages.junos-eznc
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.ntc-templates
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.dynaconf
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.ntc-templates
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- scap-security-guide
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- bbot
- pyinfra
- python313Packages.pyinfra
- python314Packages.pyinfra

  :white_check_mark: 41 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- molecule
- napalm
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.junos-eznc
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.ntc-templates
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.ntc-templates
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- ttp
