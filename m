From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.8.0 -> 12.8.1
Date: Mon, 16 Nov 2026 22:38:14 +0000
Message-ID: <588865.c6931508521@nixpkgs.nixlore.dev>
In-Reply-To: <588865@nixpkgs.nixlore.dev>
References: <588865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588865#issuecomment-6931508521
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588865`
Commit: [`ef6c41fb2d8ce9b7bf84892ef7a3f0e082620e64`](https://github.com/NixOS/nixpkgs/commit/ef6c41fb2d8ce9b7bf84892ef7a3f0e082620e64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef6c41fb2d8ce9b7bf84892ef7a3f0e082620e64..pull/588865/head))
Merge: [`307aabfa1f3710665a000433c8723f8a573c249d`](https://github.com/NixOS/nixpkgs/commit/307aabfa1f3710665a000433c8723f8a573c249d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43960383101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f281ji7b9y0l8xnp8khawa6xqzl7wbw5-libvirt-12.8.0 \
  /nix/store/bs9kjn1f3kga3gllsw6q7wvv8574a7wr-calamares-3.4.2 \
  /nix/store/hq9yz127ws4wlnvpgrhyy85z1czyllzp-facter-4.10.0 \
  /nix/store/8wwf1llyzf1p9z3f6g72hj9ljm4nm690-zfs-kernel-2.4.4-6.1.192 \
  /nix/store/2wqlsfgham1g7gamx360l5saiyqwflpl-calamares-3.4.2-debug \
  /nix/store/pvw9498lsj1qfzlk5bni62h3njadx5ww-zfs-kernel-2.3.9-6.1.192 \
  /nix/store/dh5vxdqy7ijccpnanfzvgjfav8y9cr0d-booster-0.12 \
  /nix/store/ab8njyl15dc5pk1z30gh9v9lkbbigzxg-zfs-user-2.4.4-man \
  /nix/store/g932slny9yzqv25a60xmhgh1cf01y8a1-durdraw-0.31.1 \
  /nix/store/c77c802bw3nc126pmcysn7x5z49v9qr1-field-monitor-51.0 \
  /nix/store/z3s855g7x2rsq3sz70wfaqb7n6kpswjl-tzpfms-0.4.1 \
  /nix/store/f4z5il0f65zkx5rvn6w44aq5i1i404z9-zfs-user-2.4.4-man \
  /nix/store/pjy23gb4i738zslw31zpl42k2q2p3mza-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/5w7frmhn7fj311gq0y24hviy45p8lw57-partitionmanager-26.08.3-devtools \
  /nix/store/141481rqkxkrw507s9z5swvw740jhlr9-zfs-user-2.3.9 \
  /nix/store/5rawb3b9w48gr0mrdjcp1nk6fxrsqw50-zfs-user-2.3.9-dev \
  /nix/store/viridkr00x6lp9iljmksk339b8c9g8ya-calamares-3.4.2 \
  /nix/store/dmgdnsv3z7y3zjbj8nis5qdqldckf2p8-diffoscope-339 \
  /nix/store/7nq319dz0cdikg3an3598r6fidfnjif2-libvirt-glib-5.0.0 \
  /nix/store/axm4jjby3l159b3yfxiiaxy3a9maa6jz-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/khn7i0w4b2n2yrfk2gbzwlql7fda5zxr-zxfer-1.1.7 \
  /nix/store/isiz0h9rx1mr8i8838ybaq8kyglanvjg-kpmcore-26.08.3 \
  /nix/store/jdb9bdn2d1nx4ks2nyvryjnxnaadllbj-fastfetch-unwrapped-2.71.0-man \
  /nix/store/871kpmzkmbvf36ihn42ljdz61anipcli-partitionmanager-26.08.3-debug \
  /nix/store/zbi1k4r4z9az94z90kkvh5kgmqkyvnw4-appvm-0.6 \
  /nix/store/6bvbj95gnsj9rq0jbmnlq14b2cncb4v5-python3.13-libzfs-2.4.1-4-dist \
  /nix/store/cavh18lbyclsk19vyh9arr9z8ris3b1v-zfs-kernel-2.3.9-6.18.63 \
  /nix/store/l54jh2qk9l1dz8qlx2icv85idm4vqq8z-libvirt-dbus-1.4.1 \
  /nix/store/708ddqx5ydz4qbzps9bhncn8ccf3zq74-partitionmanager-26.08.3-dev \
  /nix/store/zi9n5wbaki4r76zdwq8lvxpszpc0lmx1-python3.14-libzfs-2.4.1-4 \
  /nix/store/z0pdpg78mhhglv21f5z0j8vi4gbmh2jk-zfs-user-2.4.4-dev \
  /nix/store/97qnp3rfgzga411fr27j3kkznh411vxc-zfs-kernel-2.3.9-6.6.162 \
  /nix/store/9dchs5qb4rsa8gscylz4mg469gv9bdm4-sanoid-2.3.0 \
  /nix/store/nr59mnhvpnmvj2g0zhlgn73a3rnqhvnv-zfs-user-2.3.9 \
  /nix/store/j1ni1jp863zkipl2fsbi5690mgm1jszh-collectd-5.12.0 \
  /nix/store/p26l4fd0x2w8lydn3dg128rn5axcxgw8-zfs-user-2.4.4 \
  /nix/store/vk575spvml8hm6n9j44cbdf8v8m9qcrj-zfs-user-2.3.9-man \
  /nix/store/iwnjy08bc0za0w4fkgmhbswz6a9p0lp4-sysstat-12.8.1-man \
  /nix/store/891rxrxiii89f8nfp1ssw71qnygfgi0x-diffoscope-339-dist \
  /nix/store/vhx3h067fwrzqnlbm43g28fcfmqsn6qp-check-zfs-2.0 \
  /nix/store/a07jzrmynyklp88bf4y1hdiv1p365smk-zfs-user-2.3.9-dev \
  /nix/store/4fcawbbg1xi1nckxqg6a90wdpzlwggwp-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/lpnrdm17bkdk6m475d17hn83mq73r6gb-libguestfs-1.56.2 \
  /nix/store/mvrsmk89114656ljn4l20arxk6zwv61m-durdraw-0.31.1-dist \
  /nix/store/q6bp3lzhnjcy8p48apmv82g475klvby7-zfs-user-2.4.4-man \
  /nix/store/cbcq8r6a767hm4wvdqvgg7dzajf2pr7q-partitionmanager-26.08.3 \
  /nix/store/sg9gv3crg76xr40w0k0swg8nw0cyk60b-libvirt-glib-5.0.0-dev \
  /nix/store/94qxys4nhzjiih39faj6dxr9f1qcf9py-hw-probe-1.6.6 \
  /nix/store/4s8va7ps93zrdgcig1k4dmb5mfbk5cyi-zfs-kernel-2.4.4-6.6.162 \
  /nix/store/nlb1xhaq7ql1zqfxgw0dds6ij27sybpz-virtnbdbackup-2.53 \
  /nix/store/9302hpp8r5kdbfbimabi9xd2l5zwh0mi-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/nd8nhms8x9cnj87zgaa0xwdwmsh0ixlr-fastfetch-unwrapped-2.71.0 \
  /nix/store/zh3q2fh561h4nn736yrm8h2fg0387rai-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/ih008pflgwpm8h0q1ivfmbmmdybhn2za-easysnap-0-unstable-2022-06-03 \
  /nix/store/sl5zkrn35y8ry7rhvw4nifp1s9c9nd68-zfs-user-2.3.9 \
  /nix/store/755kzyrw7masp5llx6cg1clpjj2innl8-calamares-3.4.2-debug \
  /nix/store/1animr2cpa3b8ivaqf7cqd9hxsirv6fc-zfs-kernel-2.3.9-6.12.117 \
  /nix/store/pf6i1v3ibrhw43zx1sym97sqclw05y73-zfs-kernel-2.4.4-6.12.117 \
  /nix/store/smd9ibqblp21qj24c25j5va4chqb68fd-python3.14-libvirt-python-12.8.0 \
  /nix/store/w2virp8mcd7sj7djpickmhwjwnm3rm80-python3.13-libzfs-2.4.1-4 \
  /nix/store/bhfi2mcl5c97vhlx72ilr6chzd42y28b-libvirt-dbus-1.4.1-man \
  /nix/store/wpq8jrd1drw9ybvkqijrl2irmaxbqw98-libguestfs-1.56.2-guestfsd \
  /nix/store/24zdy1p1jcrz7jg04a9jg3hif142qis9-minikube-1.38.1 \
  /nix/store/c3frwbld2lgm94fs5ylwz7vh55kny5qz-kpmcore-26.08.3-dev \
  /nix/store/4van00daykyja8r8qww9jq9ymb6w9xfn-zfs-user-2.4.4 \
  /nix/store/s99bzaz5g7b3m31jv75cw719v6vyjpzf-python3.13-libvirt-python-12.8.0 \
  /nix/store/1pb9wcn09nc34k37b816gdr29gpch6lj-virtnbdbackup-2.53-dist \
  /nix/store/pbliyqmv55arc599wxf5bvzpvp90y2cr-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/vgx4wddvc98r4lcfc3kablpxlhklnrcy-zfs-user-2.3.9-man \
  /nix/store/yhizvsb31rj1cmj6kay1gnscb5bqnf43-kpmcore-26.08.3-debug \
  /nix/store/yb1wnbp5i7z10qlm7njmir1az4sivd02-virt-top-1.1.2 \
  /nix/store/y1v649dkl1pywwmmcmbchqcfiw5d230a-libguestfs-1.56.2 \
  /nix/store/0232m8n1hcbnd092wsf2s866gyfq6ll2-kpmcore-26.08.3-devtools \
  /nix/store/6hzbsz48lh7fgq9ni1c0lbnygk67jhcb-zfs-kernel-2.4.4-6.18.63 \
  /nix/store/k8qpfnbx05z79q52fwc2pf84lmpbk0s2-librenms-26.10.2 \
  /nix/store/5j1m1mk43bh11g7ldij5hi3fjj08qh83-sysstat-12.8.1-doc \
  /nix/store/mjil78zvhcj0yka2ish5w4x0hc3yk8q8-zfstools-0.3.6 \
  /nix/store/n6bylga858nfimmhzw3bavx5rcllsr2p-zfs-user-2.3.9-dev \
  /nix/store/dsz45qf1rcv3czzsxsmfv3zvrl6zykz2-fetch-2.3.0 \
  /nix/store/9v4x9mbvyphd5s5fr4c14ng43092bbjd-zfs-user-2.4.4-dev \
  /nix/store/mmp70790486b319x89bnwkrrxiwjnah7-fastfetch-2.71.0 \
  /nix/store/xm96zpw8cwvfjiws95fbjbk1shns2lqb-zfs-user-2.4.4 \
  /nix/store/fkbzkmm3d3wxmxrqbrbhxzr9m39j0m7k-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/cf8s83jzanwppr45mxwdxzqa2yhci5r3-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/pn1haams0q82bmarqj7pkabb8k7ah5d0-virt-viewer-11.0 \
  /nix/store/yhrxwx5rw3cxw20jr9ywwmwgmjhq12dm-zfs-user-2.4.4-dev \
  /nix/store/q4v2mzdmplz7bfqdbmxiymijalhy1f3i-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/rnyrhcml6fpmyi94cv61p4nskzwflcn9-diffoscope-339-man \
  /nix/store/956kj1b9igxcy9rv92ir1z4a8bqalnh3-libguestfs-1.56.2-guestfsd \
  /nix/store/c0ckfslr5yl5a7jfwzla3cp97jyxhnsz-virt-manager-5.1.0 \
  /nix/store/x76g9a18df0z1r3x81za6v1ppfsyila6-python3.14-libzfs-2.4.1-4-dist \
  /nix/store/lyny6xi87ways64ivnglivkygzr2wphx-sysstat-12.8.1 \
  /nix/store/j4id545w7hqirxj3im9diy0h3m7d513z-virt-v2v-2.8.1 \
  /nix/store/zdcc7p13jd0y2njhgf78za78ip2xy7hp-zfs-kernel-2.3.9-6.18.63 \
  /nix/store/3sn4fm9iwh38ifgv5513ijs48alp1jpq-podman-bootc-0.1.2 \
  /nix/store/02381ly310vixcf0nmrhnjc5c971gprj-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/f62gdrc5bxpil21xg67xka5ls1z32fkp-libvirt-glib-5.0.0-devdoc \
  /nix/store/gq1vd76qc2pyhzrd1wi0m7icb1pm02bz-zfs-user-2.3.9-man \
  /nix/store/vcdrpch4i6n1qk0ab2xnw0ki4zwpy5p6-zfs-kernel-2.4.4-6.18.63 \
  /nix/store/jdb9bdn2d1nx4ks2nyvryjnxnaadllbj-fastfetch-unwrapped-2.71.0-man \
  /nix/store/hnrawjy5d9v5wii4dsc3ggf3wxw279d7-ocaml-libvirt-0.6.1.5 \
  /nix/store/zphpv97r4yd2hsrn3b4pixvn9jp7jfpz-vagrant-2.4.9 \
  /nix/store/k5vmbjspqi6l7cd2az31vjbj52cl25hf-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/5akrh9d1kfgfw8962570aiz24q01l5kn-gnome-boxes-50.0 \
  /nix/store/6ygb4d8ki5k48jg516sp82i2np06d6zr-i3blocks-gaps-1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rr8d93y33467nja618xngjcvrax11jr9-zfs-user-2.4.4-dev \
  /nix/store/c7y2kpiad2lj2bwssnqwa0xa9pa8gjx7-zfs-kernel-2.3.9-6.12.117 \
  /nix/store/16faybwrb5r660ick1smdmgn83a6nw6b-zfs-user-2.3.9-man \
  /nix/store/mfqis01if96v04xw878wvdp1gzr691fm-diffoscope-339 \
  /nix/store/aqgy21spxivlx8n2mppl3a5nlaykhvhj-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/1hsl9d3x1lz8gi93y7bsvn5hnmlgr5rv-sanoid-2.3.0 \
  /nix/store/80d7ipr1rzx5brrigp1w3z4dgjg68z51-zfs-kernel-2.4.4-6.12.117 \
  /nix/store/26jdzk895p7w9q3mjrcdhgnjdrsql0hp-zfs-user-2.3.9 \
  /nix/store/j9b1qv03a0xf5myp7542sqpmcqk36zdn-tzpfms-0.4.1 \
  /nix/store/58hvq9949dmbcd9bblq2f6d165bm0j24-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/5galknr1w0hzbgqmdi3zf7r230717wj6-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/qx53580y5gsah4sqmxli8gj9p95yi2jg-ocaml-libvirt-0.6.1.5 \
  /nix/store/j6yza43zdy67g0kd827ksa1icakcf5sc-python3.14-libvirt-python-12.8.0 \
  /nix/store/bb6hbkj04fxha3ai2n4sivkbxr2ad85n-libguestfs-1.56.2 \
  /nix/store/lawjxq1qjxqa5insyybgy0i0wzjpnliz-librenms-26.10.2 \
  /nix/store/zywkrdng948lxyclnfpl3qy202w6a133-calamares-3.4.2-debug \
  /nix/store/mi7yir2cfrah65x6sdjnv3pagc9b04zg-zfs-user-2.4.4 \
  /nix/store/zcg63x3my6agm356zpw7v9any3d396s8-calamares-3.4.2 \
  /nix/store/fwvvj5a9dr8ngbjsrfc8n19xdh045v7n-field-monitor-51.0 \
  /nix/store/ingnb496wrr55gij445id65q2hiy8q1y-partitionmanager-26.08.3 \
  /nix/store/7yxzqzsv6l5r0920bhs9awwp13ybfssh-sysstat-12.8.1-man \
  /nix/store/b3kl13gk285himjzidrgv3dnkrbd2hqi-facter-4.10.0 \
  /nix/store/6zzvq0rvgl6s04xhchy4dkhf5x5hva63-zfs-user-2.4.4-man \
  /nix/store/jighfj86k0in8r5g4p457a7s6pi32ncl-zfs-user-2.4.4 \
  /nix/store/rfdar6jpa9ndgyhz2k7kya002c7cj3h1-zfs-user-2.3.9 \
  /nix/store/pf2da6nn2gx25b94g33gs0xcmdbqr8sk-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/dj215m0qmhylk6kf2kd5d8gp3p8mj7vj-zfs-user-2.3.9-dev \
  /nix/store/kq55x63fhi3d5mmg2mykfb65wrkjc6mm-zfs-user-2.4.4 \
  /nix/store/9z22fsg2vjy3057662wp1s8in0xkcad7-sysstat-12.8.1 \
  /nix/store/ndin3zm7wm16giyvdy535kj51h5d94hc-hw-probe-1.6.6 \
  /nix/store/s18k8crwb5d4scd3r36za63i9pa3sh7m-fastfetch-unwrapped-2.71.0-man \
  /nix/store/lp2449a9dpzwm65v5n4chpprj9jjyk21-zfs-user-2.3.9-dev \
  /nix/store/b9j5c9s7klfakcyyjiwq6qgjh7xkncjy-calamares-3.4.2-debug \
  /nix/store/frq2ab9cbc1y2aq6ixc99kv4ggn1afrc-virt-manager-5.1.0 \
  /nix/store/g6sz5hls5c6rf2vyv2lhks15pa4mqgys-zfs-kernel-2.4.4-6.18.63 \
  /nix/store/jj14yr9hkq9wj56r9pld5xkxr81dd08p-python3.13-libzfs-2.4.1-4 \
  /nix/store/gb4g9kzzy1h24lnjkrl6fr1zlz09a8x5-virt-top-1.1.2 \
  /nix/store/dxxld6gjmmdxifpzc9k2dzwv8373wlw9-partitionmanager-26.08.3-debug \
  /nix/store/zjn1cnc925il2bf86q303jm7wp0dlx9p-libguestfs-1.56.2 \
  /nix/store/vcw1688x1x9s4b4rpn9ih617hwz1mv74-virtnbdbackup-2.53 \
  /nix/store/rqrdwvrk6h3ikcz04gc6v8f7qs585zc5-vagrant-2.4.9 \
  /nix/store/d5wjsc95b9b6biq2lxsq7kc3p4fn3dyk-minikube-1.38.1 \
  /nix/store/12sbps2jfg40z1f2a9kqy1ys8pfdaw98-libguestfs-1.56.2-guestfsd \
  /nix/store/a8774l88ixdya577pxwkf9k1whgbp297-kpmcore-26.08.3-devtools \
  /nix/store/2xd5bb6sb3mfxs7r1bb3mrmas9bzrqxy-python3.14-libzfs-2.4.1-4-dist \
  /nix/store/bdj5v96220flfxbncz1q828jl4xi1hi5-fetch-2.3.0 \
  /nix/store/rgiava6lr89p1j0b00alnpj8jxbgshkf-fastfetch-unwrapped-2.71.0 \
  /nix/store/6v8vjaiw035c8ik9nnpz8j4ff4kk5ag9-fastfetch-2.71.0 \
  /nix/store/n0b85rf5nkx7j3qdilpmsfgrcikzdh63-zfs-user-2.4.4-man \
  /nix/store/pvrpwgwpaqk1pldr9fzb2354a3yrj27l-sysstat-12.8.1-doc \
  /nix/store/bvmb4f2v0wd61wl61f1h96qhhywg5mnh-check-zfs-2.0 \
  /nix/store/y5yvcm12jybzv35hnr9lq56w8cp8vzad-libvirt-glib-5.0.0 \
  /nix/store/qi5vvd6zar92xhqw3n34xjyib3vq9smb-libvirt-dbus-1.4.1-man \
  /nix/store/5wicgvpdpwf66hs9qvpfzqi5sfw4r0pz-virt-viewer-11.0 \
  /nix/store/1vprhcyqa8n0nd19dvylc31j8jhfylm7-appvm-0.6 \
  /nix/store/lvawilmd3rk8bxxbv1mqcbd4ih4vkih5-libvirt-glib-5.0.0-devdoc \
  /nix/store/3q8k4x7j9zk4s9wd2yvmlaj0b248jg78-durdraw-0.31.1-dist \
  /nix/store/a4s4wl6r69xk7jvxbqzijlsslvlx0bl5-i3blocks-gaps-1.4 \
  /nix/store/36nx9v7vjdr81krbvax6a7k7s1whkjfb-calamares-3.4.2 \
  /nix/store/kfkm4z52fsnbzy353x68gsgxyqmj368x-zfs-user-2.4.4-dev \
  /nix/store/nyzysi6h4mwa8s55fbafmhxx03r3dkp0-zfstools-0.3.6 \
  /nix/store/f3m7dc7x4hxqzbm901lh2mpl2fcv1iw4-partitionmanager-26.08.3-dev \
  /nix/store/yl0h4d994fkmf1hzlpx1xx12yyx2n8m9-zfs-user-2.3.9 \
  /nix/store/bs1mb4whp2axa0n31bpdaxhcnlbzlkdr-diffoscope-339-man \
  /nix/store/k8i4vwa61hkyj1jbgli4r7j7n0a0gfx7-libguestfs-1.56.2-guestfsd \
  /nix/store/zw5f1nfjdpig527qznabsgbyabdqw4ya-libvirt-dbus-1.4.1 \
  /nix/store/klyi7czxzndg9qn3lnv0kj3sdlihadj6-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/cn4dhjfdclw8nm7virs1lib6n4bbwk94-podman-bootc-0.1.2 \
  /nix/store/s51lmrvxfchhcqjm0szq152d3zyn7w02-diffoscope-339-dist \
  /nix/store/9jlr7qynmlk83x22v5827cyp514vszs9-easysnap-0-unstable-2022-06-03 \
  /nix/store/ihba2gbxybxyrbxpw6v79kryx8gc7lk0-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/8p3g7qlc77vvxp0mzyracjl3sb4ygfpp-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/vbj8ccnnk0dx0f9wgy7dga85p1i6k7q1-libvirt-12.8.0 \
  /nix/store/qp2305135wy1gz5171610yk2r2hcspzp-python3.13-libzfs-2.4.1-4-dist \
  /nix/store/r5sa4rrx4gfiywdhkf5z2iss1gbzm33g-kpmcore-26.08.3 \
  /nix/store/vnvlymw4b0rirfp2sz1vbg3q81355xnc-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/mwgpwa9cak0g08pnrcpy4mg7ijsynk8z-zfs-user-2.3.9-man \
  /nix/store/b313ppzlsls300knhc9cjn7xv4hfcvxj-zfs-kernel-2.4.4-6.6.162 \
  /nix/store/yplmlcrsj2vm4vjvvppi9yhg0hr38xns-zfs-user-2.4.4-dev \
  /nix/store/1ghwxpjglb578iy36fm83sl1jnyj9f62-libvirt-glib-5.0.0-dev \
  /nix/store/s18k8crwb5d4scd3r36za63i9pa3sh7m-fastfetch-unwrapped-2.71.0-man \
  /nix/store/b3alkfwcac8bn2fill04ciiskyq55l6q-booster-0.12 \
  /nix/store/kssd8gigl30x97k2xwhdi73a6mban1vv-zfs-user-2.3.9-dev \
  /nix/store/lwgrkgl8lm25zx8gincr1fq8d4s5ybws-zfs-kernel-2.3.9-6.18.63 \
  /nix/store/c8sly14bpx3kmi6qmaw2rqkymm6dxm8b-virtnbdbackup-2.53-dist \
  /nix/store/a58p03bmfv9b9zx5jqidbbqxhpdllr0m-zfs-kernel-2.3.9-6.1.192 \
  /nix/store/1vcpzf6mgpsp224vc8cbf1axwk6rf60y-zfs-kernel-2.4.4-6.1.192 \
  /nix/store/q42pl9n62j8p15abd4id410098hp8qa6-kpmcore-26.08.3-debug \
  /nix/store/kbb5k9k7m1lqrghjqbf3f24njqwikcm9-python3.14-libzfs-2.4.1-4 \
  /nix/store/6fja19vcnp6kw9hd2f3cj3princajwr7-partitionmanager-26.08.3-devtools \
  /nix/store/ysq75cf2yjj5a4gklbs5yx9yg4wbjkih-python3.13-libvirt-python-12.8.0 \
  /nix/store/vhzj5xas0qhvzqrzcz7m46k70y7v11c0-durdraw-0.31.1 \
  /nix/store/sqxs4pl4kndpm2jc0g4pr8mnh764ml0y-zxfer-1.1.7 \
  /nix/store/bxl9mrdl0m40bs5604p3xlkkagp0ksfl-zfs-user-2.4.4-man \
  /nix/store/i4cnwqg3ayd0la52crqrfqdq8q69iyk3-zfs-kernel-2.3.9-6.6.162 \
  /nix/store/wbqzdxlpfik7872diivg9psvjvxwr93y-collectd-5.12.0 \
  /nix/store/nli1shz2hq1aghbbx00bhjqfjafyjxl4-kpmcore-26.08.3-dev \
  /nix/store/96mg8wl9g9sw5lmcr391g01ksjdn2h59-gnome-boxes-50.0 \
  /nix/store/4rgnxd2j5lvxf4y1202v68lyxijp5xyf-zfs-user-2.3.9-man
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mgmt

  :white_check_mark: 65 packages built:

- booster
- appvm
- collectd
- calamares
- calamares-nixos
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- gnome-boxes
- field-monitor
- i3blocks-gaps
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python314Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- hw-probe
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_xanmod.zfs_2_4 (linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- minikube
- python313Packages.libvirt-python
- python313Packages.py-libzfs
- python313Packages.pyzfs_2_3
- python313Packages.pyzfs_2_4
- python313Packages.guestfs
- python314Packages.libvirt-python
- python314Packages.py-libzfs
- python314Packages.pyzfs_2_3
- python314Packages.pyzfs_2_4
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- sysstat
- sanoid
- tzpfms
- virt-manager
- virt-top
- vagrant
- virt-viewer
- virt-v2v
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- zfstools
- zpool-auto-expand-partitions
- zxfer
- virtnbdbackup
- diffoscope

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mgmt

  :white_check_mark: 61 packages built:

- booster
- appvm
- collectd
- calamares
- calamares-nixos
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- field-monitor
- gnome-boxes
- i3blocks-gaps
- kdePackages.kpmcore
- kdePackages.partitionmanager
- hw-probe
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- librenms
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- nagiosPlugins.check_zfs
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt-python
- python313Packages.py-libzfs
- python313Packages.pyzfs_2_3
- python313Packages.pyzfs_2_4
- python313Packages.guestfs
- python314Packages.libvirt-python
- python314Packages.py-libzfs
- python314Packages.pyzfs_2_3
- python314Packages.pyzfs_2_4
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- sysstat
- tzpfms
- sanoid
- virt-manager
- vagrant
- virt-viewer
- virt-top
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- zfstools
- zpool-auto-expand-partitions
- zxfer
- virtnbdbackup
- diffoscope
