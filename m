From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sorl-thumbnail: 12.11.0 -> 13.5.0
Date: Sat, 31 Oct 2026 13:44:36 +0000
Message-ID: <483519.c6544161757@nixpkgs.nixlore.dev>
In-Reply-To: <483519@nixpkgs.nixlore.dev>
References: <483519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483519#issuecomment-6544161757
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 483519`
Commit: [`1833e296ae9bc3ff714af87051ca1d3578996bb4`](https://github.com/NixOS/nixpkgs/commit/1833e296ae9bc3ff714af87051ca1d3578996bb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1833e296ae9bc3ff714af87051ca1d3578996bb4..pull/483519/head))
Merge: [`2e9e8c174de8f43a3d1f97db9241dc64f9cd97a0`](https://github.com/NixOS/nixpkgs/commit/2e9e8c174de8f43a3d1f97db9241dc64f9cd97a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41204565078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqyc0vaxavpd1vc0zr5wcd243n1zb0d3-python3.14-sorl-thumbnail-13.4.0-dist \
  /nix/store/kl5h8hpvjpary4wd7ys8036g4sm78nwy-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/83dkzpn8ndkgyh4jsl4c3w2d6i38pr2f-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/m3jv32n536jhrnc10rp9rb0vcylmvh7i-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/r95ppd9civ4w6h6gs032hxx5xkc03fqz-python3.14-netbox-documents-0.8.5 \
  /nix/store/n597s8fl3nfdz56ffvmipcdi5942lm6y-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/k1k454c9lcscx3ng0hg1244vj1a66139-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/wrvlkdv29qf06ms1ffahm46jy4liph9s-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/nja2a5nhxb44qzsa5h5sna56bly4i2ps-python3.14-netbox-routing-0.5.0 \
  /nix/store/fd5fjdyxw400v7y7a9cglzcwk8bbsppy-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/513rnvnf488p90zp9gmdk0dz33r8590f-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/jr14rv4w314lr2axa4ranps84jl5mj8p-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/ix3wnalas93j5p7gc0vjpgy98b3m6ldh-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/9rrfaf1x7izkz2ixbi269dazwf7qhq6m-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/kyfx2yk3p3gb04ywn3w0727iw8c1hd7s-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/6g0dc1vi41pc6kdlahn8ajmjlpwpfgh4-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/iwg596bc3dk2f6kh97vgr38cmhn1bpgb-python3.14-netbox-inventory-2.7.1 \
  /nix/store/lsnnci4hqj46769lwnvkvrv2almn43rm-python3.14-netbox-security-1.6.9-dist \
  /nix/store/976wf5izmcarh9cx5hdsya5myw7zq166-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/9i2q8af7c16xw8034g9j8vwc3j3l1gc4-python3.14-netbox-wdm-0.3.0 \
  /nix/store/drd25pp7bi0fyj0smbksw2v5la2ykcr1-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/g547mlmp9yw9pqbpryd9s1n3kbzd4cxi-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/7q37ln99yrpyc3cxk8js6fiqic4gp12n-python3.14-netbox-bgp-0.20.2 \
  /nix/store/5ilgqxs0iawhgngx9lbmg69jrvzjzbiz-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/iv12bbmmcrmrajhq99agvrv2vnpqnf85-python3.14-netbox-facts-0.1.1 \
  /nix/store/gm4h54694mnpkgxjxpq982f9s51wmy5f-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/gcnqazpl9l1l427dhmcafal9l3dv1603-python3.14-netbox-notices-1.3.0 \
  /nix/store/pz98yibnc0yb6y7zs0s8i7dndw9jm5lf-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/j98jqssp6128n0figf9qvwsp4g15cmbd-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/692d41zwk1kqz5ir44mjf7w7x11gjk16-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/mpymmhbhdprldijg9kh8m0mxc8hf8ilf-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/p6pcizz3j4agp9dm1wzl7yijbyn7d9lx-python3.13-sorl-thumbnail-13.4.0 \
  /nix/store/lgxq3fyp6440fcljsnxwqm8wfyrv8lgf-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/rb65rff0fhr5vypj7sahfjxk1lxs8rx9-python3.13-sorl-thumbnail-13.4.0-dist \
  /nix/store/03l8fb34mhv42zja7a0i7g1y7y8mxc96-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/2n0367qrxjimm9n92aqdnrkyc56iwfvl-python3.14-netbox-secrets-3.1.2 \
  /nix/store/29w1k6zssdcgib01sfg3jxsjw14zxxfm-python3.14-netbox-lists-4.0.4 \
  /nix/store/0fsv8m0l9hw09l9zdm3x9nzxf2i1maw1-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/1wjzmzsj8mmx75r9zv23d7fpdg8czab6-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/f4kb99cxfsq18zf0z1kcywp2r7kf1xnl-python3.14-netbox-security-1.6.9 \
  /nix/store/r4g7bs5qnlf0gbgzw51fg4swq9pxymas-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/kr5pzkasw9z2xfbakkq94q3b1jr175br-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/rry003qx7qb3hz0nixg72q4i60v8306z-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/4p5q9pqzkn1zvqb0j6d6m6lcgnbll7lc-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/4wn7ir9y0w8z3rnlv5bba12ikhjsrdzm-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/czdyhpaqbdifapcgs55014v2c082fam3-python3.14-netbox-sqids-0.3.0 \
  /nix/store/fim32192rqjpz32ymxprdb7p1r3zsvi7-python3.14-netbox-fms-0.5.1 \
  /nix/store/lvymjayri1lpp3hsk9k7rylzj6w0ch4m-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/r64cmhl04mm89layc3w18x7q36sgny9v-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/lpa3n6fkhcc32vvjj2miram8p8dnhj5i-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/ikzys511qdgfclxyq3z736sv0r14qj5j-netbox-4.7.3 \
  /nix/store/yqqd44gphmrd452bygkv4j9ihzzbbdzp-python3.14-sorl-thumbnail-13.4.0 \
  /nix/store/2hgrb7s11zmgrcfcfwr9mk0vy9m4b3la-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/083ycrzy42kdsjs81syi6smh713hpydn-python3.14-netbox-attachments-12.0.0 \
  /nix/store/b0wl0xb0zf7lq3sr12i6r5vw9rzshvdd-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/13npp8b1h9dpkm8i765616x9pmidrynx-python3.14-netbox-contract-2.5.0 \
  /nix/store/w19hrhwlh699176x11jqk01dxy9hmxxq-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/ky37hgsfmglsd78yw2z1awpapqfgd3bk-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/9c8zgafvamsd33x8nys734kpfm835hm7-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/vgc7bjw6vb147i2x4mmsym8z4nqgicsh-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/w06ypj2v1jwiw4qlscnzwz5yqldq9mvf-python3.14-netbox-lists-4.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6i7bwx1k73mfck7911xqmzhi523gk0a-python3.14-sorl-thumbnail-13.4.0-dist \
  /nix/store/bii9haph39psshv94d1z5rvhapivbapg-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/2asrlfaspq90crfgq1bj4c9krxklqjdd-python3.14-netbox-lists-4.0.4 \
  /nix/store/qmj578pkz44h3biysafvra4vfsbllzhc-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/i9nhzhzrj9nl2ks8zsa6fafqr8xchlcq-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/7xgd4k5nwjafx4f2fy52hcj4cv5yvwz9-python3.14-netbox-routing-0.5.0 \
  /nix/store/i83anhzyfrc3cmbhxjqrxh3gwj67v389-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/vjwswzaiszvcj9vacvc371wcw8p99xlc-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/0qwnyb1gmq5z79nglgsmh9ydz5554vfn-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/1337sy42azmnibxabspvf3vlvpc5ycaz-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/r81rvyd8ljq7h71vxlbc29701bp5n1d8-python3.14-sorl-thumbnail-13.4.0 \
  /nix/store/z54xvvlgajy59v7p8yvvplk6gaj4jk0q-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/9hpvhmrpv62shkabkjgwwk0lpi9sq2lf-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/6nd5wwn39d6h7b9jypycklssvhbxdddn-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/f0w6av78dzzgbdq0a2q1vidsr8kam6km-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/p773wdyjqb6bmrkf7n0wzp8wjr8mck17-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/rdw4ypkmncmki7x4wa4g9l8hmj8d7ilx-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/jbjljrcgv85k76vgj2czknlvg47bjp4v-netbox-4.7.3 \
  /nix/store/lhr47k2bvcpx54wwzp60ga0389plc5jc-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/5a571a6mv3567s3ldrjbmv0p43qg69s3-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/x7za2rx5hjr35pwcmaq0hjp5s82dwdzs-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/gf9si58z61k7c0w0jsl17k4mjq63nr9a-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/bj41bw1m1bs6y48a3sc6d6dh0ksfd65a-python3.14-netbox-sqids-0.3.0 \
  /nix/store/8kija81yz1bj95q2yj8cq4dkl9nkkabh-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/7lqpqp2z2i9gyw89p6d4d13ghhiflpdf-python3.14-netbox-inventory-2.7.1 \
  /nix/store/fdv3l8r0qk12fvgl74ad1yswqn5pc865-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/zhmlsv0vsfq6pn424z09ha9cybzj7x3s-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/28d8apap6v89xxl44sjnsr4x8sxw98xk-python3.13-sorl-thumbnail-13.4.0-dist \
  /nix/store/67wj1r9lvsjz7w76pia2jjhrfh0sm3a8-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/rncq1j5nnwlacc04smm92nn7w5la73dv-python3.14-netbox-security-1.6.9-dist \
  /nix/store/4x50vjgpmk8cxkjyvr4577287d28z1wp-python3.14-netbox-fms-0.5.1 \
  /nix/store/ayb5cvl45sgindw9br3b7fd046s0cxs8-python3.14-netbox-documents-0.8.5 \
  /nix/store/qfdjkmkqwhxapnq4s6jhjnb2szifkb7p-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/s7awllzs724pdqi6qj795rxkm0mvjqa1-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/1h2wclrwyqdadbm4zsj3wfz83imkpdjz-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/g381sc4sgz610alsrjgppi723vw6vkba-python3.14-netbox-notices-1.3.0 \
  /nix/store/8fz8s8w5qrhzxarf3z9q5v0l9j2bih73-python3.14-netbox-wdm-0.3.0 \
  /nix/store/f8sy3563am2ll3c37nmlldn71d8kq3rf-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/zhvzvpxxknjxhjrcis9pdbb95nsyg2jv-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/59w3mbw0gkdl70favg3i1z51qjjp5923-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/a5hs6rbclw3dzn5qd52zn8ksv1k1a2gy-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/xbpn46bj09kr1k9k73yi11vmc3xbfxxq-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/12n5np4c9nan29kqc2dwib6rr7d4arx9-python3.14-netbox-facts-0.1.1 \
  /nix/store/54qcbv7cj99qs2458466yfghwvyddxm2-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/h3192fqfz4labnw1fgc9jl04q0ga9pwv-python3.14-netbox-contract-2.5.0 \
  /nix/store/rsbgj3ny2222x6ih4ljmkfpib2l96xzr-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/bwbj9ci5nr1fk5lgnw7nkb2jigvsfbdd-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/qxjir6pc0kamnpv4zrl22kvvfvh8922w-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/piv9f0mxqfrzj0j34amyzxy7pic8j5i5-python3.14-netbox-secrets-3.1.2 \
  /nix/store/wpf26ylgpzb2xjyy5qj749wa5jgb021a-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/im8fjggjgzzlpc24g1645ymdxda45q0z-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/g5x7i8w7vi0nabka1djnv58gy0q0pp2i-python3.14-netbox-security-1.6.9 \
  /nix/store/mp5qahbfcfjzni7i2gz9z3ga5g5v9x3i-python3.14-netbox-bgp-0.20.2 \
  /nix/store/kxgwlqcpbnp1hnnicpqnk92x0p0c1b1p-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/8ibkfnr5h3f1a14rjm0za3ib1v0ivg3w-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/5bxj6axnl0fm1xjm9gd55wq5bqd0p1gp-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/7pf0s7pxixhl8d2g181x292jk04016gz-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/7blbimxyryybyd716xr1x45g3qnp816w-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/298lc0cj8f8n0k4r77q06vm5jq1fqlvy-python3.14-netbox-attachments-12.0.0 \
  /nix/store/i4glrc8hgysnnm4vqfiv5ynv3zgzgj6b-python3.13-sorl-thumbnail-13.4.0 \
  /nix/store/rvcvyh8xmcac587cpn65m7972wyjcw0v-python3.14-netbox-data-flows-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c6ja5jl59cpv6zrhnawsb1555aln6lg-python3.13-sorl-thumbnail-13.4.0-dist \
  /nix/store/grzjhi5kdqq1b23scbyrn7r0rywjdr49-python3.13-sorl-thumbnail-13.4.0 \
  /nix/store/jcwy7y9hkny3xdr3r7bskaw6qc1gdiyh-python3.14-sorl-thumbnail-13.4.0 \
  /nix/store/xn0dv3yckbizxlfs0yksfw1mfnws9zpd-python3.14-sorl-thumbnail-13.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-facts
- python314Packages.sorl-thumbnail
- netboxPlugins.netbox-reorder-rack
- python313Packages.sorl-thumbnail

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-config-backup
- python314Packages.sorl-thumbnail
- python313Packages.sorl-thumbnail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sorl-thumbnail
- python314Packages.sorl-thumbnail
