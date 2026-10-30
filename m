From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Fri, 30 Oct 2026 18:50:38 +0000
Message-ID: <565941.c6530944037@nixpkgs.nixlore.dev>
In-Reply-To: <565941@nixpkgs.nixlore.dev>
References: <565941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565941#issuecomment-6530944037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 565941`
Commit: [`41cc8e5dbcbadb680463a65168b18f56f54c75cb`](https://github.com/NixOS/nixpkgs/commit/41cc8e5dbcbadb680463a65168b18f56f54c75cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41cc8e5dbcbadb680463a65168b18f56f54c75cb..pull/565941/head))
Merge: [`9910d8ba63264ddbfb62c8feb6a14a19c71a6e9f`](https://github.com/NixOS/nixpkgs/commit/9910d8ba63264ddbfb62c8feb6a14a19c71a6e9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41106396569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b1s7j7i1dalpn564csp0riwzpkx06xck-python3.14-vaa-0.2.1-dist \
  /nix/store/flak7wln7hz2wa3y8f1v7xgbs25yfyic-python3.13-vaa-0.2.1-dist \
  /nix/store/w15ss9ixwy9jd9g5lscsyg3cfx2ma3x9-python3.14-wtforms-3.3.1 \
  /nix/store/nwpqd3bvqk0ifcalnlwqcsymg84q3hx1-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/fk3wyig39xgv1yqr4yzmmv0hhqxx6zxg-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/gn9px9hb6ww4dfwa6869xd1w0jz6xf8k-python3.14-wtforms-3.3.1-dist \
  /nix/store/vxa3immwgjzrycda0rdf19l2w32zds61-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/fppkmywxvydqycki729knilva3p6v86g-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/n3pmnffv5xdha3h6ki1926hp22dm78vm-python3.14-wtf-peewee-3.2.1 \
  /nix/store/q66f8s8mkgqbyv7lk9cw3dal34viap22-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/6h2vfzh3abfyw6kc699wkircfqmfa0dd-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/898f0vf47r4g0d64pkslhj9f4ifc3zkj-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/5jdk2qmigb2fdqibfy46iq482sk1b4ci-python3.13-starlette-wtf-0.4.5 \
  /nix/store/6f45fwfvqzlba3zbmmpm11sxqlzwriyy-python3.13-vaa-0.2.1 \
  /nix/store/1wmbhmkf04g5vkc64pnyrqhbpp4wcidx-python3.13-wtforms-3.3.1-dist \
  /nix/store/r1jv3ps981sv2vnc1szwhskw1awnbmxg-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/j6skn9xmygc78qfhixsykyqjamiifhps-vwsfriend-0.24.10-dist \
  /nix/store/dy02v78lyyjp057rpmdf7i4mq95f4dpc-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/fy1k328h1s59309lp3b8brw58ly8qgqp-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/sjja4xn6lfzfpzg3wcvk6hpc1sdwbya0-python3.13-flask-wtf-1.3.0 \
  /nix/store/159dxfw8zqkqgsn3xj40wb0vgkmdvl3m-python3.13-deal-4.24.6 \
  /nix/store/yi9kq0w93mb5q0mvz9vb9rncv0zqklgn-changedetection-io-0.53.6-dist \
  /nix/store/rsd0xl6adz3acqarpm8zi8p9m1xylayn-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/02ak2yzpjdlyi9950vmgy11a4cwpisxd-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/ycpz56kgmmmsv3kvc1f8alix078anmg3-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/ddkc76jzf62qp241r1khna2zyqii6g3y-python3.13-deal-4.24.6-dist \
  /nix/store/sfpj8jni7zzm7qvvrflb7s73ipn80n1a-python3.14-beanhub-forms-0.1.3 \
  /nix/store/nd1nlqacj18hrb23v53hfldp6ysicrky-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/38rblb51bq5vm10x0bphffsc8z0050jr-python3.14-deal-4.24.6 \
  /nix/store/vjkc5nwczbbfgkjg34nrkbv75xk0hfkr-python3.13-icontract-2.7.3 \
  /nix/store/kzkfn78npn10qi7b3f34457wvy9fpqma-python3.14-icontract-2.7.3 \
  /nix/store/9yjqb6arw109v895dh174dab9sgrb47q-python3.14-flask-wtf-1.3.0 \
  /nix/store/d2crwi33gmr87dnz3fgrrs81yvfwigk0-python3.14-vaa-0.2.1 \
  /nix/store/j967vsw79r1c856kb4g5is228cljn0f4-vwsfriend-0.24.10 \
  /nix/store/x901p2d202h7f1kwbgwbsd3gld5xgvg5-python3.13-icontract-2.7.3-dist \
  /nix/store/w4iw2v1h2jm2y8k61vqlnpqsrr5ji61j-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/6958sxl6j7vpykaihp387aj0p1gwsdlv-python3.13-wtforms-3.3.1 \
  /nix/store/ff8zs4gjsvj71p6dsfrbhlx9jajq55xi-python3.14-deal-4.24.6-dist \
  /nix/store/zv7mb6s6l0gwvqz76dp21ajh8gl37www-python3.14-flask-ldap3-login-1.1.0 \
  /nix/store/cwgk36v16mm7qyq8nbc6c6vcm4m4jdrc-calibre-web-0.6.27-dist \
  /nix/store/ramvd8qa01379c808i93xhdmkb94n4za-python3.13-wtf-peewee-3.2.1 \
  /nix/store/vcdp9rdy7qshqi9f0781dzmn2qdvwymy-calibre-web-0.6.27 \
  /nix/store/nwaifwa6hdazmw16032liv6l8whi2mg6-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/9kjfxldhgiz1d839x6l9ji47r1blrl5k-python3.14-icontract-2.7.3-dist \
  /nix/store/xmicmb0xcawjiqqca2ry06cs3lgza3cz-python3.13-beanhub-forms-0.1.3 \
  /nix/store/r109k6vvv3mzznilzpawb84gianjdwmx-python3.13-pylddwrap-1.2.2 \
  /nix/store/nhmnzvc771cnvb4nilh8clmmmzfklxjv-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/yqdr787cn1rm4zmyagaq645168hn124c-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/wjkhzwjlrdpif602nlrdzia16q37njhs-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/i8w67qjnjvccgp6frx3ydcs982z9jrpq-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/wbrmy0vy4wcc8xwchp89vm332fqrfyk6-python3.14-pylddwrap-1.2.2 \
  /nix/store/58vvypc0vy1c3k8rsj1j4ijkb5nr3yw4-changedetection-io-0.53.6 \
  /nix/store/zs8zh4hqrd01x8sbd2dwbhxac4vcd2hi-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/fgfs6maavywnw7g33nlm5g73fnik1zsf-python3.14-starlette-wtf-0.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4fa3vawy5bak1srzd91qwhn9haidy730-python3.13-beanhub-forms-0.1.3 \
  /nix/store/93gg5sack3jp34ari765b23vlkf8xyds-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/i3nvy56vklh880rx530sjfch76g55w7r-python3.14-wtforms-3.3.1-dist \
  /nix/store/237j9zxgacmbsg11kkgc90jpy653crwj-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/fpmjmp71cxb6jgx73g4jdsr2pg9ik4ck-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/906alfwq3fs71pp42vrwa5s0k9kzvkr3-python3.13-flask-wtf-1.3.0 \
  /nix/store/27nvv0x7s7c96a49rx80pmqfdaz5hp48-python3.13-deal-4.24.6-dist \
  /nix/store/pzy2grv0scj0dkg943hxx5qm5z7g2ryn-python3.14-icontract-2.7.3 \
  /nix/store/mn0qd8w9yj0j49pfwwvx3ybigsgc0awa-python3.14-vaa-0.2.1-dist \
  /nix/store/f9ahxxgba0ajf6wfhi8g50cgadb1z03p-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/1x8hr5rdkv7339cqizsihl8d6dz65wib-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/6xw4hrw9jb1f9rsdvvsa1krs58sar0qf-python3.13-icontract-2.7.3 \
  /nix/store/x9m6crcbhs4vig2hsj24sk663b4gqm56-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/3bmygfmx6b7sjr4kj8rn6sz27pn77csr-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/xjhbzwd39xk7sds7lw77jvy6dkrdspcr-python3.13-starlette-wtf-0.4.5 \
  /nix/store/zp1mh6l1yxp5sbk80lyphcxvlgld3ff2-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/vglwil8a8hc72qpavfhzp9q0337m75bx-calibre-web-0.6.27-dist \
  /nix/store/pc8sp6nqvzkjkxbscc0glxs046r9svb4-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/mlm19ys5k3ac9jy7x50n7a84z2ijc5j3-calibre-web-0.6.27 \
  /nix/store/4d14hdamnfqfdbb8lrgadbr3fzw06g2v-python3.14-flask-ldap3-login-1.1.0 \
  /nix/store/zfl8aj2i94n1ch42924bp71rs9biz96c-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/7nq13vh9i1ppll2g7phyq7brirflq0kw-python3.14-deal-4.24.6 \
  /nix/store/y45g551m94p0mgg9bj33gniq858sviya-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/0wlvmkfy54i2ias943ikbsil29y90g3c-python3.13-vaa-0.2.1 \
  /nix/store/0s54j53hw7z41jlx6rrqcy17ic1jwp61-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/pzwfxm4bzv8axv32fb9wbhj35yn9g5q3-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/vg4crplwdbgwc5npsa7ckmf01vjnz92b-python3.13-icontract-2.7.3-dist \
  /nix/store/z17fkfdxvjbbvhx6wpgfr685km9rw4yk-changedetection-io-0.53.6-dist \
  /nix/store/ygs4sjjbb58ph639xsxkm1a1jyqfp59a-python3.14-starlette-wtf-0.4.5 \
  /nix/store/2qg442mjk5k4hba3py6c2r7s0zggw2z5-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/jvrqqrbr8yqxfy0i2gij9nkbljcnl9rr-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/6ylp6bfynznk60jr0fbpkhs4q0qxakjy-changedetection-io-0.53.6 \
  /nix/store/bkp6n4xw0yv1ww03dpxqhasqs8jd9b89-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/aalbwf7pvikqpf2fw1yvrw7b79kr1x6q-python3.14-wtf-peewee-3.2.1 \
  /nix/store/dh62dxfps2xcyasgvk2f5iw0gf4z2rbp-python3.13-pylddwrap-1.2.2 \
  /nix/store/7540bjlmk15lhcm1z0h7yknsdv0kr800-python3.13-vaa-0.2.1-dist \
  /nix/store/ybs8kkgjcqbx1wp7yifgqqp7yqy811qa-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/n19s5nn4brb646w7a1zqpd10511dk4lc-vwsfriend-0.24.10-dist \
  /nix/store/a8m2qyz83ykx90y3mjbadf00iplm0600-python3.14-icontract-2.7.3-dist \
  /nix/store/0daqnxggl81xlwcfz6cm3dgv8z2lngjx-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/r7igwnzhnkibx3v9z1vyfq8x5a1xy5b6-vwsfriend-0.24.10 \
  /nix/store/z25nrczj219zsjpvvz1b5ljvc255qa1k-python3.14-pylddwrap-1.2.2 \
  /nix/store/y1rzq13f12jy8fy4r3y35jwnnqmz795a-python3.14-flask-wtf-1.3.0 \
  /nix/store/bbj1pqi3aajzw2wbjc4rmpd1vp754r2x-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/f2m0zrp64y71jkrka32b72a6kmd5lqkj-python3.13-wtforms-3.3.1-dist \
  /nix/store/vqn8798fnshi5ha1ggskp3r9d5fx1xlj-python3.14-wtforms-3.3.1 \
  /nix/store/m5xd6fn0wh7siji0mr1nf3ymmjf7zksy-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/rwkcz4hif291yx90np9lzpfgxc6dvkjm-python3.14-beanhub-forms-0.1.3 \
  /nix/store/3scijiz3nzqv4pvqf3qsyw4lr7z4g9yl-python3.14-deal-4.24.6-dist \
  /nix/store/5zjxqvxa092dnh5fj5j1wq3b453cnk2j-python3.13-deal-4.24.6 \
  /nix/store/36jgpllbz0dgkm4h5rcgyswl28fxvcsj-python3.13-wtforms-3.3.1 \
  /nix/store/xqgqjs64i8z1dzi20dbcmc04cq9yxxkg-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/jg5y8bklcdxh1lgf91nigqbhmbs8xnfn-python3.13-wtf-peewee-3.2.1 \
  /nix/store/2v55p3c3mk0d89ra1p17a2sbhmkp0haz-python3.14-vaa-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f2413lvc2mh8jlx0ai5vxjcppn7zmcf-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/0mad5c20h5h4l3c5zg7h7bks29jmdxd2-python3.14-beanhub-forms-0.1.3 \
  /nix/store/wjcrvn05yicz8jwwgfr9kw3ds6i91bma-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/3wk56jy5vnkmkgrdavxrghr0kdbc81wk-python3.13-flask-wtf-1.3.0 \
  /nix/store/dfqysrpik0sa1d6jqxp4z0zw0j7fp7ml-python3.13-beanhub-forms-0.1.3 \
  /nix/store/h9n2nmbbx3rjf69s7pvl5ywkildhdzhb-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/h0v8l08w19wjdfwksd96n82izz3ma08n-python3.13-wtforms-3.3.1 \
  /nix/store/38n1hd808j3qn620gh676hfwr35myipr-python3.13-icontract-2.7.3 \
  /nix/store/2sk191z6qwrd99k9qqa10l3xagqbivs0-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/fw057c3silnlva88w3rjjkkpcb18rlak-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/rycd4d485g2gbsjfj5zqw6pm9kgwzfpw-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/nmmdp5v0gya5lj8sc5x111ba90535bpk-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/nxhpgjvn7blpnckri1r1brih86bdd2fc-python3.13-vaa-0.2.1-dist \
  /nix/store/xczab52xxc7akbqx3krb73fraj3cadq6-python3.14-wtforms-3.3.1-dist \
  /nix/store/6i7x6g7mzy0jifvlawq3p2vqr0n85pir-python3.14-wtforms-3.3.1 \
  /nix/store/jyf55rlp49c8sjgaxnfrrp5izc5aa64n-python3.13-starlette-wtf-0.4.5 \
  /nix/store/n0lmmmk89ifqjx9fjk960ws3pnjb1n6k-changedetection-io-0.53.6 \
  /nix/store/2sfjr0m4wif0g18qyxqsdj5m6g2y5ijn-python3.14-starlette-wtf-0.4.5 \
  /nix/store/d2rw0i8vhnwpcm2d4s77ycsv0w3lbf0k-python3.13-deal-4.24.6 \
  /nix/store/cid10x4rilzhwdsi84iph725nl5zv9j2-python3.14-icontract-2.7.3 \
  /nix/store/vifdd5yinigkcc9r59hkfjpr728ss42w-python3.14-flask-wtf-1.3.0 \
  /nix/store/imiv1sibvwi1a2mjcgyjax372ghbmkc3-python3.14-wtf-peewee-3.2.1 \
  /nix/store/gdngnddhfchdg6r52hd72s7q4j970clf-python3.13-vaa-0.2.1 \
  /nix/store/m6b2ihnx67qn57dxciwrczfkfwpskh9s-python3.13-icontract-2.7.3-dist \
  /nix/store/4fy1594nab71v8g61xi8mcffzgmrzbgf-python3.14-icontract-2.7.3-dist \
  /nix/store/i79pk5f39r3y1xbhbyl99nl44dq8854z-python3.14-vaa-0.2.1-dist \
  /nix/store/fd3ypw5psszirpzhnj5gizva8wr29akh-python3.14-deal-4.24.6-dist \
  /nix/store/w0fnzkl75s86kq9mgl03j57wcsn2dp78-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/2qbzd52fkprhdywy1kmqrljizc9xcv2c-python3.14-flask-ldap3-login-1.1.0 \
  /nix/store/s4sn79rm0qjrvkra56sw81gz3qh9mcda-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/mxv3csjz5mprajffh9jm4s2ws19bk8ab-calibre-web-0.6.27-dist \
  /nix/store/scc67i0zwg7hb9n6nqjsj14ddilhbbf3-changedetection-io-0.53.6-dist \
  /nix/store/ip9816jw2lrf46nnd8yjskbd9yfr4d63-python3.14-vaa-0.2.1 \
  /nix/store/sg61k5h6gflvnkf8rl426r3ipgcg7m25-python3.14-deal-4.24.6 \
  /nix/store/8wwhp00pp5xri2m6m25rndmc6rmsk69j-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/r1iavsla1sb7mb80m63lbvklmhk8igzi-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/vg4vh846q4m1qscpxc8pf2ljqq12r0km-python3.13-wtf-peewee-3.2.1 \
  /nix/store/dx07kjz4zv78wkzb4y3rv2jhcfclda8z-python3.13-deal-4.24.6-dist \
  /nix/store/49jvldck021f9h1pxfvl9w32kipzd340-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/2qnhfp7b6ngpd99h4j7fn52lspvaxgh8-calibre-web-0.6.27 \
  /nix/store/kzjiqsbl2c67pv3v7cccqv820pz9ppba-vwsfriend-0.24.10 \
  /nix/store/73rfsdziq978yhqkmk62fnm6107vv965-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/r3wh5gwk7ibywnblpjwdsy36glfa09qj-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/dn4s4f0sgq4dxihp3n44grr28fjcyipg-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/4nmkf35vj52i3m33pnpnwh9in3z4pfap-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/y8c6vx0gb2884rvrz64ffjrx5byfq3yx-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/bbqpvkln9xyznzxh5crwv2ha5sr747zc-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/2wz90s7zhh1lzcdbil97ibnw4kzx7cz3-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/4ykqv4vdm1r2bzccgd3pbachvxyrknr8-vwsfriend-0.24.10-dist \
  /nix/store/aqxbvw6xzzndxd39392jx7bhix9lbm7q-python3.13-wtforms-3.3.1-dist
```
---
### `x86_64-linux`

  :x: 16 packages failed to build:

- beanhub-cli
- etesync-dav
- irrd
- pgadmin4
- pgadmin4-desktopmode
- mediagoblin
- python313Packages.flask-security
- python313Packages.pysfcgal
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python313Packages.beanhub-cli
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy
- python313Packages.flask-admin

  :white_check_mark: 27 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.deal
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtforms
- python314Packages.wtf-peewee
- python314Packages.wtforms-bootstrap5
- vwsfriend

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- beanhub-cli
- etesync-dav
- irrd
- pgadmin4
- pgadmin4-desktopmode
- mediagoblin
- python313Packages.flask-admin
- python313Packages.beanhub-cli
- python313Packages.flask-security
- python314Packages.beanhub-cli
- python314Packages.flask-admin
- python313Packages.wtforms-sqlalchemy
- python314Packages.flask-security
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy
- python313Packages.pysfcgal

  :white_check_mark: 27 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.flask-ldap3-login
- python313Packages.icontract
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.pylddwrap
- python313Packages.wtforms
- python313Packages.wtf-peewee
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.pylddwrap
- python314Packages.icontract
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- python314Packages.wtf-peewee
- vwsfriend

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- beanhub-cli
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python313Packages.flask-security
- python313Packages.pysfcgal
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy

  :white_check_mark: 25 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.icontract
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- vwsfriend
