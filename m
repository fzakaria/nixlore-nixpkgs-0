From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mptt: 0.21 -> 0.21.1
Date: Fri, 13 Nov 2026 07:14:50 +0000
Message-ID: <587490.c6846701001@nixpkgs.nixlore.dev>
In-Reply-To: <587490@nixpkgs.nixlore.dev>
References: <587490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587490#issuecomment-6846701001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587490`
Commit: [`ca537f1823f3e8e0ec0a8b92d50cc3823a90ee08`](https://github.com/NixOS/nixpkgs/commit/ca537f1823f3e8e0ec0a8b92d50cc3823a90ee08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca537f1823f3e8e0ec0a8b92d50cc3823a90ee08..pull/587490/head))
Merge: [`2862c7e2a85611caaa4473f7463a91ea297f9467`](https://github.com/NixOS/nixpkgs/commit/2862c7e2a85611caaa4473f7463a91ea297f9467)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43383083678/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgcjlq94inj4zi6lanq5aadqvnrz1d68-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/y28756rv235cr5jvkm7b7i6mjiia6fwz-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/5j3517pibkkxywp4b3yrxwkia90j5gbd-python3.14-netbox-fms-0.5.1 \
  /nix/store/xslcj0hcnkmskwwbdi2qpl7yxmw9g9ff-python3.14-django-mptt-0.21.1-dist \
  /nix/store/c4x20iwr5kxbc2h0r2yf7bh3h1cxs5gq-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/4cibg2l2s2kms0sr7ixqm8dcxh7qqa17-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/yvsbb9xs89lx5rh3v2h8gy5zmrv1wr5k-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/6hm186wa0p222gfc33d594wn0pp7slci-python3.14-netbox-security-1.6.9 \
  /nix/store/0adxbdmk9qvwzqlmb472rnvg2r9gx9ig-python3.14-netbox-sqids-0.3.0 \
  /nix/store/p6yjpz0dhs3djzppk2q8mzlpkc83ikp4-python3.14-netbox-secrets-3.1.2 \
  /nix/store/1aqnp6kvvda45phl0l8r5dvgrhb8698h-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/qcblgk59cga94fd2qmi9bwk9347mxw9h-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/f3mgzhhnscff71xg68nj150dwa8sd9z8-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/4vpdlj4j0yk2mv0bq3g6jsq0zq95bw0q-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/jhixq0zcg5gz3b1qhbl80wz8qrxgmv9n-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/p057szam74pxndi8bn53syvixjwz35fj-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/cxlxzvagvkr8jpyvdiphqavzz9h2xxwd-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/0r3srba2c953vf57l88dq04vnnk39nhk-python3.14-netbox-lists-4.0.4 \
  /nix/store/cvif2s6qfxbna9077xl9ryz5pg6v25di-python3.14-netbox-contract-2.6.0 \
  /nix/store/5h6ng949v67ir75snglkd59vzm7a2hm3-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/yyq1h5ad2inxf2lwn7gxpm6ly3fxs31p-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/zlgpn0x1js76cmv0g97mrcmvryj4p2lr-python3.14-netbox-facts-0.1.1 \
  /nix/store/sq4a9i76afb965vsfl95hnvwv2hxd57g-python3.14-netbox-bgp-0.20.2 \
  /nix/store/j2fzkqdgcr2lja7bzyj83qab2c4wk92f-python3.14-netbox-attachments-12.0.0 \
  /nix/store/6qdzny9fk0jbf0af5clndq7asj32hm3m-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/6lbcph1sfqrhb9qh32pva4rywg6idqsk-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/3x57dpmpl6793sxg8xc7j9n9f03v0xaf-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/28cfjy5d4spgqy13ic3rsbxfd5m6ip7x-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/z01z8jbrcg80x8x0nyxpa29la6gp2lii-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/d3b1r4b23kfr67rv6a5fph28dwsn318f-python3.14-netbox-documents-0.8.5 \
  /nix/store/xlkrg5hfwm5y68p7a1haxjvyzafmybh5-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/9c1z60n055zjf80nafdl6q4hqjxvhl7m-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/dzyf200z6drjq95k2j1hk47a4wm71yaw-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/a8marwwh84b6r3g41j7x1yb2gd7yprw3-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/p94a3n85aq2c49rsgggh0dfiqc95afka-python3.14-netbox-routing-0.5.1 \
  /nix/store/f4f3sids8sxq8grljgvsqbjang4bkznn-python3.14-netbox-wdm-0.3.0 \
  /nix/store/y24k07mmyxwhfjrffix6kgknf9vnsc9d-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/nfnckyanjvdfc9f7s08swlvszadx6d54-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/0hh31i3390f218rvlgj5c2k3b8xixigr-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/906fw471wp8aa6ci1qdzzdsynapp2h25-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/fc6r662mk8m8ihppr4rbnxvmk38km1mh-python3.13-django-mptt-0.21.1 \
  /nix/store/s4g5qmfg7da33ksh2qhprfpixraynzss-python3.14-netbox-inventory-2.7.1 \
  /nix/store/kzx4dvzllsrn1vjn1xaakc4lhf79nm0j-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/b7gmxj70l8qjbi60srcrvv03il1vynqg-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/brnzns1jr5yrk28h1b54qwf23yhywjxq-python3.14-netbox-notices-1.4.0 \
  /nix/store/cm797dqi4nlc90394506g5rc6x31h904-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/fbrw4a1p7h0s8airj5bnwc7j6srg8hfg-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/m13l28qcx6ndwizd6c8j3b0xhck7pa34-python3.13-django-mptt-0.21.1-dist \
  /nix/store/jqkgl81avwvg42rl8a8axfl618cx86md-python3.14-django-mptt-0.21.1 \
  /nix/store/cckzpxdj31gc0g56pmjyamyyykmgyjrc-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/2xkn3a7jd28lzp2njzc86855nxy8w4i9-netbox-4.7.3 \
  /nix/store/a3gp4yf4piw2rn13b3872gcnxnhr55hh-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/5dhq9amc8rmxx8wl8d8jwpr62y4836zn-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/xdppaijaw11wv81hz8qkv0pgwxwld0vh-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/ly6m5r2503pbnyhh9wyrkm3bahchqw38-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/mgvvj2pb890zjr8kmwsqvkcy1w16jdpl-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/igg47askwzxi7wpi3zgimczzg93j6cn4-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/al3r73qcwa8mqb2mvai649x2k155ljsi-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/51gwwh7a0n1vsglfn84gmfch7azjcnpk-python3.14-netbox-security-1.6.9-dist \
  /nix/store/6n1awzswrn551jsb26796k7a1xc045vh-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/v2b2362gwkj0r71szb9qkdr8hx32bkyr-python3.14-netbox-data-flows-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9szpmqqzqwb5fmyirn5zc1gafj9vida3-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/nniim576y4lpvb8n5z0pipr7ybcg91nd-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/cg4skvml4wdyrkfzy6yfgpbkr3asbr1v-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/9a0x0pwm5vvc58jl2h09r3rvjnnkl1ad-python3.14-netbox-sqids-0.3.0 \
  /nix/store/vcgqwij9nj5m4qvraqqmm0sb127w9mc4-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/ldkr89cpk4dckibd060gs2cnn5lk6fd7-python3.13-django-mptt-0.21.1 \
  /nix/store/xmkf83l4cmjn79mj27zxpy9gm1jg48vv-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/yds48ihhr78yhqy4nf0dxfasvk43h87l-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/516yr8yjhkjmw57gsndarvir31r19w3r-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/g11afi09snx9qg7171q9v2z0ha4vzl6v-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/d2py4m3n33vxl0yngxrlr8ik585ppcs6-python3.14-netbox-bgp-0.20.2 \
  /nix/store/wp9zdz6qp7dgklwh1h1xnawcyxyfb9np-python3.14-netbox-security-1.6.9 \
  /nix/store/1qxj61p3lrd5j4imx6whfn0hxjn9fix6-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/wlxgv49xa9wswk9a6q6q69mijai0wigq-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/sqr2a9r9z4lb2arpgbyijns3fxrkw5bb-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/vhnsz6qvvds9mfrqnxc8rwfasfzx52h6-python3.13-django-mptt-0.21.1-dist \
  /nix/store/k6p1da0g3n1sawk8i7c2kh2bbkq7r0z3-python3.14-django-mptt-0.21.1 \
  /nix/store/brz99hfhwc9gc8yyj6l3lgilwz2fj9x8-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/40ign5v05n18p92rvy06s8hcyvb8v94x-python3.14-netbox-attachments-12.0.0 \
  /nix/store/c3wl4yjfmw49qb2wq466fapkkmyfrnv3-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/ndr8998c2h8ph2bj96rdf1p1xv642aiq-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/hczhx6x8asl0wwi19nqngf8mwjjg4xfx-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/nqkvr597v3ijjn9crp9cijqsnhiiwkcm-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/ir2fiip5n58w7zywrkykkr9pziz4l1fq-python3.14-netbox-facts-0.1.1 \
  /nix/store/751qsgkv16gqwd0m5lr0bhq2qf62s7fr-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/wc2403c63hmv7jcf87lp2zvsaqghzaji-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/97kmpzc8lv8fycakxzf1pyrb2jijbaa3-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/9yaqx9bp8wmi2klkkcfpar74nhm5g149-python3.14-netbox-inventory-2.7.1 \
  /nix/store/55rd07c79zicg1zl8bfg27wh75m3j7xr-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/8ij95m0lv9a1mlpd3611w4fc0p4lg37a-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/707lc9jy8gnjkanqlw277xg51lblnxkx-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/ndc0qcsr552x24z5ky0q34rmaqy0hg0j-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/vl7s7hry0m3gs839np2yynz2r5ml6x5x-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/dnv3m1z1b1kpij1ccfx2dsccppwx21kf-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/rqywy7lndap2xqczjq7dihkk5nmkvh9l-python3.14-netbox-wdm-0.3.0 \
  /nix/store/bl48idsxipzqa35qrfvixzpppnnwnq64-python3.14-netbox-routing-0.5.1 \
  /nix/store/bk88r9jflk9hhfq97c1wcykg4rcadasj-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/fy4syj9d0s1514v22wgwin9kb7rw0bxh-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/05zaq9icna7xrw9mjbb9rw5qhkwfw7y4-netbox-4.7.3 \
  /nix/store/n0sr8hvhcqw9v00lnn3mp3f2pliiaymz-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/rcfxn6wcmgc2gj0l4ywfrrm05y6ys6wy-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/jpzp88yag0zyhkgjdgfg2bd45h1plbyy-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/5g4xfjjp6qa367x6d524w1gc8lisbhxc-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/v91azxqdml3lj58r14pkgyvrszdawrq2-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/92hxcc4510900bk34rx711vzar9p6kkv-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/8j531yxgdhfkvp1ia4wwcraikc1ssdnr-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/4kspp5kk1vnvd4h27azxxzn82qlgby16-python3.14-netbox-lists-4.0.4 \
  /nix/store/xvk0aj57qcbwjjh8rdlsx6y7nrcfk15y-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/hi7pm9bpf0sw6964ra4p8pi5s96r0sva-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/ai2x203ys7zjbkgdcb9gld24rzs9wbff-python3.14-netbox-secrets-3.1.2 \
  /nix/store/kqwvchlpx0fv7362p5la0x9z5nj4a3ir-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/1h3ddncr96rhq964lpaygglyby0smha7-python3.14-netbox-documents-0.8.5 \
  /nix/store/2ixsjhi2ps4a4armw6kiqvb8707v94bc-python3.14-netbox-contract-2.6.0 \
  /nix/store/01h804544lfwihv2f74mg7y7yapg8vbn-python3.14-netbox-fms-0.5.1 \
  /nix/store/w9vs65ki4myl5n4hzwra45jkqrh5xl43-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/51rc16cjv598abp387rrn2llrkz050yp-python3.14-netbox-security-1.6.9-dist \
  /nix/store/1lxsxgcjqw8ssaf8i7icm6bab0x49x20-python3.14-netbox-notices-1.4.0 \
  /nix/store/xipc5imcflnr2xjgy1dnc6l7m0nnl1n0-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/0ambshf4pkm69xbsb7q9rbakdsc21b81-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/chqabmdxq2716pjqgkq4phl5mf2bgr5n-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/94pgq5a0na8j34rkipj9pg25pg3s3jdr-python3.14-django-mptt-0.21.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/854z1pdm2hhm18h08x94jb3cc8ghsci9-python3.14-django-mptt-0.21.1-dist \
  /nix/store/9rh7by4q4h1spnpz8hl0g5v6wqmapk5c-python3.13-django-mptt-0.21.1 \
  /nix/store/fagywvk49wn30qvmwkzm6lq0gg4b709a-python3.14-django-mptt-0.21.1 \
  /nix/store/xnqm9z1ikc9lrjz775h60zrxi845wwjh-python3.13-django-mptt-0.21.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- inventree
- froide-govplan

  :white_check_mark: 31 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-contract
- python314Packages.django-mptt
- python313Packages.django-mptt

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- inventree
- froide-govplan

  :white_check_mark: 31 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-security
- netboxPlugins.netbox-custom-objects
- python314Packages.django-mptt
- python313Packages.django-mptt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python313Packages.django-mptt
- python314Packages.django-mptt
