From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backrefs: 6.0.1 -> 6.1
Date: Sun, 23 Nov 2025 16:53:00 +0000
Message-ID: <464164.c3568148210@nixpkgs.nixlore.dev>
In-Reply-To: <464164@nixpkgs.nixlore.dev>
References: <464164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464164#issuecomment-3568148210
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#464164](https://github.com/NixOS/nixpkgs/pull/464164)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464164`
Commit: [`689f5648babdc4f02cfbbbab27225661af000332`](https://github.com/NixOS/nixpkgs/commit/689f5648babdc4f02cfbbbab27225661af000332) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/689f5648babdc4f02cfbbbab27225661af000332..pull/464164/head))
Merge: [`304bd816e0779972d69319e95021981ac4582fbb`](https://github.com/NixOS/nixpkgs/commit/304bd816e0779972d69319e95021981ac4582fbb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19613332933

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464164-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mz7y9w3nhjjj6y8bzq8s0qf1nyh76f9a-python3.13-copier-9.11.0 \
  /nix/store/0w0v2jwqdswh0l70h07wpmapa8js3b1k-python3.13-copier-9.11.0-dist \
  /nix/store/g68m6xafhk13n6w0nwbwsr9vvd9ymd1w-netbox-4.4.6 \
  /nix/store/kphq73wz3qb4fk2mgbzc0f2dkbz82vka-ntfy-sh-2.14.0 \
  /nix/store/jjm1x61jklj65nicvzaf505c77x7fs22-payloadsallthethings-2025.1 \
  /nix/store/pfg6jpl8fflzd6alv5fj3jzjy0c6jpcp-payloadsallthethings-2025.1-doc \
  /nix/store/drf1amjym0b5r257amd6zz7ks5inh164-python3.12-backrefs-6.1 \
  /nix/store/164nw85nvbi6labmc77fqd8a6rdcgwcj-python3.12-backrefs-6.1-dist \
  /nix/store/1w30qp4h05vyz74chmph974chxrj3mm6-python3.12-canals-0.11.0 \
  /nix/store/w505y0kcpd72x7msl02whnw8krqcqild-python3.12-canals-0.11.0-dist \
  /nix/store/rd2sry7hjz8kvm9319v1r6khvmd4va5q-python3.12-copier-template-tester-2.2.0 \
  /nix/store/w4fk7izji5dlnbxgsw59qfv0v3raqr8g-python3.12-copier-template-tester-2.2.0-dist \
  /nix/store/fnby4c4hp3mwsn7bsi2grf3pjv8qb0zv-python3.12-copier-9.11.0 \
  /nix/store/bg1pr9hsc20wg7nh2imi3xxqcg62zjs6-python3.12-copier-9.11.0-dist \
  /nix/store/bglmyjkygvibi9azcy5jrym97rqzvlmf-python3.12-mkdocs-autorefs-1.4.3 \
  /nix/store/bivq43hf049yvr647fdkk4z7x2mds152-python3.12-mkdocs-autorefs-1.4.3-dist \
  /nix/store/4bhgwy6iln92fxjyq455x2vi2fibrkqf-python3.12-mkdocs-awesome-nav-3.2.0 \
  /nix/store/3pwgxh1fyrdsskb4nvnn1p5778j4h5xv-python3.12-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/dg9ynq0lcrdpc580mx553ax265nrp579-python3.12-mkdocs-glightbox-0.5.2 \
  /nix/store/pzggk02y1kc7pl7pypbz2j90b8pqp3kz-python3.12-mkdocs-glightbox-0.5.2-dist \
  /nix/store/zlckgnw793rc43l2qkd8v3pwc20kwzk2-python3.12-mkdocs-jupyter-0.25.1 \
  /nix/store/9vsy96mcqr9pbhvavx0s6m57xwhk30a9-python3.12-mkdocs-jupyter-0.25.1-dist \
  /nix/store/4w68dl20rw7637a4wj33naz8zj8285j4-python3.12-mkdocs-macros-plugin-1.3.9 \
  /nix/store/3ra3fdkf1zavwrmm8a8nw8f457z20ga2-python3.12-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/5qbhwdaqjn0l7cx9ipc3anz7pbm43gmy-python3.12-mkdocs-material-9.7.0 \
  /nix/store/m1vs2cl90qwwm3250kx9cw6qlkn6ss5q-python3.12-mkdocs-material-9.7.0-dist \
  /nix/store/238v984s4l2ylkykvwc6ra945hm9hia3-python3.12-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/zd1nfg9wc6l8saq2v5hnlc0qxg49zk8w-python3.12-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/xysqna12vqgqgwsqv7r5nrgn814r2p8w-python3.12-mkdocs-redoc-tag-0.2.0 \
  /nix/store/smndl0rrbbnk3sw8gm0bcyxsdl4gbcmm-python3.12-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/ck3b0r0r3q427kq1hnyjn9kxzbxw1n6r-python3.12-mkdocs-section-index-0.3.10 \
  /nix/store/yi7sl1xgm7ch9wm54i86ha3pw3h0j6gp-python3.12-mkdocs-section-index-0.3.10-dist \
  /nix/store/ifg6cxdxvk8jrb9n9xxq78alxfgl6sn8-python3.12-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/nqqf5crsl3w3fl5if63r97bnl2fx52k7-python3.12-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/k2pyf2fk7zfg6dxl8wzbcnk2hk6x0i4h-python3.12-mkdocstrings-python-1.19.0 \
  /nix/store/rhkjdvm6zgi27dagaqcprxxwvkq27zf3-python3.12-mkdocstrings-python-1.19.0-dist \
  /nix/store/9ka84vyid6acr9pxa7ny80dcc6jyd05y-python3.12-mkdocstrings-0.30.1 \
  /nix/store/wz6nx57laps2szqp9gin8zd19jzzxbin-python3.12-mkdocstrings-0.30.1-dist \
  /nix/store/9y1r3a5i5mdysyvl8lmiczhsgvwc308y-python3.12-netbox-bgp-0.17.0 \
  /nix/store/j62jcm3imkwwwfbyn09pjnjm1szwpb6g-python3.12-netbox-bgp-0.17.0-dist \
  /nix/store/lh1p9r1iwfhszxryji9inlacv25li2rk-python3.12-netbox-documents-0.7.4 \
  /nix/store/3621acpsd1wmq13vd6azxkrdnfdcy0dd-python3.12-netbox-documents-0.7.4-dist \
  /nix/store/j5ckz27hr609c3g8y0jqwnr9pych8k0d-python3.12-netbox-interface-synchronization-4.1.7 \
  /nix/store/kdcv7zl95f5asbz9pv6ly4fjqznqd6bk-python3.12-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/zv2fhsgybkqcl9k0231rsh0zcmj5qv1j-python3.12-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/rq10p4svkjkcl23r8m2f5k4dv78y4ywa-python3.12-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/f0g4930pjllnmc9jvxp3wnz5cff21i2h-python3.12-netbox-qrcode-0.0.19 \
  /nix/store/qccf5801wl7kfzsc914iiw7f9szz4w8r-python3.12-netbox-qrcode-0.0.19-dist \
  /nix/store/ygh40pkgbkyq8p5n69qx4dxdr8iydjnj-python3.12-netbox-reorder-rack-1.1.4 \
  /nix/store/vck93fzryz7pn65qvspgccbfaqja521x-python3.12-netbox-reorder-rack-1.1.4-dist \
  /nix/store/yswawmx704wdqficsj0irs5x4y25fpjw-python3.12-netbox-routing-0.3.1 \
  /nix/store/gir10czmgdxm5risb9301347hgpzs1g6-python3.12-netbox-routing-0.3.1-dist \
  /nix/store/c56bjyznwggfcwzpad9alh449gzacp2c-python3.13-backrefs-6.1 \
  /nix/store/vfhqjd9dykxskcvchm287xsiqs9c2bs3-python3.13-backrefs-6.1-dist \
  /nix/store/xf7vz39wh1qfj1i70q3sjiiybiw749nv-python3.13-canals-0.11.0 \
  /nix/store/s9qz9xvw78s65h8bq5ah0kzhfypl8dhw-python3.13-canals-0.11.0-dist \
  /nix/store/bpxjlmzyvb6mj1h4qzrvl22y3xfgcxn6-python3.13-copier-template-tester-2.2.0 \
  /nix/store/ikm7awvqbcdlqxdzf47dlkxq4scahh83-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/kiqnp8g9vasq1cg6xq5y3pxlpcni12kc-python3.13-mkdocs-autorefs-1.4.3 \
  /nix/store/mdsjpwghk942wg26j10ry68z8gdan9km-python3.13-mkdocs-autorefs-1.4.3-dist \
  /nix/store/26psimdk2b7y1k6i9l2afdqcfxavmrf7-python3.13-mkdocs-awesome-nav-3.2.0 \
  /nix/store/8qa20wwb0113pxg70a00ir9i0wzq6knj-python3.13-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/w7qj33m1kjzp9cx4p06czhkmylnzcm78-python3.13-mkdocs-glightbox-0.5.2 \
  /nix/store/d13ipa69mki0v859z3cg0x13a3969fcf-python3.13-mkdocs-glightbox-0.5.2-dist \
  /nix/store/lyrhryrx698m88ally5cyxf6g9mpw5q2-python3.13-mkdocs-jupyter-0.25.1 \
  /nix/store/ax6w32k6yb5w3rfdgc9cdlxdbn0w9vjj-python3.13-mkdocs-jupyter-0.25.1-dist \
  /nix/store/2d2q28112rpxjvfckvcsqk0zkb4xjszc-python3.13-mkdocs-macros-plugin-1.3.9 \
  /nix/store/j18aaav63wzlz2wg7clxwq4vz7218d0r-python3.13-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/m6nsb3ynlc5yfbyzxmsb2i1l2adp0lhk-python3.13-mkdocs-material-9.7.0 \
  /nix/store/hhh49nb7p5f4x1h69971qrm8cg7gjlnv-python3.13-mkdocs-material-9.7.0-dist \
  /nix/store/h2y380lxcaag495jsxxmm4riih8c61j8-python3.13-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/vvx7a3b6kifbs5zn0klprgzr94v8gz3m-python3.13-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/cxyn45wccz4wvy5h65qk9zkmz5qgp8dv-python3.13-mkdocs-redoc-tag-0.2.0 \
  /nix/store/paydnkm49nkjmyskl4bya9gbgxy4kvxc-python3.13-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/75kv969saxsmf0ykhha1mqk2w8zyqlq7-python3.13-mkdocs-section-index-0.3.10 \
  /nix/store/ijf92hjzwm5xxl0znhwf5zwl0rywjm1s-python3.13-mkdocs-section-index-0.3.10-dist \
  /nix/store/0wrmjzhk529knhrjcr2113ljpdhazs7x-python3.13-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/kmbkrpfr9hqyd1lfrmyw0dk81417j1iy-python3.13-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/0lixg8nphv3gbsmhw618xrsfbvrlgbfw-python3.13-mkdocstrings-python-1.19.0 \
  /nix/store/ismgym94q187mzmj14vnh0hw2m4i303m-python3.13-mkdocstrings-python-1.19.0-dist \
  /nix/store/qsxwpr0bjivj498civsrhgrvzga51v1v-python3.13-mkdocstrings-0.30.1 \
  /nix/store/yr0bxwwhnz57hm82n2arqjnw227v133w-python3.13-mkdocstrings-0.30.1-dist \
  /nix/store/25b5hjfadknlgl4q8nmxwv8zi2pyiqd3-python3.13-netbox-attachments-9.0.0 \
  /nix/store/npy7hfvzwi74hp09037d4js3158cwqkm-python3.13-netbox-attachments-9.0.0-dist \
  /nix/store/6qmqjbj5illqdqa9bngdz1c496pakvsk-python3.13-netbox-bgp-0.17.0 \
  /nix/store/6vg88am9avpl2qwgh0nxzk1fph9l2w8r-python3.13-netbox-bgp-0.17.0-dist \
  /nix/store/7fr6lba9gljhkysgc1kbvlgdgmgflkp8-python3.13-netbox-contract-2.4.2 \
  /nix/store/l0kw2d28dilv4xr3n0703040yi0w24di-python3.13-netbox-contract-2.4.2-dist \
  /nix/store/djxnlva6zylf3qixwd14xkhrf66nkyvx-python3.13-netbox-documents-0.7.4 \
  /nix/store/bl46982s362gn2yvpb9ll41lfbvrac9p-python3.13-netbox-documents-0.7.4-dist \
  /nix/store/f828mvxjj0nna5pf849dzr1jpb99ajm1-python3.13-netbox-floorplan-plugin-0.8.0 \
  /nix/store/jhhnksj6idm9p8ijyq1lqfn1lgjhsnzz-python3.13-netbox-floorplan-plugin-0.8.0-dist \
  /nix/store/mf3lw8yaryd0cwa9irljy5358nwz8n4c-python3.13-netbox-interface-synchronization-4.1.7 \
  /nix/store/1b47p4whmzr9h2nz7v5x0r9aqr8hz67b-python3.13-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/0i2r9q4j56nrqvj9hry09f5gkr61mc5m-python3.13-netbox-napalm-plugin-0.3.3 \
  /nix/store/w6y8l0dxcw9s0b63bgxw1s2s1f2gdczz-python3.13-netbox-napalm-plugin-0.3.3-dist \
  /nix/store/3nba8bcd2zyp1hzqvaw2nl6xwy2jgq0r-python3.13-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/0mz78yhfp03bd88z6hvw2lzz57fqwzwp-python3.13-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/xr63l2p3iykp9ddai64b2h1fj3xivw16-python3.13-netbox-qrcode-0.0.19 \
  /nix/store/zw1hddn6daf0j0k1s20kapkf8yxzaav4-python3.13-netbox-qrcode-0.0.19-dist \
  /nix/store/fdzm9mfrsydnrbfpzlwhkag0ch37r5h4-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/pz8g2n4c9qgwgx4jvkr08i157wdwm5i4-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/lhxa310bbhdkcvbh000aaz6qwh6j6xgk-python3.13-netbox-routing-0.3.1 \
  /nix/store/qj5n1s46an9psgzsk87r4kvq7378zm2w-python3.13-netbox-routing-0.3.1-dist \
  /nix/store/n2j52xr33j39dfnk2hirrbpibik41f95-python3.13-netbox-topology-views-4.4.0 \
  /nix/store/j0z5yfnvbsyqa9d3g8ld2in9s5r9gjr7-python3.13-netbox-topology-views-4.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464164-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1x105a4bkn5z0669z64i4bgxwwcwiswm-python3.13-copier-9.11.0 \
  /nix/store/i0jljm7jab290pyjw0zjj9dcw6i5c4pj-python3.13-copier-9.11.0-dist \
  /nix/store/7mq5xb26l621mj1gqjd0ldfn0kaxx2vf-netbox-4.4.6 \
  /nix/store/mcp0z31qb1qi0pgxfzs432ycf00ci60g-ntfy-sh-2.14.0 \
  /nix/store/2cps9jrqx6759vlyaq0zflrlfyc3fx8j-payloadsallthethings-2025.1 \
  /nix/store/faqrfnya1cwyvba4k8jyhk8qb1h5vq6g-payloadsallthethings-2025.1-doc \
  /nix/store/hmr6l2334pn405454rl6kqsfmp1q52jn-python3.12-backrefs-6.1 \
  /nix/store/56prwkqkhplf0rwiqmm25h7rqmhdpmsc-python3.12-backrefs-6.1-dist \
  /nix/store/bmrxpa0ww3mdwbgf3am3dl2ncazvmnq7-python3.12-canals-0.11.0 \
  /nix/store/s1jswlvdakgfsrnkqs70bcvad5d022ih-python3.12-canals-0.11.0-dist \
  /nix/store/mbp3w0q53zfg6x8c1fssa3swwgrkynd7-python3.12-copier-9.11.0 \
  /nix/store/4bp33xcbrhyvf2r8i8czzw73gzng2s0m-python3.12-copier-template-tester-2.2.0 \
  /nix/store/cz09x38qbzdfvykfg0vym4hmxhhwdxs3-python3.12-copier-template-tester-2.2.0-dist \
  /nix/store/mar1kla0n2b0h5wmnxw8kwn8kqrbsy4p-python3.12-copier-9.11.0-dist \
  /nix/store/5rsad304k4mns8dar9189i6mnw9zakbm-python3.12-mkdocs-autorefs-1.4.3 \
  /nix/store/2y1pdfrf2k1fx39g61r2ay8f2jgq7c5w-python3.12-mkdocs-autorefs-1.4.3-dist \
  /nix/store/zhx0cw0n06wmkawhzw33j5f4l5vi7n44-python3.12-mkdocs-awesome-nav-3.2.0 \
  /nix/store/hvv5d4k5vlbb87yavm2saazlxk8a4i93-python3.12-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/mnn77sh5aj35j31afyj1r7pwgf4a81qi-python3.12-mkdocs-glightbox-0.5.2 \
  /nix/store/4sq96kdxp9v2zs91pzvgq9i1zx8shkkw-python3.12-mkdocs-glightbox-0.5.2-dist \
  /nix/store/j0yymfn7m1ah4vpf16q2w0jg1xslszzl-python3.12-mkdocs-jupyter-0.25.1 \
  /nix/store/sap2j1f9bnmqbwkh2x05lbz317jys58w-python3.12-mkdocs-jupyter-0.25.1-dist \
  /nix/store/yivv06zsw8pbgl7wmsnfshww50g02l1k-python3.12-mkdocs-macros-plugin-1.3.9 \
  /nix/store/79ygb7axdwlv9r9yiylhp7qpj6gjlhlj-python3.12-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/qw4q5338pm7257944f02ca091x2311wq-python3.12-mkdocs-material-9.7.0 \
  /nix/store/p099hf1yd1dgha5498lklmfdxxxs2hp4-python3.12-mkdocs-material-9.7.0-dist \
  /nix/store/4nyrkc04mdajwhp9b5p31d279biy37sn-python3.12-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/4frc671n94qsxr3fsqp6f98dy0vjlk71-python3.12-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/3i421vjs2x1lgk76q8pk91cj1jw73zsp-python3.12-mkdocs-redoc-tag-0.2.0 \
  /nix/store/9kc0lnclfksgn1s6c9blmqrcl8ryym5x-python3.12-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/kn93jnrrkg0myn58957asgkmvvcmh8hh-python3.12-mkdocs-section-index-0.3.10 \
  /nix/store/z868ldm286zmm4mdh4jc91537gk8fpss-python3.12-mkdocs-section-index-0.3.10-dist \
  /nix/store/irazf965sbhbk80d2si1f4r8xz82sy5v-python3.12-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/nxigfjkk0b6hbkvwn0ydn3sybzmrb847-python3.12-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/d40cxixwflb8pijrvq1skl6hlfw5qxld-python3.12-mkdocstrings-0.30.1 \
  /nix/store/hwcyiczq6qjpkik8xj5s203jgaddqfbd-python3.12-mkdocstrings-python-1.19.0 \
  /nix/store/2c4gpaf3p2nd7sx1hfjmxnrl0481bgv3-python3.12-mkdocstrings-python-1.19.0-dist \
  /nix/store/3mjzzlh1rnci1iv2ng31k01lq9pywi32-python3.12-mkdocstrings-0.30.1-dist \
  /nix/store/bax1d6zc466ii7v2rv2h3w86ng5z61x6-python3.12-netbox-bgp-0.17.0 \
  /nix/store/sn7gayv4bhanw2v7qydpwsh9fcrhb8w0-python3.12-netbox-bgp-0.17.0-dist \
  /nix/store/bpjiwh4a8xk0c8h9c5awp9skrhjgjvpr-python3.12-netbox-documents-0.7.4 \
  /nix/store/84db196vvbfzayykn75xnygs0vjgh2xb-python3.12-netbox-documents-0.7.4-dist \
  /nix/store/x17c7bmxlxs8z2l5r1aj2ba62dll451d-python3.12-netbox-interface-synchronization-4.1.7 \
  /nix/store/lnj7yq69x7lsbvw200rsqrwg6vawid3r-python3.12-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/f8gqf41awi56h5134imj8wj6c9wj4lj8-python3.12-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/icmmsmf2gmnmp5jrin0aawwm4jd4kprj-python3.12-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/np07mlwk9dvv1qs6zf0h5rm6iywlz48l-python3.12-netbox-qrcode-0.0.19 \
  /nix/store/qi9c6m907ll8w1hsmzl09g3mgrghjrsa-python3.12-netbox-qrcode-0.0.19-dist \
  /nix/store/4ibf6ihiww34zlh1c19fwfid36zp71bg-python3.12-netbox-reorder-rack-1.1.4 \
  /nix/store/1byjc6rkprwqb462j6amv8n5b65f5dfg-python3.12-netbox-reorder-rack-1.1.4-dist \
  /nix/store/4w25akrn3a0q4rdazfaq1v21vcwjk3gj-python3.12-netbox-routing-0.3.1 \
  /nix/store/iw5al5baz4kljq7qcbiis0h5qbamdk6q-python3.12-netbox-routing-0.3.1-dist \
  /nix/store/pyhr33z8a6jxkv37rhi014d0czp5s5h0-python3.13-backrefs-6.1 \
  /nix/store/l7lgwpg922qssxhpkagm106d9cfhbr29-python3.13-backrefs-6.1-dist \
  /nix/store/536bk5g45s6cvz46g92flljimdzbjzpd-python3.13-canals-0.11.0 \
  /nix/store/rjm9ww000ccnag1j8fg5glbai09j66dw-python3.13-canals-0.11.0-dist \
  /nix/store/2q2713fksxfsq2dyhpgxvs3qdhwz15q6-python3.13-copier-template-tester-2.2.0 \
  /nix/store/gmf686qj9a4434whpm4v3w6rm5b7smvp-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/mgzyi87jkmvwy8izjlw3gkmhbjqx8269-python3.13-mkdocs-autorefs-1.4.3 \
  /nix/store/wwnpdqjql00x69khml5inmy1654l6svs-python3.13-mkdocs-autorefs-1.4.3-dist \
  /nix/store/qwr24hq0vz2g1g2hh8jgdma9qnc115hy-python3.13-mkdocs-awesome-nav-3.2.0 \
  /nix/store/p6irifn6yqw2wbs0m8klpc6s3f7vsd0q-python3.13-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/dw1gz3qnv7ra2y8r31h0vl6i3g2ivbd4-python3.13-mkdocs-glightbox-0.5.2 \
  /nix/store/32pq9wnparh0xd511q7a4yrhfb63fkp5-python3.13-mkdocs-glightbox-0.5.2-dist \
  /nix/store/d00200bw3m4dc5ijqpl57dl5s3cp106a-python3.13-mkdocs-jupyter-0.25.1 \
  /nix/store/n2fhw1am27d6dbmia1xdbsw7n9y6vv5x-python3.13-mkdocs-jupyter-0.25.1-dist \
  /nix/store/8w83ip7j923dkyd1f45vi1s0r3rzlb60-python3.13-mkdocs-macros-plugin-1.3.9 \
  /nix/store/dk8i6anqa0nkrlqyz83qyvnb1vpwpzic-python3.13-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/i9d7drw4f2x0bi4k3qv6vhq98nqcm4kp-python3.13-mkdocs-material-9.7.0 \
  /nix/store/0pwfi4g9180ajgs9pdskdc49l6ggi692-python3.13-mkdocs-material-9.7.0-dist \
  /nix/store/mnzmpfgndgsx2a6hhin9yr025i3c435w-python3.13-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/92f18l5ah56pf0an1460m0q62xfnvdrx-python3.13-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/xx0c6anqk7axscnf8awzggy71l6i6ns2-python3.13-mkdocs-redoc-tag-0.2.0 \
  /nix/store/7qc4dsf7j9623by6bsfdg5zrvqr3vd8x-python3.13-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/bairqhzzk2fizygy742jpwg5x4w2rirm-python3.13-mkdocs-section-index-0.3.10 \
  /nix/store/2x803bz39jwl7sj706p3215hv8fkvx0v-python3.13-mkdocs-section-index-0.3.10-dist \
  /nix/store/wm95kb4zvqg645ld3918r9z815pd6dmk-python3.13-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/vj4sm8xv3yyrl52vb2w2bnni6zy8sq2w-python3.13-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/d26hrjldm3ms4b5gri0fnsfbk2cwy640-python3.13-mkdocstrings-0.30.1 \
  /nix/store/w1sraik2zlk7pw76bwlkpxjw6r14gq2c-python3.13-mkdocstrings-python-1.19.0 \
  /nix/store/a9y8jx75z3l7sc8ygij756g3g5wqc5la-python3.13-mkdocstrings-python-1.19.0-dist \
  /nix/store/im97a00h57fx6ai03lzrkbb7na7qrljv-python3.13-mkdocstrings-0.30.1-dist \
  /nix/store/y6ijvbwjj8sq24i8h7amksjw8b6qq0q2-python3.13-netbox-attachments-9.0.0 \
  /nix/store/28y6c07ab17b5zxzlmwwshw1qxb5rk4p-python3.13-netbox-attachments-9.0.0-dist \
  /nix/store/r38xh8s56zdhdbvybyg9mjxd3rd5cxlb-python3.13-netbox-bgp-0.17.0 \
  /nix/store/xap9jjrp61gxxah9n2zmdaqa7fdq3mix-python3.13-netbox-bgp-0.17.0-dist \
  /nix/store/cy48kn32ks32jbxay1ispl99mjxhc8z7-python3.13-netbox-contract-2.4.2 \
  /nix/store/530ffxlywghqm29w0hnljb60b3cgw05q-python3.13-netbox-contract-2.4.2-dist \
  /nix/store/bq8ra82r9pialnq7j4q7krkzaw2fz9n7-python3.13-netbox-documents-0.7.4 \
  /nix/store/809nyb6i4y66w9n5ynk89j4db863czxy-python3.13-netbox-documents-0.7.4-dist \
  /nix/store/dh7hhfa6wwwby5b0zsc5r4rhqwqzzw7n-python3.13-netbox-floorplan-plugin-0.8.0 \
  /nix/store/5a2psizpsha417zvang9b4qhkabj9lnz-python3.13-netbox-floorplan-plugin-0.8.0-dist \
  /nix/store/y574j86rj8cv9jrdlwlcnxv86arab5x9-python3.13-netbox-interface-synchronization-4.1.7 \
  /nix/store/0ncsx4c4lxy34j4qk5ic0rmw03nxag2q-python3.13-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/r2n579dsaz2al4ns842wj9px2gx9gvz8-python3.13-netbox-napalm-plugin-0.3.3 \
  /nix/store/mzlpy1mzgh2wqarphv15bcn09dy5ffqs-python3.13-netbox-napalm-plugin-0.3.3-dist \
  /nix/store/dab3a76pxnxmbkg186kh9w5vpz28pvc9-python3.13-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/my155qjcdcazjs3709jnf6fx89j3yzsa-python3.13-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/p716mj0sjd80b67nvpfarb93i6j0fp2r-python3.13-netbox-qrcode-0.0.19 \
  /nix/store/gc7b8hrjs72gd756q2gs9qc3ilcz61xq-python3.13-netbox-qrcode-0.0.19-dist \
  /nix/store/3hx2v29w8s2d02qw441fyg74qm7d3ziw-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/wwjy5jhkd45d0fskzd6c6yc42l400r7k-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/zkh6k4w6bj8mlrqs6x33fgyssgwmhg1i-python3.13-netbox-routing-0.3.1 \
  /nix/store/0j5mszry3zihny6wxmqm231w3j45w70r-python3.13-netbox-routing-0.3.1-dist \
  /nix/store/5mhzmbrr9qfi4cz0nnnfzavap2pzal05-python3.13-netbox-topology-views-4.4.0 \
  /nix/store/pchvqjcj1r9i4n7cnjifwl0rrfnwr5qj-python3.13-netbox-topology-views-4.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464164-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mjdm4p44n5p2hgjx51sr1niyd06p7c7d-python3.13-copier-9.11.0 \
  /nix/store/c2asck1zaji2lqaazg0sc1mwxy3hvhvk-python3.13-copier-9.11.0-dist \
  /nix/store/6sq48ak2ixg2my9g6skn19qhxi0k1cg3-netbox-4.4.6 \
  /nix/store/b0cyddqglqzykn45il6qlvqhjx8l692g-ntfy-sh-2.14.0 \
  /nix/store/f3bli3ibii0apkwz2cjx4sbcc7xw3p2f-payloadsallthethings-2025.1 \
  /nix/store/2s4q7rbg08wijcp351d07xi2fb105rns-payloadsallthethings-2025.1-doc \
  /nix/store/zl0k9wn129f5sh1ynahm4zqz9bl4a47k-python3.12-backrefs-6.1 \
  /nix/store/pd188s5v4br0x9wpgd6r193amqvrsxij-python3.12-backrefs-6.1-dist \
  /nix/store/1f6fzmvyb212bn07ba6bfnmn2r5zqwx9-python3.12-canals-0.11.0 \
  /nix/store/wjk1nc83z24qn2d6wbdjp2s916cm6fsk-python3.12-canals-0.11.0-dist \
  /nix/store/0b60ixg513qp417g1w2llaxhp6sl5kwy-python3.12-copier-template-tester-2.2.0 \
  /nix/store/p6fa1phgrm5whpv96lq19fl4snrpm5b1-python3.12-copier-template-tester-2.2.0-dist \
  /nix/store/58mx99k0vwk7whd1k6rqcgh4fy7kljfc-python3.12-copier-9.11.0 \
  /nix/store/vz9y5lq29dnyc5wigxfhgyd3p3wijq2a-python3.12-copier-9.11.0-dist \
  /nix/store/pbkcmsam249bixcidhf54c12m5ap3jp6-python3.12-mkdocs-autorefs-1.4.3 \
  /nix/store/pfq3742hdk9d4ni51q5yy5as6ps7v5nj-python3.12-mkdocs-autorefs-1.4.3-dist \
  /nix/store/4agphm3xk7bmjgrli06l4i4nxa0nlra1-python3.12-mkdocs-awesome-nav-3.2.0 \
  /nix/store/5z6qlgddbb8s8kjwbaj18ddq060sy33p-python3.12-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/h4cj3ja81h38vjxa552c8ivc973d7d5c-python3.12-mkdocs-glightbox-0.5.2 \
  /nix/store/qmmxzrla6s27yqlag5kl3vbjrniwwjqw-python3.12-mkdocs-glightbox-0.5.2-dist \
  /nix/store/jd747r9zhgxmn4cs68f1d6amcsxrw65g-python3.12-mkdocs-jupyter-0.25.1 \
  /nix/store/93a2874hn3a5indfgxmbhsvp243rn8ky-python3.12-mkdocs-jupyter-0.25.1-dist \
  /nix/store/j1h1favywxrkyvdmpbvyxs67r23fz4zk-python3.12-mkdocs-macros-plugin-1.3.9 \
  /nix/store/8j3iyx0fq0bnhbjlicwflrbxwgh9x35x-python3.12-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/12cwyndqg0sjfgdk6650x4hc1r6mk6xz-python3.12-mkdocs-material-9.7.0 \
  /nix/store/rqwsnall3i23njgg1v5509ydlla8bshi-python3.12-mkdocs-material-9.7.0-dist \
  /nix/store/fx06xd01fjy392ynvyi7583pnx48zqa6-python3.12-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/hlcd3cshl9czp36yfs8650y9pr5b3n5x-python3.12-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/vy4i3qyq480ayaapjxv4djhkls1big59-python3.12-mkdocs-redoc-tag-0.2.0 \
  /nix/store/a311g0frrlxnjs8vyapf5brg1xshifk8-python3.12-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/vgdafhbi9lp5hlfwdnx45dm23skirjqa-python3.12-mkdocs-section-index-0.3.10 \
  /nix/store/gjdpc1j6zgs1qqvkbdydlwcy17a7nc46-python3.12-mkdocs-section-index-0.3.10-dist \
  /nix/store/spi9axmi2jljx3l8mll88h5mrwmkcpx2-python3.12-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/pn9inr3i07ab0zs8cizbi1m3sg143jgb-python3.12-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/9wrmfpswq4nrmgbz7p7vm0pvk5ac246h-python3.12-mkdocstrings-python-1.19.0 \
  /nix/store/y28fd6sivypah0lw8vbkdxa51qgpfzxs-python3.12-mkdocstrings-python-1.19.0-dist \
  /nix/store/axb0qa2y0pgbn48ykpl2cmls58hzsij9-python3.12-mkdocstrings-0.30.1 \
  /nix/store/wa02pkqw4fg46jjz17inl1dfx20yh112-python3.12-mkdocstrings-0.30.1-dist \
  /nix/store/0rnxi2iai1pxa64h4777hnkzwhlszra8-python3.12-netbox-bgp-0.17.0 \
  /nix/store/18g6hvspj7i0ghhgbwaqbnbygm7rpkq4-python3.12-netbox-bgp-0.17.0-dist \
  /nix/store/r4qppjn0snsl9k04ip6xjhd833ywxwxk-python3.12-netbox-documents-0.7.4 \
  /nix/store/kcs8kb6l0xjr4q3rlz3z490xqacrkj33-python3.12-netbox-documents-0.7.4-dist \
  /nix/store/mppijs1f00gj0kzjfsj7pdyjmycgvsjj-python3.12-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/6nwdwz0nxjwsik0swjxqy4fxqa4r39nf-python3.12-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/7283yscip0g49c8n3frd6sqxa4rdmv5r-python3.12-netbox-reorder-rack-1.1.4 \
  /nix/store/vi437fg1fkn4i1sb2j2f0bcka7d4m0if-python3.12-netbox-reorder-rack-1.1.4-dist \
  /nix/store/w4wfbg3mvnjkm4pnh902xinagzrlw732-python3.12-netbox-routing-0.3.1 \
  /nix/store/zc1pk3m3sq9m3gxgphgjxkn8xh2g0k38-python3.12-netbox-routing-0.3.1-dist \
  /nix/store/8iyi1s4nvpk10h3jknrdw8c8lgpq8i4l-python3.13-backrefs-6.1 \
  /nix/store/pd3g0a54zg09sr4agcn1lyjkcjdqymrw-python3.13-backrefs-6.1-dist \
  /nix/store/w4wj7f9rjxiw9fw5702f6cng1v8n7jr3-python3.13-canals-0.11.0 \
  /nix/store/f4fdcs8ragn2ahhq5hrr2lx7srrh48r6-python3.13-canals-0.11.0-dist \
  /nix/store/48vn2ljd3d44pmbixqy481grxrx23n4z-python3.13-copier-template-tester-2.2.0 \
  /nix/store/srbyflqd5nylqajy2whh2cwmizarr7wp-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/b8giqc3w0s8dw9cnkavgcn437hwxmfip-python3.13-mkdocs-autorefs-1.4.3 \
  /nix/store/sj2ky3glbr2ghblh907mbx61frjj6v99-python3.13-mkdocs-autorefs-1.4.3-dist \
  /nix/store/l8ix8m54kds9sixxil5qz9qy8wajxi9l-python3.13-mkdocs-awesome-nav-3.2.0 \
  /nix/store/ks0mg94vpgsndilnlfqgr8nrgks8laxf-python3.13-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/qishi8cw9cfvny9yq73g1vilfnxgavjm-python3.13-mkdocs-glightbox-0.5.2 \
  /nix/store/py9np8ida3q7pbk0h9fqn992wac2yd1b-python3.13-mkdocs-glightbox-0.5.2-dist \
  /nix/store/nij7vy62659rq48abn2laj5873sv3dyr-python3.13-mkdocs-jupyter-0.25.1 \
  /nix/store/4qny3pxvzkx6ivkvwi1yd2zy1zmp6rfq-python3.13-mkdocs-jupyter-0.25.1-dist \
  /nix/store/d5l17kp1sdqb04kkp3x2d3ybcxdhh0rm-python3.13-mkdocs-macros-plugin-1.3.9 \
  /nix/store/byw0aiavfjkggs56r9ih6b782fycd92v-python3.13-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/3fjx2ayqrx0wf2jx4indxmmsciyv7hz0-python3.13-mkdocs-material-9.7.0 \
  /nix/store/4cbv1p01n9n6q0vdfi894illxqh6lnmb-python3.13-mkdocs-material-9.7.0-dist \
  /nix/store/9a5ajvw7i4scwm49p3f81chq5l00pidx-python3.13-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/wrkpqwbbkq323ciz3zmwl4ws653xq1vj-python3.13-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/j5x7ama32zqpx6xivsyazhgfvlnwj94w-python3.13-mkdocs-redoc-tag-0.2.0 \
  /nix/store/yciviz8mf575v69ni4p65ywi8sjvx0a4-python3.13-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/csj56jnjkpl8hdh3cyg64zkg2db7rx3y-python3.13-mkdocs-section-index-0.3.10 \
  /nix/store/glrb5k5ifbiqvd7kj4q88c6cl4gzrmij-python3.13-mkdocs-section-index-0.3.10-dist \
  /nix/store/1plw1rwv6qsi4kk2fn335ahqlz3jfi5z-python3.13-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/qys37hmfq532gw4mnfg55s8lmgxxr3xk-python3.13-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/p57wm30idyi8zqii0v1zxnz5fj8b79pr-python3.13-mkdocstrings-python-1.19.0 \
  /nix/store/n9pzidlnb2ad3rvp9bi5yc1lwmqmi4dn-python3.13-mkdocstrings-python-1.19.0-dist \
  /nix/store/wgv2cx5z2b166zlaakpgzac9lcrrg7ap-python3.13-mkdocstrings-0.30.1 \
  /nix/store/wprnmxxbf95vnmhczishlhdb9prkl8hy-python3.13-mkdocstrings-0.30.1-dist \
  /nix/store/k6xy9nqdr0pj77nvg7kl1awcr4yq3myl-python3.13-netbox-bgp-0.17.0 \
  /nix/store/jiln4bcw9nlxzc0fiq65nvjzxhpmm1c9-python3.13-netbox-bgp-0.17.0-dist \
  /nix/store/xb96pj574s52qi2kkc2kvx9vkjxk15d4-python3.13-netbox-documents-0.7.4 \
  /nix/store/ir593zsqigks7aa5wri089q9wk7g46h6-python3.13-netbox-documents-0.7.4-dist \
  /nix/store/vlp34g2a07ifcyc7x54nms5dfzkv2xxq-python3.13-netbox-floorplan-plugin-0.8.0 \
  /nix/store/p1lyxnyxf5xraphglbfcg5qf85l553zq-python3.13-netbox-floorplan-plugin-0.8.0-dist \
  /nix/store/fyxqa4f9kihdgwyn72dmnzmxpcpr39b9-python3.13-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/ayh7y2ykdc7dpcj43x7z3xghxg6w7fz7-python3.13-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/2dg2js0kav50ij8wg77b15z618if2my2-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/6vdbkd1jvlnic79j4nrdi90ynfjxmxi5-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/4l3bp98zvdvyi5qln1bfm9yhkfw4g2v3-python3.13-netbox-routing-0.3.1 \
  /nix/store/sd57c4gxfih7kx3vn41mp19smyhxk98g-python3.13-netbox-routing-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464164-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i9935273p2dnzmpd85qlfc5ddf1lnncy-python3.13-copier-9.11.0 \
  /nix/store/zlxkyk1mhb0ivqpr7s6yjlyx1p1jnak3-python3.13-copier-9.11.0-dist \
  /nix/store/m19wasgqvg29b1zsrrm794fy1lcphcl2-netbox-4.4.6 \
  /nix/store/61rwhcwcq94151jkqsv75f9hi0m79s66-ntfy-sh-2.14.0 \
  /nix/store/1jgm049v67a0ng4871q5jlkkz416rg3a-payloadsallthethings-2025.1 \
  /nix/store/hbnbyf38g2djgfqrv946wn40bncws7vd-payloadsallthethings-2025.1-doc \
  /nix/store/kd2mr226wmb5m8v2p8p9s5va1jh8pq38-python3.12-backrefs-6.1 \
  /nix/store/p9n8941l6cmx5x26x696q07yhxr3g3dq-python3.12-backrefs-6.1-dist \
  /nix/store/cfmmnkfcd4479fqdcvyq49w09hl7xgy1-python3.12-canals-0.11.0 \
  /nix/store/kr81idagf5ar35g4zkkpcngvc5g440bi-python3.12-canals-0.11.0-dist \
  /nix/store/ca5pr470l2j2ppqfrgx7sa5g1fws9jgk-python3.12-copier-9.11.0 \
  /nix/store/l4yvwmbxs5bvyf07zlpyzljfwh9ng4pj-python3.12-copier-template-tester-2.2.0 \
  /nix/store/d9qcnzvjwyzzp4s27s141yan46140vxq-python3.12-copier-template-tester-2.2.0-dist \
  /nix/store/df1ga848vqmb9lak7289prrpllrniz1r-python3.12-copier-9.11.0-dist \
  /nix/store/lqr1q8grpx0kx49qm5j21z8w3sdc1vx5-python3.12-mkdocs-autorefs-1.4.3 \
  /nix/store/jjcypskrjz3q9y1z793sf5s6i222dnjx-python3.12-mkdocs-autorefs-1.4.3-dist \
  /nix/store/bhd2fiihklccyawrag9g59chnb03jwbl-python3.12-mkdocs-awesome-nav-3.2.0 \
  /nix/store/qfyqgkn2504bx6w0dylicgdgmgz0blzs-python3.12-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/k49i3brkf6n0k6igb0pr775lxdyckznb-python3.12-mkdocs-glightbox-0.5.2 \
  /nix/store/gpxwc8g7ld0khawyl61xm47km6rkphcg-python3.12-mkdocs-glightbox-0.5.2-dist \
  /nix/store/n4h7dc234gmv5bzc2jp926pzn76q8m8d-python3.12-mkdocs-jupyter-0.25.1 \
  /nix/store/lpiyyn6k7m18cwcn08x7iqpc24dzz2bi-python3.12-mkdocs-jupyter-0.25.1-dist \
  /nix/store/bbgr32gi0m6lwbg1jr4mxaffpck1y9b8-python3.12-mkdocs-macros-plugin-1.3.9 \
  /nix/store/xr28z9fwr5qvh44740qrhx3gdnv649k7-python3.12-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/jl5z2s6w4w6mbcmqlgmyqgf1a0vk1s84-python3.12-mkdocs-material-9.7.0 \
  /nix/store/5m3b4ky3a8n59hvz9f3nfj7vfrnicdcv-python3.12-mkdocs-material-9.7.0-dist \
  /nix/store/y883pf2l1wys0dlchwalfylgc1h4jpsa-python3.12-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/f1cnvcirrxcxk7wmd6bahiqlscmvnbwc-python3.12-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/0jvz06cc2rsl24y9xzyy93pixzx0mrf6-python3.12-mkdocs-redoc-tag-0.2.0 \
  /nix/store/0s3hqazb82x3yqqa1ssrv84r7a7qkfvw-python3.12-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/lirdf1i2jmqm9j2k6d8fn77a6fbwiykg-python3.12-mkdocs-section-index-0.3.10 \
  /nix/store/nyi4qx8c9rvjs2cbd0bd28jif4ln1q38-python3.12-mkdocs-section-index-0.3.10-dist \
  /nix/store/s340ngwrxcaql5fa7dwxsqr3flxbyjld-python3.12-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/zdqxvnhjf645l5iiwaalrgdma2givlyx-python3.12-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/wbx2r46h5avbs7v64yw5p9qv5laimnzz-python3.12-mkdocstrings-0.30.1 \
  /nix/store/fdrfrrzhxcqg763506mrz22366a42j1b-python3.12-mkdocstrings-python-1.19.0 \
  /nix/store/rg3zccb2pk1ikgzp1rh7pq6c2j5q5kds-python3.12-mkdocstrings-python-1.19.0-dist \
  /nix/store/rrwkxd27v1sq77w5mpyl9v227pa9na2m-python3.12-mkdocstrings-0.30.1-dist \
  /nix/store/qzy59m6f8cnhjjj17kd9a25nx3p8zpq8-python3.12-netbox-bgp-0.17.0 \
  /nix/store/2g5825aaix5pc110cgfyq65ijlmiq9i4-python3.12-netbox-bgp-0.17.0-dist \
  /nix/store/nmk7b9v3xp3hdpc3ia6qhjxdf5jys47h-python3.12-netbox-documents-0.7.4 \
  /nix/store/ng2ybn7g5n1yf3svxy52z1cmswg7wq6m-python3.12-netbox-documents-0.7.4-dist \
  /nix/store/6m39ycihaq6adyz2azzb89ivf6g8cz11-python3.12-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/792918ci1738b4m7vwwxc7ahsdvdi2jd-python3.12-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/n2g3ifys5rigbmxg4x0igjlrsnw636qr-python3.12-netbox-reorder-rack-1.1.4 \
  /nix/store/qgb2sbaz5k5hk2j8d92s4gjwvyy1v3d2-python3.12-netbox-reorder-rack-1.1.4-dist \
  /nix/store/lm2y1gar88bdx5rdqdjls0d82dkkgwb7-python3.12-netbox-routing-0.3.1 \
  /nix/store/fypxn7zvczn65pixp35js8adcrww9iwk-python3.12-netbox-routing-0.3.1-dist \
  /nix/store/ly1awn2qz2pv0f4jcc6gaq95nx7n7sn5-python3.13-backrefs-6.1 \
  /nix/store/3h3xwkzfrbpzz5x3c5w8cfqn2gb7vyfx-python3.13-backrefs-6.1-dist \
  /nix/store/fq2sprjd2zs3kqcw5y8yscbfhnram4kc-python3.13-canals-0.11.0 \
  /nix/store/4wx84xijc6yhm7rnwsxin6p1qx4n980b-python3.13-canals-0.11.0-dist \
  /nix/store/n9c5sbqd0pd1xyni5zddv4r6h650g0f4-python3.13-copier-template-tester-2.2.0 \
  /nix/store/d6p740xwid2ycd18fghdmhxk5kd6asr1-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/z48a7jkb6xyjk9x83shssdryvymcx683-python3.13-mkdocs-autorefs-1.4.3 \
  /nix/store/zjkzzl6xv4xz19ara06v2ni8zcjarc15-python3.13-mkdocs-autorefs-1.4.3-dist \
  /nix/store/prf375asbkj7dr9pili2iijr0f89xyxw-python3.13-mkdocs-awesome-nav-3.2.0 \
  /nix/store/xwh7i2hdg035sxswkniy8s35qxqwzgiw-python3.13-mkdocs-awesome-nav-3.2.0-dist \
  /nix/store/yfv4bjvdvbizbig1s2j1dxrc13alsvnr-python3.13-mkdocs-glightbox-0.5.2 \
  /nix/store/wan00dmnsixbabp8s39q96dc5wzjnii2-python3.13-mkdocs-glightbox-0.5.2-dist \
  /nix/store/qnwhrcba9h60ilyfnvwl7ijia5j43jh3-python3.13-mkdocs-jupyter-0.25.1 \
  /nix/store/lf5w0mb4x15ah45rl2xfd7b61c9f0hcz-python3.13-mkdocs-jupyter-0.25.1-dist \
  /nix/store/3zvzq3286g74vq1mc1aqbv830ip9xw7c-python3.13-mkdocs-macros-plugin-1.3.9 \
  /nix/store/kargn15pliqgwzbgv22gia13kkxysmnp-python3.13-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/5zf7x99nvnk6k12c05ix5aj12p72b0cn-python3.13-mkdocs-material-9.7.0 \
  /nix/store/hkgkyba6ra8lcx2l7d3ms26x6bfm619f-python3.13-mkdocs-material-9.7.0-dist \
  /nix/store/7s41b4vf205fv8i5abrnxgraq4j3r0p5-python3.13-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/wm85m9gmb0259fpnz2vsshawipmmmqg6-python3.13-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/q6fqngf711y98chnh87395pvmpbly0ca-python3.13-mkdocs-redoc-tag-0.2.0 \
  /nix/store/sq6dycmdz209xmp88pq9y18bqwqyjsmn-python3.13-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/57sgjgqy0acv1my9fj0qf4s1q739vsay-python3.13-mkdocs-section-index-0.3.10 \
  /nix/store/s093x2fqbn1l6crxsgf8c0knrrw99aaa-python3.13-mkdocs-section-index-0.3.10-dist \
  /nix/store/5qwrmdkgz47mqqysdn4rih3d9y39mqpp-python3.13-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/356pjkpm3378bdx46ib38a1c0wy806r4-python3.13-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/yaa40h12zbmibljbjacm4db3z5051bqp-python3.13-mkdocstrings-0.30.1 \
  /nix/store/ckrfrzayfjh7jgn1lywplfs6vk2dfahl-python3.13-mkdocstrings-python-1.19.0 \
  /nix/store/ncssl4imxa6hmkdxa0f1lx9wi1vc22qs-python3.13-mkdocstrings-python-1.19.0-dist \
  /nix/store/b8fxw69p47660h252s4db08pk8745qfz-python3.13-mkdocstrings-0.30.1-dist \
  /nix/store/zcv7ffg18s58zskzgivvj4g0y2kmkzhd-python3.13-netbox-bgp-0.17.0 \
  /nix/store/vkigs5v7233y9n80gbf60814s1gp6jdr-python3.13-netbox-bgp-0.17.0-dist \
  /nix/store/9nl74h53anbsvcni9nsvbvkvky2997lq-python3.13-netbox-documents-0.7.4 \
  /nix/store/i2h5x6lh81k6bacz31hdp1y88r4qmgif-python3.13-netbox-documents-0.7.4-dist \
  /nix/store/4nkv1gg4m0xi3q002r58zkc5i47yw9k8-python3.13-netbox-floorplan-plugin-0.8.0 \
  /nix/store/583kh9kn25zql6cvjdjf5rcj1bhydjw8-python3.13-netbox-floorplan-plugin-0.8.0-dist \
  /nix/store/7l85m5hdvcl7m0lj7gsd3hkhcivig76k-python3.13-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/k8z8acn8bj3kw9dx5q8annizsrhk5pfr-python3.13-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/ablvwkfhgrg40bqs322d4jrva2xx585l-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/vgjhdq7lv02c1a33ppyd44jhndm012g4-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/qhk58q64hzanmi3g4lj14y0ys87j6piy-python3.13-netbox-routing-0.3.1 \
  /nix/store/rbqqvln4c3fjgdnpv50lq0b01n8b24xx-python3.13-netbox-routing-0.3.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

  :white_check_mark: 106 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python312Packages.backrefs
- python312Packages.backrefs.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.mkdocs-macros-plugin
- python312Packages.mkdocs-macros-plugin.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-section-index
- python312Packages.mkdocs-section-index.dist
- python312Packages.mkdocs-table-reader-plugin
- python312Packages.mkdocs-table-reader-plugin.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

  :white_check_mark: 106 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python312Packages.backrefs
- python312Packages.backrefs.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.mkdocs-macros-plugin
- python312Packages.mkdocs-macros-plugin.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-section-index
- python312Packages.mkdocs-section-index.dist
- python312Packages.mkdocs-table-reader-plugin
- python312Packages.mkdocs-table-reader-plugin.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist

---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

  :white_check_mark: 90 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python312Packages.backrefs
- python312Packages.backrefs.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.mkdocs-macros-plugin
- python312Packages.mkdocs-macros-plugin.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-section-index
- python312Packages.mkdocs-section-index.dist
- python312Packages.mkdocs-table-reader-plugin
- python312Packages.mkdocs-table-reader-plugin.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist

---
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

  :white_check_mark: 90 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python312Packages.backrefs
- python312Packages.backrefs.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.mkdocs-macros-plugin
- python312Packages.mkdocs-macros-plugin.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-section-index
- python312Packages.mkdocs-section-index.dist
- python312Packages.mkdocs-table-reader-plugin
- python312Packages.mkdocs-table-reader-plugin.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
