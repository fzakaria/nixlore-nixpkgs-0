From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zope-hookable: 8.2 -> 8.4
Date: Fri, 23 Oct 2026 07:55:07 +0000
Message-ID: <555246.c6360239346@nixpkgs.nixlore.dev>
In-Reply-To: <555246@nixpkgs.nixlore.dev>
References: <555246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555246#issuecomment-6360239346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555246`
Commit: [`fa26a4cf6045292439cbc1855354fe2572db12b0`](https://github.com/NixOS/nixpkgs/commit/fa26a4cf6045292439cbc1855354fe2572db12b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa26a4cf6045292439cbc1855354fe2572db12b0..pull/555246/head))
Merge: [`b5f44d3d7f1749405af8dfda26c19836f435f531`](https://github.com/NixOS/nixpkgs/commit/b5f44d3d7f1749405af8dfda26c19836f435f531)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39918603017/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h8jfq7sqpiaj6c3z5y10jwl9nz7npx8s-python3.14-zope-security-8.3-dist \
  /nix/store/qx12zqx820l75da5c2i800dv8liall1d-python3.14-webargs-8.7.1-dist \
  /nix/store/34hl71zkwqkk0gcj7c6xh934vgsvrs8q-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/0m9dv3ny931v6hh2qqzvqqn9wg1zyxx1-python3.13-deform-2.0.15-dist \
  /nix/store/8666a9w3xw19zpyhz853v0489g9r81pj-python3.14-zope-size-6.0 \
  /nix/store/ri35m11zs8941dclx8vf370s2hckgv3n-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/b514v1jf04izsaxhmb8s5f9f0nqcw2pm-python3.13-pyramid-chameleon-0.3-dist \
  /nix/store/xmaqsn2fn93x11fvggvbrgzfzd3lrapv-python3.14-mailman-3.3.10 \
  /nix/store/74a36y3w3ilk7drh1mba6lryvbyf0hp2-python3.13-zope-size-6.0 \
  /nix/store/5xhw7b1dfrv5pahacvi8khd7fqhin75c-python3.13-cornice-6.1.0-dist \
  /nix/store/d8nxmmn6nab2cch2qmh8lrhavaggm0ki-python3.13-pyipv8-3.2.1 \
  /nix/store/a66ajiyhr111bq3frivci7g18dcink2l-python3.13-cadwyn-7.3.0 \
  /nix/store/jpm6c5a2pp59dbc81gzqi7f5nffycx50-python3.13-cadwyn-7.3.0-dist \
  /nix/store/gyjpx5zgan53kyxwl0iw5dmqkjagrm3v-python3.14-zope-component-7.0-dist \
  /nix/store/bxan8llfr4vfcr2vh344ynhxq3j9rjah-buildbot-with-plugins-4.3.0 \
  /nix/store/z28rl5c1qz0cmik5343qgryq28m8iip2-python3.13-pyramid-2.1-dist \
  /nix/store/csspg9f5na506cyhfhi5xr64g2jxcc3s-python3.13-webargs-8.7.1-dist \
  /nix/store/zn398m4a9bpg03bmbh6j3pak3qdi95fi-python3.13-zope-hookable-8.3-dist \
  /nix/store/cx1hch4qv7ssb5kvwv9l0bqs83haxj3j-python3.13-deform-2.0.15 \
  /nix/store/h58088s619wq7aigdl2631r21rkx9by9-python3.13-pyramid-2.1 \
  /nix/store/6f3iam2ibnp9y2b9nisqfs76d10prnff-python3.13-apiflask-3.1.2 \
  /nix/store/lv2083znp557lsggcpg8pb6fcz5hg7hi-python3.14-zope-hookable-8.3-dist \
  /nix/store/b8r4h30knipss1ndh58yqchygjlyj5cz-python3.14-apiflask-3.1.2-dist \
  /nix/store/3l9525w6l3k0y93im799qlrw5z5xl6kw-python3.14-pyramid-2.1 \
  /nix/store/3hd2vz4gmgfrpzdqq098g6zyb1150mxv-python3.13-slack-bolt-1.30.0 \
  /nix/store/c871swdjjqs709hx4npq9d151glcsrcr-buildbot-with-plugins-4.3.0 \
  /nix/store/il0rv9xyal25fkbz58sdjcksj8dsyymw-python3.14-pypugjs-7.0.0-dist \
  /nix/store/mllqnyc91jhcpx564pgfsaplcxbcss6i-python3.14-pypugjs-7.0.0 \
  /nix/store/nb4b1rc7jrk42xzj6fiz0qxrxh489cbn-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/b051w7x3r2h8nycdiwgnkb9agn9ryc5a-python3.14-cadwyn-7.3.0-dist \
  /nix/store/31vsjk6q2i6x2zdarj2vwdilxqqi33ad-python3.14-cornice-6.1.0 \
  /nix/store/km2i0253ar9g816gg3s2bkayjxk9989x-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/l72qd5zsaxqnmwx91mw0jx4ghq0sdzqa-python3.14-zope-component-7.0 \
  /nix/store/h6j9x8zyvyrwdvi7i7hivrn8bvxsccn0-tribler-8.4.3-dist \
  /nix/store/lxyg50g553as3hlamrda9ygirvrmddav-python3.14-apache-airflow-3.3.2 \
  /nix/store/18y13s8apqvzlxlz82pknqww1ay93na1-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/rvi0h2jz1zjqgkpik91hxnacvp5i4147-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/ndz5f280g8d7yl5a4cb8p1xka1vmjz9i-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/hw4n36i1qmqz4cbjmaw5pr7inc6g082r-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/xg7wnxpcw34rb7qaa7yk1y1nxyy3l58a-python3.13-zope-component-7.0-dist \
  /nix/store/kkx7r3ljpn5arr9ikg85n38y2x2dsnzx-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/zw1lw8gbyz58spv0hz40z6d56x9r6li3-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/dgdkkj3yy17xf4h2wza5h5hxmqgp5nwa-python3.14-svcs-26.2.0-dist \
  /nix/store/qkyqdhy4gy37swalisqlr5cxh7nl4jq4-python3.14-pyramid-mako-1.1.0 \
  /nix/store/66gn3b9s777d0q0pmv9w8k3ah7jjiskv-python3.14-zope-hookable-8.3 \
  /nix/store/c5k9l2xiqph5kj4wwlh807dqv1b293an-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/8cdl53jrac9d7ya4v8a5f0a2an85pkyn-python3.13-pypugjs-7.0.0-dist \
  /nix/store/ns8rbygpl6gl27n43cp21sawy9c066dw-python3.13-cornice-6.1.0 \
  /nix/store/wyf67xx47x32z8hyy3qcjnrifh10izlh-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/8yh6wkb186y3lrkm0lqawrfvydfvirzb-python3.14-svcs-26.2.0 \
  /nix/store/baz5diyck6vab4r2njrksbjmnfkxlg6h-tribler-8.4.3 \
  /nix/store/zli32hb11bqfxmzg45kkszdrs61sqqkn-python3.13-apiflask-3.1.2-dist \
  /nix/store/qclb6yq92ycpyzfqf52ss1h46kaaymnb-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/09wm1zcqs96988mi6iighywpmbv345ic-python3.14-pyramid-multiauth-1.1.0-dist \
  /nix/store/42wm6brk2gwra35rc0f009nnmdrxb49j-python3.14-cornice-6.1.0-dist \
  /nix/store/7pr1nc55mdx7xgz0587dcq6ffhh4ivj2-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/m64zj8spcrj0kjimby318b662z6005s8-python3.14-zope-size-6.0-dist \
  /nix/store/3sprixw4r9yjzwnzp5brxz0zkx4dxn4c-python3.13-pyramid-chameleon-0.3 \
  /nix/store/zbqjscjqlcwvy2vq9z353zahxm1j8xmf-python3.14-pyipv8-3.2.1 \
  /nix/store/lmyw3gsl4qxc85nlnwjdvdkijbn3ss1x-python3.13-webargs-8.7.1 \
  /nix/store/19av3wbl2ligf7bavnir1hddxkm655fr-python3.13-svcs-26.2.0 \
  /nix/store/9rl5cxgj7c61vafwl1vwm7a133ppb7ym-python3.13-zope-security-8.3-dist \
  /nix/store/p87cqqjsj6792is7dqp5x1k18wv3klq0-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/m30plg9j990ppnlispbvxn81d91126bx-python3.13-pypugjs-7.0.0 \
  /nix/store/45ngj1nwspbrp61pairswnx53kdndndm-python3.14-webargs-8.7.1 \
  /nix/store/pg84dnwyzp8mwx71bvjkp486s242cip5-python3.13-zope-component-7.0 \
  /nix/store/pm98shgwakjlnncliny2nnrg7p4f51ks-python3.13-zope-security-8.3 \
  /nix/store/csr69cvxmqr37znhsz12krr1vxvnrlns-python3.14-deform-2.0.15 \
  /nix/store/pdmvg1dwnssm9xrz06pll43qjc19974z-python3.13-svcs-26.2.0-dist \
  /nix/store/rxcrwcb0slnk7wd1jrmhdprnb4vfqmnv-python3.14-pyipv8-3.2.1-dist \
  /nix/store/xwb79zgjk0k09wlr8bsdgm3kj2v2vvk1-python3.14-pyramid-exclog-1.1 \
  /nix/store/wbzzsw60la5np8xksvvi346ayqqfl3nr-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/vd07pd170j886p833wvyixcq0d1cgf4z-python3.14-pyramid-2.1-dist \
  /nix/store/mwbay1gca5hcphpckm785vlq3hxjh0sx-python3.14-zope-security-8.3 \
  /nix/store/nxavy4vafzzdd96yw0g43rjc2pz3bbk1-buildbot-4.3.0 \
  /nix/store/00mllgdd9g7vlvf26ryqrfmswxjr7blj-python3.13-pyramid-exclog-1.1 \
  /nix/store/xlqr2qqh81fyrzn8cd4m7xh3fr55wprw-python3.14-apiflask-3.1.2 \
  /nix/store/s5x50qbsaqkngz2ha49i0hqg4rdkg02c-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/k753v7dpzff8whar334x0khjwy0l0j96-python3.14-deform-2.0.15-dist \
  /nix/store/6fhkky7d07sdq0xx59z2d2sc4b3g2yi1-python3.14-cadwyn-7.3.0 \
  /nix/store/8xnp4ssahfrzjzj0fcj97jd26cgyzdi7-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/0jhqdb19pfcxlr03b4g6myr6b8mmh16b-python3.13-pyipv8-3.2.1-dist \
  /nix/store/q606wsfbz48bzwi0ca96ndgk0gdjbbv5-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/f3rcs4wvw937c4qxi48jmnvg1mlydfp7-python3.14-slack-bolt-1.30.0 \
  /nix/store/g59j7wjz0j82jssp769d9gy7q1z2s65a-python3.13-zope-size-6.0-dist \
  /nix/store/nmf6gdvn0z9jf45mc2cgdysb647h65i5-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/7052a52hi26crlj70jci20yd8iy6b05q-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/p18rl3ilr6h5bgq4j7932gmhy7222w1s-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/7svffgw73l090lb5c5jbncfi8c2wh5c1-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/hqa77ckvsbi90gxzdg3d0ixnq14264sz-python3.13-zope-hookable-8.3 \
  /nix/store/ji49hkdba5gqqkmiq6ajin78n38ajpzb-buildbot-4.3.0-dist \
  /nix/store/5xdbz2qb1nkgd5j4cavk76r74r8yxkwj-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/89ll3a9kic22y9n74imdgjyidr7mwx22-python3.13-pyramid-mako-1.1.0 \
  /nix/store/4lk4gl392jcplsgklgkbkm362csq1ls9-python3.14-pyramid-chameleon-0.3 \
  /nix/store/63qqgdv3yl99m86r005qbv8d1nmk1n5l-python3.14-mailman-3.3.10-dist \
  /nix/store/jxyghby44mc7a9cfyhxk66rncmws7yg6-python3.14-pyramid-jinja2-2.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1hvdw216wwlm1df5ql6npawisl5468w8-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/vbga5wzsk8h8nz83x7g3dqazpf2aplxk-python3.13-zope-component-7.0 \
  /nix/store/rrj9f40b553n5f0zh4733pg77n7bpkf4-python3.14-webargs-8.7.1-dist \
  /nix/store/hp9a69inr6ydp6jakk599plmpk4klrvg-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/jkcdl05imhrb6qpm8g6hh6cy46xh465q-python3.14-zope-security-8.3 \
  /nix/store/kpyqd6sl9m6ik7swyd1v3004m7ak1gnx-python3.13-zope-hookable-8.3 \
  /nix/store/0cfap85459b3mp0ddi5bk0ziij060fb4-python3.13-devpi-server-6.20.3-dist \
  /nix/store/r5fn1xzwr47s1jw0h70px7cs8vgwzinh-python3.13-pyramid-mako-1.1.0 \
  /nix/store/ws3zazg2xh04i62kl0b3ggaps2mbf05w-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/v557pa1xc8x2ja1ijsd1c2m49ib82bdy-python3.14-deform-2.0.15-dist \
  /nix/store/gk5ks5iha9srkn637s30h3kcgpklxz7a-python3.14-apache-airflow-3.3.2 \
  /nix/store/0429mh74k07hsypiamvbkr8ylw79c2s1-python3.13-pyipv8-3.2.1 \
  /nix/store/lbwxqxyrihpbnncr8dy6bk9jp8scppap-python3.13-cornice-6.1.0 \
  /nix/store/zly8c05r1kmsj8z60n76byrxym02h02f-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/in1hmfibxbgpza8wz16sw4y68zw7hvlv-python3.14-svcs-26.2.0-dist \
  /nix/store/w22i8jr0hqflnc7bj0jy1asv8vv4disp-python3.14-webargs-8.7.1 \
  /nix/store/dscc4xsb9hfgbx7kzz9n723h6rxq5rvc-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/52dzjrfdn5q67m2xng9qjy9mdldzcm47-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/ccaj55z8b7k1m7ia6c1dy42ycakdyfz3-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/7hsmhnm6prbal4h3ix3zh163is2bllvn-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/p8nliylj4dvyngvqzcjbjk0l8s64ch99-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/kyv85bjvnkhzlfj58rm294mqf83am6nj-python3.13-webargs-8.7.1 \
  /nix/store/zjj7ld3f9s4hjll8qcr7j6ph71blraqh-python3.13-pyramid-2.1-dist \
  /nix/store/lpidyp5d91spfn7k8z158v3cs906q8p2-python3.13-zope-size-6.0 \
  /nix/store/k3z6a6ym69wzv10bxgmmxqb9hm7nqd43-devpi-client-7.2.1 \
  /nix/store/2v38pilpkc2ahzs1bad308a8q3n83ncd-python3.13-zope-security-8.3 \
  /nix/store/6vpi92air33srwqlfbbma8ia1xh17cqd-python3.13-cadwyn-7.3.0-dist \
  /nix/store/qh73yw6jl737mvvkqwl270hd8vl921y4-python3.13-pyipv8-3.2.1-dist \
  /nix/store/q22ch417hi13lcwp1na2fmfs2d4lwap5-python3.14-svcs-26.2.0 \
  /nix/store/xaxh4ildsccyk1ycrczyi375nkl6qkp1-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/m0pdg39dh257nlckxkwmhhjacb3sb470-python3.14-mailman-3.3.10-dist \
  /nix/store/2gdp3361a6g8iiqpb0qqqwm36s10gp57-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/57d7kw4q2dn583idw91c3kp0nx313qz6-python3.14-cornice-6.1.0-dist \
  /nix/store/8p7rs47sb66a7f13plz4aw9jra684sjj-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/hcvm912l66aimkam0kiy95bszgzhkm7q-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/r5b9qz7z8kxc2b80ln6fmf7xia6jjgfq-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/3al95c5i6yh86hjqfdbaymm6m1s2s2pl-python3.14-cadwyn-7.3.0 \
  /nix/store/b4mackbph2bxim3nydlsjlafza1wg5v2-python3.14-pyramid-2.1-dist \
  /nix/store/vkk3gy9lis5kxr4g8y14snn1r9mv8iwj-python3.14-zope-component-7.0 \
  /nix/store/dv5fp2z33mcmd0hyjidccsbcy6w8vaqd-python3.14-deform-2.0.15 \
  /nix/store/qsngp7kybai0riqh25bmf7rsplb7pdpi-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/hrnzz6hcnlf5sgpzj24qbaqib49ny3lw-python3.13-zope-hookable-8.3-dist \
  /nix/store/yrc2sgq31kidgmyvnwnvbrajshsfjg9k-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/3p44b990xm42pw6fgwy8l9c6nhdwwmp6-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/nrmfar1wbs34mnb64mkcpkd4yvq67d1q-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/clvdkb218cip8y966p3xlamn40ygsi19-python3.13-slack-bolt-1.30.0 \
  /nix/store/a1l4080p9n192ianynfawys8sax7wfqx-python3.14-pyramid-chameleon-0.3 \
  /nix/store/bgq6k8jj98jcfc93rf213pfbkczfh6zp-python3.13-apiflask-3.1.2-dist \
  /nix/store/8kbi4r2s0pqm798mq53vnlbi54riswf7-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/rm6lmbdjbqsg864mc1gy7vf9q7idpy00-python3.13-zope-component-7.0-dist \
  /nix/store/4cpyxp3hnardsvr8wmxrl16afkxnij6p-python3.13-deform-2.0.15 \
  /nix/store/76fqw6dv9j6d1vcvgj1109hkrcakyjsf-python3.14-pyramid-2.1 \
  /nix/store/9wavnnwghl2l19ankhd3bsjbzgl3hrv5-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/lx220cqzk55rx28cllanb7nki4wr4h00-python3.14-pyramid-jinja2-2.10.1 \
  /nix/store/bwa9npv1vxfsimjf1437lmbmqf3xaiy0-python3.14-zope-security-8.3-dist \
  /nix/store/h7x42pj9ycnwiz6r2wx91ap2hw8bq20l-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/pii9842b579vh9b62158a0jng3276qyw-python3.13-cadwyn-7.3.0 \
  /nix/store/apw1xnbcghbwggg6j5lmyzqnspsav6zk-python3.14-slack-bolt-1.30.0 \
  /nix/store/jcnnbx7dlq37752pfpl2c29xdqbw65v8-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/6yyjrncxwihgvgnvxza7fg8xjqmcx5kw-python3.14-zope-hookable-8.3-dist \
  /nix/store/h0lsands7b02a442s6hpbqyizxrs97al-python3.13-pypugjs-7.0.0-dist \
  /nix/store/rqgy84wvz6ng6bv2sxpy7gnad4spz2xd-python3.13-webargs-8.7.1-dist \
  /nix/store/i9x5ivlbg86fb77dzhbn3a3dayjqs2k9-python3.14-apiflask-3.1.2 \
  /nix/store/4l29ranav3mjg1rn32yqgbd317pljiqm-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/7fly96r07j2xp5ng630nvhd8ipg2v3sl-python3.13-zope-size-6.0-dist \
  /nix/store/pivizkpp2ymhxn0hcmg0zcnhwxzyyk9l-python3.14-zope-hookable-8.3 \
  /nix/store/6lhfk92lpr7k7191y1sygkfmhvl5s6sp-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/yl71kz085qwx4y11hwvlsfl1vpgsxbgc-python3.14-devpi-server-6.20.3-dist \
  /nix/store/cnggxqh6aw06h9hxxaan2y0l2lb6x9f1-python3.14-pyramid-exclog-1.1 \
  /nix/store/68n7p28xhryqnab2q22ckzr5v0ml89is-python3.13-pyramid-exclog-1.1 \
  /nix/store/zfq43kh5cjwsjvkvb3dg355f7ccmp95p-python3.14-pyipv8-3.2.1 \
  /nix/store/jz11wmfzaaw1x1kcvvkhniw2z7cxrsi7-python3.14-pypugjs-7.0.0-dist \
  /nix/store/r7f8bygg476ri0vy5lznsk7kp1p2hhbl-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/fnqy4b9v481gwzkcxcy6lwy06ffn4klf-python3.13-zope-security-8.3-dist \
  /nix/store/6lakayrfggglwbs4hlgrixy8hlzki7p6-devpi-client-7.2.1-dist \
  /nix/store/m8pbvz9k1x1k77ikbjdr7ki2qpajyk7p-python3.13-svcs-26.2.0 \
  /nix/store/w355v8fkgklk5irgp28xklh08p2mqvz3-python3.14-zope-size-6.0-dist \
  /nix/store/lvsd4kaa7fm79z6jzm81xijxf2y5asac-python3.13-pypugjs-7.0.0 \
  /nix/store/xn4dacmf50zx1mhrh1yhszgkf5r5jhg9-python3.14-zope-component-7.0-dist \
  /nix/store/mksdzi22hznmm81z4ccgp292s60w2xl4-python3.14-pyramid-multiauth-1.1.0-dist \
  /nix/store/k0zwpcjdbvhfyrcz7lcgqifnr4wc9lyx-python3.14-pyramid-mako-1.1.0 \
  /nix/store/gdgh9cya6crry1xfvmy9d3xbxz80s21f-python3.13-deform-2.0.15-dist \
  /nix/store/5lvb91gn57ds845yzr4hngc91d0arvw5-python3.13-apiflask-3.1.2 \
  /nix/store/wxl3zqagp2yk5s7nc83pa2ccxkqrr1z8-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/wyna67l81mqfjqwj2hnb4rwsdl510z7l-python3.13-cornice-6.1.0-dist \
  /nix/store/dv6clapzk3mgk55qysgcg2yhbrmgc3dz-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/4yplvbsq3ip1a7rwxafpyq6g5rhpbnfa-python3.14-cornice-6.1.0 \
  /nix/store/60rvyr69q4aqj0q4hmz0gf169r1i94m2-python3.14-pypugjs-7.0.0 \
  /nix/store/rzg1zxfvd0djfa93fc4n7hsii9x380iw-python3.14-apiflask-3.1.2-dist \
  /nix/store/jgsbvxh8l1ca86ng0w8vans9ija93rwa-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/3k6dmd64z89n45y43sx6asnx7py33836-python3.14-cadwyn-7.3.0-dist \
  /nix/store/basc2x7113941z99adam7wcvwij1gxaq-python3.13-devpi-server-6.20.3 \
  /nix/store/n8igf2xav0dk792l3q1h0k6agrlqf1zf-devpi-6.20.3 \
  /nix/store/6bdgywgggz0ni9i0jch1khc8zl840lb6-python3.14-pyipv8-3.2.1-dist \
  /nix/store/r6spg0qazavc7ygswrcyykgd4w4i84w2-python3.14-devpi-server-6.20.3 \
  /nix/store/yqli348fpvcx6pdq8y62dnpaflpy9r4w-python3.13-svcs-26.2.0-dist \
  /nix/store/n6kb7sqlhpc8rw97k0arb2ssnqad8643-python3.14-zope-size-6.0 \
  /nix/store/j28q0hcvc4k26ld8swiq08jz6pxmz6mb-python3.13-pyramid-chameleon-0.3 \
  /nix/store/p4yx1lqqbkmchg41aaj7x309mw335lvv-python3.13-pyramid-2.1 \
  /nix/store/czxs2i77k8k9m3rmbsr188hszzfqii03-python3.14-mailman-3.3.10 \
  /nix/store/3mxc4qp97bpkfxxgv1b9gaz6rxzgvd21-python3.13-pyramid-chameleon-0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlbbq7m3mgim7djiyh82fmmkrkhpwd3v-python3.13-pyramid-chameleon-0.3 \
  /nix/store/gmj4vlkgcg5h1say2j71div9jnvngd73-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/y29lgllwsa8pg6yc3fjamcd94ycdn0gf-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/qnnswn4zi0ykwr5fyspbjyy3z3ikr88v-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/04kv7224amywkk2vrln1a9n0641h22pr-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/mb2vfiyl0p3j1msdqgfl18la1qcjnj5p-python3.14-pyramid-jinja2-2.10.1 \
  /nix/store/39x4w5nnw13girm9721v2s6avkn6vsp2-python3.13-svcs-26.2.0 \
  /nix/store/r73xz9zykgra2qmj8gknbipi9rp95vqp-python3.13-pyramid-2.1-dist \
  /nix/store/bc2h6ziln4sl4dv84j692hqgd6c0jwls-python3.13-pyramid-mako-1.1.0 \
  /nix/store/ny4jwxdbzdb2yc1145dri4z9q0rhmnlx-python3.14-cornice-6.1.0-dist \
  /nix/store/i4a3z2widgdy2d7rqn7mqgb1qk9mqhl5-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/0f9g7vcql49nwyipq36kpicm0r8yigmj-python3.14-zope-component-7.0 \
  /nix/store/r41v350akvjms72cbgz8mnyprp3d236h-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/5av30lw1zsjr1wn27fp203skddw1fm4m-python3.13-zope-component-7.0 \
  /nix/store/p9ag85g39gk6bgpd10qjmjq7843ry7lh-python3.14-pyramid-2.1 \
  /nix/store/lgdpgz4klnydg269phn9vm88anjasarn-python3.14-pypugjs-7.0.0 \
  /nix/store/rkdv6206dikp86y0p8b6gi9d1kddfb3m-python3.13-zope-size-6.0 \
  /nix/store/7nimqbbz9ln1r1dr4apgli7bq4lwmblb-python3.14-zope-component-7.0-dist \
  /nix/store/1dnnfx4ad20whfzqv7156y018prwyfmi-python3.14-apache-airflow-3.3.2 \
  /nix/store/s41na0mxbfvxmbrcz8q77fshb27z6dmr-python3.13-zope-security-8.3 \
  /nix/store/yfd4d42z4a1hpgrs4l20f9niabl71aij-python3.14-zope-security-8.3 \
  /nix/store/avz72s0hmy76gzbs2xw8hnmfzxnrg0gf-python3.13-zope-hookable-8.3 \
  /nix/store/jg2shcaqyzx1jr1lj7cv02asin57fnz4-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/0ppzjqjdi316a1bh9fdsmw9a3m2za8kp-python3.14-zope-hookable-8.3 \
  /nix/store/35b6ywl9brbfapsp0fgrishdgi69b1py-python3.14-zope-size-6.0 \
  /nix/store/r48c08s0rlwcdgxyvav6gm2alsd32f2y-python3.14-pypugjs-7.0.0-dist \
  /nix/store/ssw3xd08y00w5p9pzx26wkdxlgrds02l-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/dyhk8030wy181861n1ayp1cqc45px579-python3.13-cadwyn-7.3.0 \
  /nix/store/kb4pvm689zqyx263f3gllbwdnnbfpq8x-python3.14-zope-security-8.3-dist \
  /nix/store/ds74bf3yh9h26zf6wn6p1acy48z8gw9p-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/5vcjzg7441gpzm5qh6f0yi1n3g18z3q6-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/vhdmd0acfh48v1sspl21afickb1a76rh-python3.13-pyramid-2.1 \
  /nix/store/q9pyy6f7yxamz6y1v398lrzakyc7jd9f-python3.13-pypugjs-7.0.0 \
  /nix/store/d7md96pmsvd5nz7gxp0mp2imf94lsq5q-python3.13-zope-security-8.3-dist \
  /nix/store/8v837gv1a9wlx56p9i8mysys7vipyjdg-python3.14-pyramid-chameleon-0.3 \
  /nix/store/7zk2v4l7d4648hs8gk4aai5ifyf19zll-python3.14-cadwyn-7.3.0 \
  /nix/store/zn06h65lnxb4w5v0ahy1ysphkxr4l6s3-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/4mhvmfwbqyjsbljar100amj339kpcp7l-python3.13-zope-size-6.0-dist \
  /nix/store/j9g8zbhax8x6zwi68xzpx1lf0q4q6ixk-python3.13-zope-component-7.0-dist \
  /nix/store/zh35bc2ssmqkalalacl343da8zxjrdp4-python3.13-cadwyn-7.3.0-dist \
  /nix/store/16cpby51l9aw9qvgdjl0y72a5dcw379h-python3.14-deform-2.0.15 \
  /nix/store/zinfbjxnx964wxv9rd7pn5rgbp178qac-python3.13-deform-2.0.15-dist \
  /nix/store/ab9fff3pm0dhvbjx0wvc0vzknrabdd88-python3.14-zope-size-6.0-dist \
  /nix/store/yillnaback80g192v6h054kw1vlffwcw-python3.13-zope-hookable-8.3-dist \
  /nix/store/42ah3krzbnzmlqvmpbmrlwn8k1wrgyjq-python3.13-pypugjs-7.0.0-dist \
  /nix/store/k6p01vkgw0pbmpbayymw0w6vhkgcivhw-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/ypd4c1rwbrar2l1709izj3ppkhgfwbfk-python3.14-svcs-26.2.0 \
  /nix/store/yr11yc9js9df153rg0624xsa8m4jdkyg-python3.13-cornice-6.1.0 \
  /nix/store/ckvfznij43icvnm1dqlkndxnaah91hav-python3.13-deform-2.0.15 \
  /nix/store/zd4h6lsv7piirk1jyh54zp1wqqhh8n55-python3.14-zope-hookable-8.3-dist \
  /nix/store/2y74hqibf9avvzrnb5wsi3zj6lyywr6z-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/p31j0iphrmcqraabs5wiam52w87apni5-python3.13-svcs-26.2.0-dist \
  /nix/store/jkh8sfh7jlwrj5169ba403slkf1bq21f-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/n4xgbqfh5087k5b7wy3jhm8ngiyw37zj-python3.14-svcs-26.2.0-dist \
  /nix/store/6pr872kml4vz9pl1cim6xxxj5mszdahb-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/mkqj7hyyamx8gw74ias6x7nmnq56h77y-python3.13-pyramid-exclog-1.1 \
  /nix/store/gymf456ann21v90z4w3djljz9bhpdy4v-python3.14-pyramid-exclog-1.1 \
  /nix/store/84s6i53mb7vvsy7n4hz6dyps3f5rs5j2-python3.14-pyramid-2.1-dist \
  /nix/store/kb9wihiy7wxwykzj8jgbx709qra2bh0f-python3.13-cornice-6.1.0-dist \
  /nix/store/p7j64f1sw66xm271chla8cvq2fhrh449-python3.14-deform-2.0.15-dist \
  /nix/store/mnkyhlbky2j4ah3bcfh1lksry90mraai-python3.14-cadwyn-7.3.0-dist \
  /nix/store/yvcvdy8napk92lyzzp70xrxh49lfifxs-python3.14-pyramid-mako-1.1.0 \
  /nix/store/hlvdf3025m50zwic6hjbf348ipk0smgz-python3.14-cornice-6.1.0 \
  /nix/store/fijy6gxis3vcmnq7nnmpxwfxzxxa56f8-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/dy7zwkb0i1x0r3zw6mixji7is7p6khx3-python3.13-pyramid-chameleon-0.3-dist \
  /nix/store/z4s848ba5rfxakadllqq1qm8g5kzc2vk-python3.14-pyramid-multiauth-1.1.0-dist
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- devpi-server
- devpi-client
- python313Packages.cypherpunkpay
- python313Packages.devpi-server
- python313Packages.devpi-ldap
- python313Packages.pyramid-beaker
- python313Packages.devpi-web
- python314Packages.cypherpunkpay
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-beaker

  :white_check_mark: 49 packages built:

- buildbot (buildbotPackages.buildbot)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- apache-airflow
- python313Packages.aiohttp-apispec
- python313Packages.apiflask
- python313Packages.cornice
- python313Packages.cadwyn
- python313Packages.pyipv8
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.deform
- python313Packages.pyramid-exclog
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-chameleon
- python313Packages.svcs
- python313Packages.webargs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.aiohttp-apispec
- python313Packages.pyramid-multiauth
- python314Packages.apiflask
- python314Packages.cornice
- python314Packages.cadwyn
- python314Packages.deform
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.pyipv8
- python314Packages.svcs
- python314Packages.webargs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
- tribler
- python314Packages.slack-bolt
- python313Packages.slack-bolt

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python313Packages.devpi-web
- python313Packages.cypherpunkpay
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.devpi-web
- python314Packages.pyramid-beaker
- tribler

  :white_check_mark: 51 packages built:

- devpi-server
- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python313Packages.aiohttp-apispec
- devpi-client
- apache-airflow
- python313Packages.apiflask
- python313Packages.cornice
- python313Packages.deform
- python313Packages.cadwyn
- python313Packages.devpi-server
- python313Packages.devpi-ldap
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-multiauth
- python313Packages.pyipv8
- python313Packages.pypugjs
- python313Packages.svcs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python313Packages.webargs
- python314Packages.apiflask
- python314Packages.cadwyn
- python314Packages.cornice
- python314Packages.aiohttp-apispec
- python314Packages.deform
- python314Packages.devpi-server
- python314Packages.pyipv8
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.devpi-ldap
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.pyramid-exclog
- python314Packages.svcs
- python314Packages.webargs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
- python314Packages.slack-bolt
- python313Packages.slack-bolt

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.slack-bolt
- python314Packages.slack-bolt

  :x: 12 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.cypherpunkpay
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-beaker

  :white_check_mark: 33 packages built:

- apache-airflow
- python313Packages.cadwyn
- python313Packages.cornice
- python313Packages.deform
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-multiauth
- python313Packages.svcs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.cadwyn
- python314Packages.cornice
- python314Packages.deform
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.svcs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
