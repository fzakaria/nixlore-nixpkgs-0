From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Sun, 07 Jun 2026 22:26:29 +0000
Message-ID: <529098.c4644286240@nixpkgs.nixlore.dev>
In-Reply-To: <529098@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#issuecomment-4644286240
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529098`
Commit: [`117f8de2f2bf30f2a277b84326ce3780c507b214`](https://github.com/NixOS/nixpkgs/commit/117f8de2f2bf30f2a277b84326ce3780c507b214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/117f8de2f2bf30f2a277b84326ce3780c507b214..pull/529098/head))
Merge: [`a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d`](https://github.com/NixOS/nixpkgs/commit/a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27106237961

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529098-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0z7f872vagciyw8piryprrczl9z1nvwi-authentik-2025.12.5 \
  /nix/store/b5ai0a36rjsssm36insp6z8vsns4c7q9-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/zrawz3iahqnr28q90kz31n663fb5d5xj-froide-govplan-0-unstable-2025-07-14-dist \
  /nix/store/qnndcyzfmji0npd3q406769l14lchxik-froide-0-unstable-2025-09-10 \
  /nix/store/m8cxjz8mg85l5wv6ql6cr6ccpgjh7my4-froide-0-unstable-2025-09-10-dist \
  /nix/store/cw9rgpplr1g5a9657s8n2fzwn1j05npp-netbox-4.5.9 \
  /nix/store/xs5j94610knrmm2wgz86fkclbczs8z63-python3.13-netbox-attachments-11.2.1 \
  /nix/store/7ypyg9xl4iv657274j2aa25axf04vcvj-python3.13-netbox-attachments-11.2.1-dist \
  /nix/store/vgnw95vf1mhg53im231qpl9k4k53jn17-python3.13-netbox-bgp-0.18.1 \
  /nix/store/xxh4sjk60c26n4z3h0x9vb7949hgpx8y-python3.13-netbox-bgp-0.18.1-dist \
  /nix/store/s01czfwq1cpa67jnwz1ns6z0pvfw2kjj-python3.13-netbox-config-backup-2.2.2 \
  /nix/store/xb9bygs5vq6l2cm7vkz2l72k3hhm4jr4-python3.13-netbox-config-backup-2.2.2-dist \
  /nix/store/8j8m96zrg6snw5f6aakxmkp8x8nlzxhq-python3.13-netbox-contract-2.4.5 \
  /nix/store/rn7r6wk4ga5c9ngkv4w64y3flgbqzf8c-python3.13-netbox-contract-2.4.5-dist \
  /nix/store/4ds59ngwysmz7vw5kqww34i8wx5w4pqd-python3.13-netbox-custom-objects-0.5.1 \
  /nix/store/frqa728w2fl1fgm95vlx8nphr1mzlaqh-python3.13-netbox-custom-objects-0.5.1-dist \
  /nix/store/m7wg4nq8n6wc24hcamrbh8k5miw18s83-python3.13-netbox-data-flows-1.5.2 \
  /nix/store/vab7ffac322cg9lix3pdir4cnrdmvcms-python3.13-netbox-data-flows-1.5.2-dist \
  /nix/store/h39m9va42ynnnjwvyw6si5f6ndv3rl9k-python3.13-netbox-documents-0.8.2 \
  /nix/store/86ii10m5qg0s85i97syk952xfs4asrnk-python3.13-netbox-documents-0.8.2-dist \
  /nix/store/5l3jrc2r175qyabs07ssx4zijd61zmf5-python3.13-netbox-floorplan-plugin-0.9.1 \
  /nix/store/j61dmlncavvcay1kglrl55bfgh1pss69-python3.13-netbox-floorplan-plugin-0.9.1-dist \
  /nix/store/iq6dhivb1jyvabg9hic4mgrfbxq47lmi-python3.13-netbox-interface-synchronization-4.5.8 \
  /nix/store/7zclkqlf46y398bd9wk3yk3q04aar9aj-python3.13-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/g272kcrg8mrhp84ndiyfwmzcri8j5b13-python3.13-netbox-inventory-2.5.1 \
  /nix/store/0i8bljl0kjr6mwqswr2sns9f3vdcb7wh-python3.13-netbox-inventory-2.5.1-dist \
  /nix/store/2s1b5sq55bml4i8n8cnsjb27m4jzrx0z-python3.13-netbox-lifecycle-1.1.9 \
  /nix/store/8br4cx93p3m7x6a437pdvzdjg03b21z7-python3.13-netbox-lifecycle-1.1.9-dist \
  /nix/store/xb8jcvqdq6v7yb01rissdrhgm4aycvrq-python3.13-netbox-lists-4.0.4 \
  /nix/store/zz8jk98p6kx74n5gdjnhlw4lwfnzln4q-python3.13-netbox-lists-4.0.4-dist \
  /nix/store/iqd0s4yd2czql1hwn6p8mk11djaxwdcv-python3.13-netbox-napalm-plugin-0.3.4 \
  /nix/store/z972vvfp4xm9vnbjssxk940cai48rg4y-python3.13-netbox-napalm-plugin-0.3.4-dist \
  /nix/store/9lzy6vmf6hrfhf6qbwfrmsfs4zb0wdn8-python3.13-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/p3pzh09dp9hfa8ij3p2xw98xi4l3kj2k-python3.13-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/lzh0nvdhbzvqsa7bcqwrlfs0h76kgg7b-python3.13-netbox-qrcode-0.0.21 \
  /nix/store/nir15x1vcj67kpg5yan2q9css87kaiax-python3.13-netbox-qrcode-0.0.21-dist \
  /nix/store/g17ymw6jqi63rhjlzd0f3n4jshlkff2h-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/w454jzbaz4k7kihsvbq6xrc3k0cq9whn-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/ngjvmslwvdarkw34r9r15wc2bd4h9ymj-python3.13-netbox-routing-0.4.3 \
  /nix/store/86z3b2da7qafi3azfxfhygncqlzakxar-python3.13-netbox-routing-0.4.3-dist \
  /nix/store/2vc9bzl0w58bq2180h0gs71za2hhlq0z-python3.13-netbox-secrets-3.0.2 \
  /nix/store/yrayhcs9s8fhwjlpc2696kna4wndj04f-python3.13-netbox-secrets-3.0.2-dist \
  /nix/store/fz7a7gqjhjay1w333lfizflxlilzh8vb-python3.13-netbox-security-1.4.5 \
  /nix/store/956f7a3apgfn7q3gk7gxwj3a92h0c94j-python3.13-netbox-security-1.4.5-dist \
  /nix/store/6lysiqczcg15mhcjqqlpzlqrr6xibmqa-python3.13-netbox-topology-views-4.5.1 \
  /nix/store/d5mjr14bs5b0hg1qwbcb0x7jps9gj1n4-python3.13-netbox-topology-views-4.5.1-dist \
  /nix/store/dmh5952pqi2j5ky8kflp49p8qnvhzd02-paperless-ngx-2.20.15 \
  /nix/store/7a4k97r2swv8ihwk5l8ihk0a62x6njqm-paperless-ngx-2.20.15-dist \
  /nix/store/wkhvjw8pv3hzhnhcmzwczacnw1mpqaxv-python3.13-channels-redis-4.3.0 \
  /nix/store/78hzqxp13056cyf0x6hy4q0jhw91ggra-python3.13-channels-redis-4.3.0-dist \
  /nix/store/lzflyb2qin2a949wq2czl5rq4id602zv-python3.13-channels-4.3.2 \
  /nix/store/cqsxjqznp0nv44ipnhpkzjzn12gap25s-python3.13-channels-4.3.2-dist \
  /nix/store/j14dkj1j62h0dsn9cqbzrwigszmw5gmz-python3.13-daphne-4.2.2 \
  /nix/store/vp9qdx78hk86mvv15bqrcj2zhyg4qf60-python3.13-daphne-4.2.2-dist \
  /nix/store/d8whxlzar0f5zz40iyfspx8pwwcza5px-python3.13-strawberry-django-0.86.0 \
  /nix/store/bl30p2nwydhw2jnkl6m7gzqn53gzxsav-python3.13-strawberry-django-0.86.0-dist \
  /nix/store/w8qp9k2v3xs24wq62ws2l7ka335bvz7f-python3.13-strawberry-graphql-0.316.0 \
  /nix/store/lklaw0b7w9xp6hxdy2alq86jk27nwbr5-python3.13-strawberry-graphql-0.316.0-dist \
  /nix/store/cx5zjg5nvhadw5xl2q5xzllbah532wq7-python3.14-channels-redis-4.3.0 \
  /nix/store/0d5xary9np92kr9q9r54v0304mpppr1v-python3.14-channels-redis-4.3.0-dist \
  /nix/store/vjsgzswans2r8r4zhrp27vn93xnmxi88-python3.14-channels-4.3.2 \
  /nix/store/4pjz0jza2aix65zmw6x2q9bg8bi3dw5f-python3.14-channels-4.3.2-dist \
  /nix/store/cl83vbckd66zjy3j52gg1pygf3xi8bv8-python3.14-daphne-4.2.2 \
  /nix/store/6bkb2b3wf8kc376bvab1ial3mcfxgmby-python3.14-daphne-4.2.2-dist \
  /nix/store/inzrjb7xi9m8jc6lsj7npqda1kdd2717-python3.14-netbox-bgp-0.18.1 \
  /nix/store/kfsi412yn5p0vcyx6r2xshpjwk477p5p-python3.14-netbox-bgp-0.18.1-dist \
  /nix/store/q2vhvn19m8p0mp8ndyrpxkv8vv8wk1qz-python3.14-netbox-documents-0.8.2 \
  /nix/store/karks7b5plyrhxzj7n26rrhy8zjprz73-python3.14-netbox-documents-0.8.2-dist \
  /nix/store/vjya6lj51m5kvvaq5h0algd44bnzgnsz-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/0x273cl42h1s3s5h0v8i608mn4fjfjq0-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/6q96a5im4rnfz7aks6p647s198936d96-python3.14-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/x5pnwglbw2klc2vfap21wicdn128wqfp-python3.14-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/py6v0fdfyf7lvgns8q1gwqba2ihwlz14-python3.14-netbox-qrcode-0.0.21 \
  /nix/store/ai4v6nx5ibzs473nsasw9vjsw5rh8j9h-python3.14-netbox-qrcode-0.0.21-dist \
  /nix/store/3ddvm084b5j5p57fv7l4p8kabcj94bk6-python3.14-netbox-reorder-rack-1.1.4 \
  /nix/store/6acp1nbsdqs68b618lm9gkmxjqpjdlpf-python3.14-netbox-reorder-rack-1.1.4-dist \
  /nix/store/ifxvh3a3sdy2l294mw6q8drv17rkhhpv-python3.14-netbox-routing-0.4.3 \
  /nix/store/34fp79lznnd807404439bpk9rpj7pard-python3.14-netbox-routing-0.4.3-dist \
  /nix/store/60vm18wlq4cymikqi63d09wvad4bnif5-umap-3.7.3 \
  /nix/store/wvs04k41p7r63wx0fk0glj0sihdb5a44-umap-3.7.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529098-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5mplfwb6lyh7a091dl9101qj8aqx0y1p-authentik-2025.12.5 \
  /nix/store/l7py8dn0gxs7k3z89f1jc80371g16w83-froide-0-unstable-2025-09-10 \
  /nix/store/dxppmdxf8hc75p8nccxk2xa5k3rppx73-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/xpknfy7592kfd44nxfw79jqphqaxa8xc-froide-govplan-0-unstable-2025-07-14-dist \
  /nix/store/fdjcyc00b0ir3g7jhx8b98z86ifb896r-froide-0-unstable-2025-09-10-dist \
  /nix/store/xrxa1fzm3n5aphsmyxngs3ss671licm6-netbox-4.5.9 \
  /nix/store/mdkw1z0w0n21iqxfrncjbq5axa1fvj3g-python3.13-netbox-attachments-11.2.1 \
  /nix/store/m4b0irhz3alvrag8hd2wsn15c3993c80-python3.13-netbox-attachments-11.2.1-dist \
  /nix/store/76mg5kmj7lm55fqvgx18ir3xb1v1rid9-python3.13-netbox-bgp-0.18.1 \
  /nix/store/1rmn4nx28adysn4q8i3c4n786yip05ad-python3.13-netbox-bgp-0.18.1-dist \
  /nix/store/1r6mbl1nwkw6vnckdc6l0m01vyli08wc-python3.13-netbox-config-backup-2.2.2 \
  /nix/store/76cpvvpm2jvn3l2gccmp032ncpx3wckn-python3.13-netbox-config-backup-2.2.2-dist \
  /nix/store/0ks97hsgnppffskvzcwy71ixmyk8miij-python3.13-netbox-contract-2.4.5 \
  /nix/store/26bvc1dqm8zxacbaax2wvfbzfdvvfkp3-python3.13-netbox-contract-2.4.5-dist \
  /nix/store/bazvzanygv2g0hc2wgy6d3iaykj4nx2k-python3.13-netbox-custom-objects-0.5.1 \
  /nix/store/iwl3z3vb3ykkjk4089bn912nw9nwsm6x-python3.13-netbox-custom-objects-0.5.1-dist \
  /nix/store/z8lnw1j98vxwgigy6hcynqbiygff7r00-python3.13-netbox-data-flows-1.5.2 \
  /nix/store/fhlpay5rwwng8f5jm621sgykj9d6c3w3-python3.13-netbox-data-flows-1.5.2-dist \
  /nix/store/czq0vr4kqhmxb8mwd4i19nh2r84kxvvf-python3.13-netbox-documents-0.8.2 \
  /nix/store/25i4lzb40nvknzd1ai703zqina80ci1s-python3.13-netbox-documents-0.8.2-dist \
  /nix/store/8y87bmm2y37kqm3846scjaywghwg9qx3-python3.13-netbox-floorplan-plugin-0.9.1 \
  /nix/store/avym40p2al9gg1cllx0nblpwldswsyys-python3.13-netbox-floorplan-plugin-0.9.1-dist \
  /nix/store/ycwbzv7vhg7ivpn4bcpfnn82d0l5yhxs-python3.13-netbox-interface-synchronization-4.5.8 \
  /nix/store/difq4q1lsf268147lb3azrqnpynqgj21-python3.13-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/dlkmdiq4walyr3gy34y1rjdai68d88v2-python3.13-netbox-inventory-2.5.1 \
  /nix/store/kz7l68rikrssmg406yfy1gv8c2yi8bc6-python3.13-netbox-inventory-2.5.1-dist \
  /nix/store/dndn5g053g1rfp5v3n7dh55qgkbrx6vc-python3.13-netbox-lifecycle-1.1.9 \
  /nix/store/i9ysfilk5yfsdsrcfifm3x467c9k51bk-python3.13-netbox-lifecycle-1.1.9-dist \
  /nix/store/8vg5kwfnjj27xrp3s4f2cr685jmbirmq-python3.13-netbox-lists-4.0.4 \
  /nix/store/n8zgwvmp4r6hp8d4ac67mzk6w8f07f8h-python3.13-netbox-lists-4.0.4-dist \
  /nix/store/3wbnqk9cy9g6nqxv9rk8sw8ygymjslkz-python3.13-netbox-napalm-plugin-0.3.4 \
  /nix/store/l487zl4ylyfhfb6a6281kjy4c2rrcg97-python3.13-netbox-napalm-plugin-0.3.4-dist \
  /nix/store/p6a89fbkn58jwsfd23v4kspwxy4s1imn-python3.13-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/fhp610rb62396rv6yg55xhfbhqkv5ic2-python3.13-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/n6aapl1mkr24hqj8srsfwy5m1126gkl3-python3.13-netbox-qrcode-0.0.21 \
  /nix/store/qyw4brz6s9j3gqz4a9awycnaa0k2jknx-python3.13-netbox-qrcode-0.0.21-dist \
  /nix/store/hbpb37bsd27nhvd9ykkmjhl3fbrwgjwr-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/x098ihyj7919jbfh5fk4j4c26i5fxlzb-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/x6cm7vajr56ip4g403k26m6k2gsag74s-python3.13-netbox-routing-0.4.3 \
  /nix/store/rk36glidamz5l19yyp5m6h9c4g676ypp-python3.13-netbox-routing-0.4.3-dist \
  /nix/store/am48vrz2l2vgxhds2665ib9dpv0iymwv-python3.13-netbox-secrets-3.0.2 \
  /nix/store/xzfc8mqpjbsvhv82487xi7jp7qi4m0sl-python3.13-netbox-secrets-3.0.2-dist \
  /nix/store/1kfrpa08vz606d2y97ihwvcbj5cx9xsq-python3.13-netbox-security-1.4.5 \
  /nix/store/2qp82pah9k4mjbwh5pbam1mg25rxz1yw-python3.13-netbox-security-1.4.5-dist \
  /nix/store/mpp0vg71pszyhnmprbd1g5wpxjvdp602-python3.13-netbox-topology-views-4.5.1 \
  /nix/store/kb3mhny39zyjzjfwdilw4y6pygyqrfyj-python3.13-netbox-topology-views-4.5.1-dist \
  /nix/store/dknl94b1lcgdwc89xl0qfrr8py1pmqa0-paperless-ngx-2.20.15 \
  /nix/store/pcym54py2a474bvccfd4gaypzqfpdgpk-paperless-ngx-2.20.15-dist \
  /nix/store/vrv4q5dzmlrpx2ph7n1569ka9fqlyj5n-python3.13-channels-4.3.2 \
  /nix/store/vjcw3q7kjhql0g5ygjwzyvxswpcc6b8b-python3.13-channels-redis-4.3.0 \
  /nix/store/2z9r8k1g12s47j515qmwwwdi710izl75-python3.13-channels-redis-4.3.0-dist \
  /nix/store/24czxrh5m27910y1j78z77374vszy8qs-python3.13-channels-4.3.2-dist \
  /nix/store/9wrxlrcf79kcwah6c0c0s45g0drdf9rx-python3.13-daphne-4.2.2 \
  /nix/store/qh3p5rnbxli1xaqkkqczwyyi5gif68xw-python3.13-daphne-4.2.2-dist \
  /nix/store/bf6fy9s9gp4hdamznzvvwyxwlgjf1c72-python3.13-strawberry-django-0.86.0 \
  /nix/store/s99akivwhijaa7bdfbaaq4xnbf0y4dzr-python3.13-strawberry-django-0.86.0-dist \
  /nix/store/9ldmqwm83qirb14hfkr8ng3rn1dp2dw4-python3.13-strawberry-graphql-0.316.0 \
  /nix/store/f9w8pqzswail40fsmi1hs481jiyad1a4-python3.13-strawberry-graphql-0.316.0-dist \
  /nix/store/qgl0p53sasv12wgagmvia62pzhxzkrlw-python3.14-channels-4.3.2 \
  /nix/store/xz2ib6ay5lkjm1wsiwcwpjmbwmzbqwrw-python3.14-channels-redis-4.3.0 \
  /nix/store/idgrwzaqdfm5jrfphrlx51z74awm0jgj-python3.14-channels-redis-4.3.0-dist \
  /nix/store/bfhmk16ybwm7590dpiwrvgihg2aa329p-python3.14-channels-4.3.2-dist \
  /nix/store/zykh9gj929hvg294nxflnggxdi6218ih-python3.14-daphne-4.2.2 \
  /nix/store/a1wnpnqjhvwhiwwhij03dmgapqaxdzy0-python3.14-daphne-4.2.2-dist \
  /nix/store/xgwhjw730wx0gbcpjidny43f25yrnmsc-python3.14-netbox-bgp-0.18.1 \
  /nix/store/sjkp8pd5nvqy2vrx1s95c1kabh29n4fi-python3.14-netbox-bgp-0.18.1-dist \
  /nix/store/2shwqz4zd7v5a35ky15q1lqfvpq2pva6-python3.14-netbox-documents-0.8.2 \
  /nix/store/n5nghch4lkn5c3nb7nai3aam7gxxjb0w-python3.14-netbox-documents-0.8.2-dist \
  /nix/store/gzbwg6l37slj8db0ij8y3m1fb1snb626-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/95x8zd9i8klhh3balq6yd9vmbsb43wx2-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/973y1xb2204bq67kn73ldxflpqg9h5j0-python3.14-netbox-plugin-prometheus-sd-1.3.0 \
  /nix/store/hxx7b14r4fw96bh1w0glg5ldk8pdnl7z-python3.14-netbox-plugin-prometheus-sd-1.3.0-dist \
  /nix/store/0v2vnsfp7gwlyvvaliaj1l2p3abmx19v-python3.14-netbox-qrcode-0.0.21 \
  /nix/store/2c8nf7x2fnpjmzghig0h8dzhsvzvil6r-python3.14-netbox-qrcode-0.0.21-dist \
  /nix/store/qgwlkfdclfjlciii8m9jmg7wszcmyfiq-python3.14-netbox-reorder-rack-1.1.4 \
  /nix/store/79rl7qjq14ll7ppw4yf5b5f3l4f2br75-python3.14-netbox-reorder-rack-1.1.4-dist \
  /nix/store/8mx601ff1cbwkrfxgkk4vqy56841zc46-python3.14-netbox-routing-0.4.3 \
  /nix/store/vknfjgpny85msim5v4laalmhd2xq2i7w-python3.14-netbox-routing-0.4.3-dist \
  /nix/store/1fy925rhm0s685m8bj9pyq1nbp1aa4fa-umap-3.7.3 \
  /nix/store/k2siiclsxnwgi7p4llpmvrlpwhqad4sf-umap-3.7.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529098-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qdqshhgbm41brzc56xi9lp10gbv2l475-paperless-ngx-2.20.15 \
  /nix/store/259jcck8a3h46zmk0df7x6x8vxsvwy4c-paperless-ngx-2.20.15-dist \
  /nix/store/0bjjhn80bnn9afznvpnfk02qaw7rjriy-python3.13-channels-redis-4.3.0 \
  /nix/store/3l896kx3sqqnmszr9a5jxa0zlf71cd9z-python3.13-channels-redis-4.3.0-dist \
  /nix/store/cqyj96gqx7i6phg5gkv0x0w5jxxr9if6-python3.13-channels-4.3.2 \
  /nix/store/6vm7b9k8dx3q92jr6lkjrgg3dn1db13r-python3.13-channels-4.3.2-dist \
  /nix/store/gf8hnps2834gbzdifalgwxnp34b0cf13-python3.13-daphne-4.2.2 \
  /nix/store/ldzw7vk8ycfx0m5788v3ackvwk23f2lw-python3.13-daphne-4.2.2-dist \
  /nix/store/gvfm2m0dgp3l3jrf87524j4gswjij47l-python3.14-channels-redis-4.3.0 \
  /nix/store/1mnlryvwb15cqb6bkldiws3p4c08av5f-python3.14-channels-redis-4.3.0-dist \
  /nix/store/8p50i2sr9flz6np6pwlv2k54d4s4cwfn-python3.14-channels-4.3.2 \
  /nix/store/5zvcw1jp7vk4vdnjzw1gndmbi95g8ad6-python3.14-channels-4.3.2-dist \
  /nix/store/6s6bkxdx4p3n18sd21a31z07l1j219jj-python3.14-daphne-4.2.2 \
  /nix/store/djmddzfhm1mqnmic6crihcvsx4k4fzbj-python3.14-daphne-4.2.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529098-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zb89345pmsmxf2vac5g5cppdkbdasd0h-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/x66khzfil4afibmm4k7c5knp04bm6sx2-froide-govplan-0-unstable-2025-07-14-dist \
  /nix/store/z7qqgs7fqnw96jx7kv301nhm48p8jvzn-paperless-ngx-2.20.15 \
  /nix/store/jzfv0pzij2c4d9hsmh8km394j1dr8hzq-paperless-ngx-2.20.15-dist \
  /nix/store/wl4abp0659fg49d9llrxxc7gsx4f4j8f-python3.13-channels-4.3.2 \
  /nix/store/l3j579zbmxbc7cm47yby07xk86birmrk-python3.13-channels-redis-4.3.0 \
  /nix/store/565k48zna7y1lg0gdc1hxils1rihbpwc-python3.13-channels-redis-4.3.0-dist \
  /nix/store/cj4jcyd7xcc05da3znrxr96bxksjkr5z-python3.13-channels-4.3.2-dist \
  /nix/store/n5fngiadl0ynwba1w7grl5icj9jjp8j7-python3.13-daphne-4.2.2 \
  /nix/store/7iw1n4rjkhwm1zb8c1bd6g5handqn4j3-python3.13-daphne-4.2.2-dist \
  /nix/store/sf5x22c58p19pnanb8a1ny66zhb8l73n-python3.14-channels-4.3.2 \
  /nix/store/24j2gcxginc3fjh3ifh98mn768slr3jq-python3.14-channels-redis-4.3.0 \
  /nix/store/s0zgkk1n4lnnm7kg5ym1q9z29f137y2x-python3.14-channels-redis-4.3.0-dist \
  /nix/store/7p95xvgmlb5ia1yabprkhcqma4xpwqm9-python3.14-channels-4.3.2-dist \
  /nix/store/zyk8qzzdz6q1v7h72m9hgf223n6120px-python3.14-daphne-4.2.2 \
  /nix/store/ba5bap68hsqkv9fxxb8cxxfh9fjm8pi9-python3.14-daphne-4.2.2-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 41 packages built:

- authentik
- froide
- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 41 packages built:

- authentik
- froide
- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 19 packages failed to build:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

  :white_check_mark: 7 packages built:

- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 21 packages failed to build:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

  :white_check_mark: 8 packages built:

- froide-govplan
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
