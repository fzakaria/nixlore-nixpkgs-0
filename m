From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.treq: 25.5.0 -> 26.7.0
Date: Fri, 30 Oct 2026 23:15:01 +0000
Message-ID: <537682.c6535505529@nixpkgs.nixlore.dev>
In-Reply-To: <537682@nixpkgs.nixlore.dev>
References: <537682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537682#issuecomment-6535505529
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537682 --eval local`
Commit: [`bc934f323ddd559538e384a23b580c7f5ae5c4bc`](https://github.com/NixOS/nixpkgs/commit/bc934f323ddd559538e384a23b580c7f5ae5c4bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc934f323ddd559538e384a23b580c7f5ae5c4bc..pull/537682/head))
Merge: [`f61ab5601cd2d3b9b6019385fbdea4aae5fc703b`](https://github.com/NixOS/nixpkgs/commit/f61ab5601cd2d3b9b6019385fbdea4aae5fc703b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41139452689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3maji5vcd7bhy9ylpgs4zxvs6q71c4di-python3.13-treq-26.7.0 \
  /nix/store/a5bi7filmy998dlfy20m9bal13j4r6a2-python3.13-magic-wormhole-0.24.0-dist \
  /nix/store/flba278dq7ci427a74hkqnxvvapim96w-buildbot-with-plugins-4.3.0 \
  /nix/store/pfcg1f0cyssbgszw8r88pc861j4kaz97-python3.14-treq-26.7.0 \
  /nix/store/l4isr5irwcs4w8460mf1l26gnpzjyvj1-python3.14-magic-wormhole-0.24.0-dist \
  /nix/store/nw09s4bj4ria9yxh6ca1bdb3m40j85jb-matrix-synapse-1.163.2-dist \
  /nix/store/vz2kp16hwqhvxqfkm12rjmx38686278q-python3.13-magic-wormhole-mailbox-server-0.8.0 \
  /nix/store/3x860kzw9pzrqqsg2rdzzlg0a5dvqj9l-python3.13-git-annex-adapter-0.2.2 \
  /nix/store/m1yc4w27f4g9p081bhrwpwj7dh8zcg0w-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/6xq1250b6jzf9ygd70p266lipdk2shc5-matrix-synapse-1.163.2 \
  /nix/store/hzcck1hjrlflnbm6md948qd4agcxbsid-python3.14-magic-wormhole-mailbox-server-0.8.0-dist \
  /nix/store/yl6ri08gy1h8ba5iqs1qpnp3aqn88qnd-python3.14-datalad-1.3.4-dist \
  /nix/store/2p70cfsapwbxlvkpj850czl1s68zlhwy-python3.14-datalad-1.3.4 \
  /nix/store/4hffciv38lyj98h4jdrin8wfcx6x3gp3-git-annex-metadata-gui-0.2.0-dist \
  /nix/store/7wybccp5yiv52af384d9dhiqg5x3p93l-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/f7q05klia799r7zylc1rwvn9a7w2nnl4-python3.13-magic-wormhole-0.24.0 \
  /nix/store/wdj5qcfr51rfzsb5vsyhjsvmawkiawrg-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/ia186hd7kipih66kcwl2iz2kss71c6vk-python3.14-git-annex-adapter-0.2.2 \
  /nix/store/kq2rf93h6imxychh767wqxl71qdw7x6h-python3.14-datalad-1.3.4-dist \
  /nix/store/p1ymrlci97pn4qjqp8fak4bw00dpliki-python3.14-heudiconv-1.5.1-dist \
  /nix/store/j2haxgc47bmql4fxxhmn5m3jzs49m3dw-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/nwf1lf5q87dxnjqr9m7ajcsizzr984xl-git-annex-metadata-gui-0.2.0 \
  /nix/store/fddl964cyb3sqnsxaqyy7k79vhcwz07g-python3.14-matrix-synapse-mjolnir-antispam-2.0.1 \
  /nix/store/dfrkkpbr4cgzjvlfr64ndbi0b5yabdzn-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/0fnwn7ckf8cai2aib5542xs5gcch2jj8-python3.14-datalad-1.3.4 \
  /nix/store/xzxj9a5nhbzrg4rqryiacqak23hwm9nq-buildbot-4.3.0 \
  /nix/store/k1i2ymx0109piffm1jxzq1whhi45da68-python3.14-magic-wormhole-0.24.0 \
  /nix/store/943qd5b583lpq71sic58nqsi06hq5c2b-python3.13-treq-26.7.0-dist \
  /nix/store/mpiv686jjacb13swq9v4l3c04bwv38ba-python3.14-klein-24.8.0 \
  /nix/store/i29i3daxcbcpc0092lp71q6kz146pn5x-buildbot-with-plugins-4.3.0 \
  /nix/store/y6y312lqg7qxl7bk589zxf2w6951jb8i-python3.14-magic-wormhole-0.24.0-dist \
  /nix/store/pk5g6q88zvhnid5byqlxwgk3f6s309b0-python3.14-buildbot_badges-4.3.0-dist \
  /nix/store/giqs8pl096j68nq0djxf2r41jbklvlyi-python3.14-magic-wormhole-mailbox-server-0.8.0 \
  /nix/store/889syby25jsgbay55f6ink70r4d3mwf1-python3.14-matrix-synapse-mjolnir-antispam-2.0.1-dist \
  /nix/store/m21s2nw1b1565zgzc71dnim4crwibilg-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/0cdynjhndf77j6rq09g583vxa5a1g5k3-python3.13-klein-24.8.0 \
  /nix/store/j8s22fiyvbrdsmdz1lrhb2f8yi6mfhwr-git-annex-10.20260421-doc \
  /nix/store/7f8355msx01jsf57azslw8gwxcymjrcq-sylkserver-6.6.0 \
  /nix/store/7zspws72l0pp79d94rbydmk12wpw92f5-python3.13-klein-24.8.0-dist \
  /nix/store/bf9g73n2gxzlb5z0wrha02c28w8v07hp-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/b81bhaqfr3z8hyphwapna5rr75j9k8z6-python3.14-treq-26.7.0-dist \
  /nix/store/5ncn5y6mm1w6y4pkhp7drbisanyfjcfl-matrix-synapse-1.163.2 \
  /nix/store/zllm1a2qfm6gqfpqs3c1bm51rbz2s96l-python3.14-klein-24.8.0-dist \
  /nix/store/h0x2yawhqhjba05p6ji1fdqk292k73xa-gnome-keysign-1.3.0-dist \
  /nix/store/60q0hcpbwdqmpv00k1k1krzgn6hv6as2-sylkserver-6.6.0-dist \
  /nix/store/9da7gc26d75kv2dm3hb1jqar60hcq1xl-python3.13-git-annex-adapter-0.2.2-dist \
  /nix/store/9wxqrrn42rbsvrxhvr5y3k88pcswgig2-python3.14-git-annex-adapter-0.2.2-dist \
  /nix/store/xm1qc9jm0a7hrxl45qhy1js5xjsn9i1f-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/9vfzziip3cmi8fckfrxxrhgfg36rvils-gnome-keysign-1.3.0 \
  /nix/store/hv7rdz4vv1kbd877xna217999ccn5zbk-buildbot-4.3.0-dist \
  /nix/store/9f29pk8aj1f6d9j4pvyd9lwy51s45v5n-python3.13-magic-wormhole-mailbox-server-0.8.0-dist \
  /nix/store/79ks8yabblj668y399d6rq80sbkj00vh-python3.14-magic-wormhole-0.24.0 \
  /nix/store/ai9jhb0bgizafqa5bqq8zzsphlw86g4r-git-annex-10.20260421 \
  /nix/store/cfhvrp3bw1pn5kbmmbmg62sgy2j7csdh-python3.14-buildbot_badges-4.3.0 \
  /nix/store/292c3kqfdh9f50pmwga3yzig09fsk130-python3.14-heudiconv-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g078mw1b0dawrk8kv7s6p815652yf4mk-python3.13-klein-24.8.0-dist \
  /nix/store/1vn87f6in4j1wxv206vqqwn90irj8ya0-python3.14-datalad-1.3.4-dist \
  /nix/store/5msvfd36fp9g5lv9jx2gvj5j5hpbnlj4-buildbot-with-plugins-4.3.0 \
  /nix/store/qzdd481dgapcv21y4b1jmgflaw8s952y-git-annex-metadata-gui-0.2.0 \
  /nix/store/pvh5d1lshdx073gxwjg3vzhdnc0m9jbk-gnome-keysign-1.3.0 \
  /nix/store/w8rkm1xhpfmnmc7gbx0863fm8xbypdgn-python3.13-datalad-1.3.4-dist \
  /nix/store/gagxxdid12wx47zvy59xpas8jdijrkq5-python3.14-datalad-1.3.4 \
  /nix/store/jh6f76paizjdzw97mzszksrlbjsx1ar9-python3.13-magic-wormhole-mailbox-server-0.8.0-dist \
  /nix/store/isqwqd9zkm9pfhrha078flgj15b7c81s-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/hjskcv9x8zhm0rx50rk59n05wyw5j72b-python3.13-heudiconv-1.5.1 \
  /nix/store/n6m6212fn2w5kcd3m82aa4l3nnc1al37-python3.14-matrix-synapse-mjolnir-antispam-2.0.1 \
  /nix/store/s949wm05qcr60yy2racw3i3wr29116iv-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/0ag1lpwb2ag9qygns6b4bg7czijrk94m-python3.14-magic-wormhole-mailbox-server-0.8.0 \
  /nix/store/nvrp01w2k9d0zrv0di9xxxdg090lyyld-python3.13-klein-24.8.0 \
  /nix/store/hd0k3wj2qnmd88q79j409dymdd6rk1ah-sylkserver-6.6.0-dist \
  /nix/store/ia6spmns6bshh3hf7dzrdhafdr4rkp4a-python3.14-magic-wormhole-0.24.0 \
  /nix/store/ikgv72amffwwnanksim53kvz1kkbqdlh-python3.14-git-annex-adapter-0.2.2-dist \
  /nix/store/8idr4dpng318gg9a59m5z9g1x79ifmyx-python3.13-magic-wormhole-mailbox-server-0.8.0 \
  /nix/store/vy0a6l3gy3kq6bdk1jwb2rw86lbbnfwm-python3.14-datalad-1.3.4-dist \
  /nix/store/bd9v92xc0rw9fzwr7nvlaj9rznzx6jqy-python3.14-buildbot_badges-4.3.0 \
  /nix/store/5bi5kpnp86c9v2559nnx8f490h9dkyas-python3.13-git-annex-adapter-0.2.2-dist \
  /nix/store/9hasa2mlccjh88ik2vh6xjh38w5x2819-buildbot-4.3.0 \
  /nix/store/6vmmqxav41j3z1g71hghls7nwhfv4fn9-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/7bzzlj8gmla6acsxc66wagkgs85dpwyq-gnome-keysign-1.3.0-dist \
  /nix/store/v7zbcxl6flbs511m9mylcwh3xiv55qsa-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/cvamm9smcdgzbqn9plpk7pc90lwj2r0h-buildbot-4.3.0-dist \
  /nix/store/f70mp2ybsin5gxqz4ajnwr1064bzhqz3-python3.14-magic-wormhole-0.24.0-dist \
  /nix/store/rphji06ssf5jxvpq3sj77n3zn5r54sq4-python3.14-treq-26.7.0-dist \
  /nix/store/dg3nwyvppv1502d5wci619c2rc3hsc2z-python3.14-magic-wormhole-0.24.0 \
  /nix/store/wjs6l977s22r6fnnflfzf47y6qiiwmfx-python3.14-heudiconv-1.5.1 \
  /nix/store/jbw4v9a26knlzzbnfwv2fbmm0ffwlrqz-python3.14-magic-wormhole-mailbox-server-0.8.0-dist \
  /nix/store/skcw90m1dvhxd7229w26r1zngdrq055h-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/7admjvwhlj2q0za6rajyx7lcss7zvyfb-python3.14-treq-26.7.0 \
  /nix/store/28sxicqgi31ij1g9izg5lqhkd8fj3ndb-python3.13-git-annex-adapter-0.2.2 \
  /nix/store/igx8996hmg5ham8jsknplb3ji1bc7r5w-python3.14-klein-24.8.0 \
  /nix/store/hxash3kkpi3p9z435nhcddaza16a6k05-python3.14-datalad-1.3.4 \
  /nix/store/qg2amg2k6k40n1ngkqzfas0sm981bqav-python3.13-treq-26.7.0-dist \
  /nix/store/1aw9z8m6a12brpq6fxbsqixcmqmbdcnq-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/qlrbmhh303gz9py12zxjdx3f1lbxd41l-matrix-synapse-1.163.2 \
  /nix/store/vral9q8zv6z61wgzfpgk05zxplis73gj-git-annex-10.20260421-doc \
  /nix/store/k7r1pxi6sir5njfxphzrgy80a2crqxpg-git-annex-10.20260421 \
  /nix/store/bldwipqil7nbq3dldlz6k9yanj96ravj-python3.14-git-annex-adapter-0.2.2 \
  /nix/store/bik8a1ysvdf163xz92zkcq3l1aa7i02h-python3.14-magic-wormhole-0.24.0-dist \
  /nix/store/bwy6ax8mvbwb2ai0c5qk3cxf7ksikmml-python3.14-matrix-synapse-mjolnir-antispam-2.0.1-dist \
  /nix/store/g42wjzkrv0wy8r8h4a7xvbyr33y4clh2-matrix-synapse-1.163.2-dist \
  /nix/store/lj5akcxyj833gvkhvrzlq5inf4f86wvg-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/q2vlvbca7dqlwx23kgd8ifxlx8413r1k-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/s7f1365794kb2jwnhxm8ida8x3jxj8w4-python3.14-heudiconv-1.5.1-dist \
  /nix/store/p1ndxnj9i8r4ghild595zy1nkdaj4y7r-python3.14-buildbot_badges-4.3.0-dist \
  /nix/store/6gy7v6naqf7ipjj12i7q3rcrlccsz3a4-python3.13-magic-wormhole-0.24.0 \
  /nix/store/79hq9n2wzaik2ps983rh7ka16ar4dh2q-matrix-synapse-1.163.2 \
  /nix/store/65p5dhsazxgf0635493maikp2hd0p6sp-python3.13-treq-26.7.0 \
  /nix/store/55nysq7ihdq0dnshsay4zfqcr2vkl56k-python3.14-klein-24.8.0-dist \
  /nix/store/7vnkayp7bj056xqslahyschyily6qr21-python3.13-magic-wormhole-0.24.0-dist \
  /nix/store/b0fy0ma9cpi7xgdn7k7b6kj5xzx3zhsn-buildbot-with-plugins-4.3.0 \
  /nix/store/azr9l64hihli84hz9vfk973a84s8l1g0-python3.13-heudiconv-1.5.1-dist \
  /nix/store/vl47hv1v7kqd8zqd8q8584zpfg142ibb-git-annex-metadata-gui-0.2.0-dist \
  /nix/store/7310fwyw7ddg1nysk1gy4xh61q8rs0b8-sylkserver-6.6.0 \
  /nix/store/miishyxcs29c7pamisy0a76sy8pz9l7p-python3.13-datalad-1.3.4
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- datalad-gooey
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python313Packages.datalad-gooey

  :white_check_mark: 29 packages built:

- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot (buildbotPackages.buildbot)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- datalad
- magic-wormhole
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- gnome-keysign
- python313Packages.git-annex-adapter
- python313Packages.klein
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.treq
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.klein
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.treq
- python313Packages.magic-wormhole
- sylkserver
- python314Packages.heudiconv

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- datalad-gooey
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next
- python314Packages.datalad-gooey

  :white_check_mark: 31 packages built:

- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot (buildbotPackages.buildbot)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- datalad
- magic-wormhole
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- gnome-keysign
- python313Packages.datalad
- python313Packages.git-annex-adapter
- python313Packages.klein
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.treq
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.heudiconv
- python314Packages.klein
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.treq
- sylkserver
- python313Packages.heudiconv

---
### `aarch64-darwin` (sandbox = true)

  :x: 26 packages failed to build:

- buildbot (buildbotPackages.buildbot)
- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot-ui (buildbotPackages.buildbot-ui)
- datalad
- datalad-gooey
- git-annex (haskellPackages.git-annex)
- magic-wormhole
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python313Packages.klein
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.treq
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.git-annex-adapter
- python314Packages.heudiconv
- python314Packages.klein
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.treq
