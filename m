From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mptt: 0.18 -> 0.21
Date: Sun, 25 Oct 2026 02:11:22 +0000
Message-ID: <576171.c6392313664@nixpkgs.nixlore.dev>
In-Reply-To: <576171@nixpkgs.nixlore.dev>
References: <576171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576171#issuecomment-6392313664
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576171`
Commit: [`b66fc4cc12d5ee8c250cf2c4bd5fc8aa3f8d72e7`](https://github.com/NixOS/nixpkgs/commit/b66fc4cc12d5ee8c250cf2c4bd5fc8aa3f8d72e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b66fc4cc12d5ee8c250cf2c4bd5fc8aa3f8d72e7..pull/576171/head))
Merge: [`c5338cc1fe3387f611130928c82e5672805ddd8c`](https://github.com/NixOS/nixpkgs/commit/c5338cc1fe3387f611130928c82e5672805ddd8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152139901/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83cdw8kbm7cgqqxchhi1dw9jqzxpbly7-inventree-1.5.6-dist \
  /nix/store/jvh46df4lxvy881sm2sqbnwkaa5655wl-python3.14-netbox-inventory-2.7.1 \
  /nix/store/bpc3lqcxl7c3nhf5qbpwjnzjik5q0wln-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/gdd3c1snx7mj0pvskpnwx81k7anpbgmj-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/vds6lbn73s7m54z35hrw0sb665jjvhsv-python3.14-netbox-bgp-0.20.2 \
  /nix/store/d6gv1rwcxl9sj1qwvh6kvyjfl859xkdn-python3.13-django-mptt-0.19.1-dist \
  /nix/store/dri3zqn0sgjyqdhg7r746j1ailx331kf-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/76pmxi8ssfrhn1khf40kyjlbicvdfxqn-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/4xacs32fy9v54bds3h77vahslg5wzf1a-python3.14-netbox-routing-0.5.0 \
  /nix/store/810nc24hsf9y99n22vvfwskw9h7snp67-python3.14-netbox-wdm-0.2.2-dist \
  /nix/store/7w7b29ybrc464i8i4a1apxp0h1x8zcvl-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/gv1a2h5p724b8gxjlgbaplnlhbah776k-python3.14-netbox-documents-0.8.5 \
  /nix/store/sh03j00hzga9qx9vihbgi7lgbsj2570q-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/8p63bqhxa35a65cak6d432mbkjhvx78n-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/99pxv5fwn77b5fp403bkrcr925h8aj5j-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/0phvmns3sxgky975afxnxyqkvmj184h4-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/dvbgbljj1dcs7l9915bjvix8k8hxg9d4-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/56ys6xs499wfmnvk65najk7qxi0ga57b-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/nhcsnggfdrm81fs47ss3g86j4lh2lz8h-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/h7xvnxif5570nbzlr1xiqbyaypc79rvj-python3.14-django-mptt-0.19.1 \
  /nix/store/1q2rg56qmg332cgcr3i4cf5kjd2318lr-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/78w263k9sx1fir0qbqz82f2mgwc92kqq-python3.14-netbox-security-1.6.8-dist \
  /nix/store/h6l2jlfydgp8jr4z774l4fbj35jm5mhf-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/xl9f3cdfmnybi9sa7z20n96wnnvwahv1-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/6d16w4j1d09lsz6p5j2ibb5gig7bdl90-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/yrbwihbsa3xbzj0mdlg2saz1zlsn34aa-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/ja4dkyqmz0ziljg69r7aldcw5mfkwzqw-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/l8bg7lmviy97nhr9kka2ckcwqrqz8rmv-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/wsig0jj5sdddh94dvc4klz93fhfbii8b-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/kkg695yx86kss9w976mzfnv16w720msk-python3.14-netbox-sqids-0.3.0 \
  /nix/store/mhpjbwv2cbkrd28g2dqd2mm82q89wy1v-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/fbn030d3r8n40c3idh51h85bpa8d4sl9-python3.14-netbox-contract-2.5.0 \
  /nix/store/zinvvrjzj9gs7w5sg5rdnsp6wk3gfb04-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/1gz65s7n7y07l56gxpdp56n32pcxwa1d-inventree-1.5.6 \
  /nix/store/zdhlm88yd4cgml559d11vdvcrvjzcywi-python3.14-django-mptt-0.19.1-dist \
  /nix/store/vvvnndp6qdm47ryp03lmpmpz3akc0hsi-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/0djs5zk22zhkyvag273d8vbspbkqhpr9-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/ha3pn5cbj921h3c2rr5x16q6wscxgg94-netbox-4.7.3 \
  /nix/store/6klz5ckl57217ig8f2w8jmjrbjnmf69g-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/lbkhah1hpq34h4mvz8rdbnjw2d1mps54-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/7axggl79z2sv1sp6v7nm13llkg37zr46-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/rzbf954n77kn47wk8cn3ihmrn8sz3hd7-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/p1v9bag3jyp8yz8f7dl6yvakrfmjwhkd-python3.14-netbox-lists-4.0.4 \
  /nix/store/98nmvmkfr7ls4fnkhvn2vbmis1b1i9yg-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/zbcyj3vs3fyal4mlqqhiw3l96b1f29gq-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/b9jbr9xz81vrsq0adcnqjkcn0rdc4vh9-python3.14-netbox-notices-1.3.0 \
  /nix/store/gfx8zz0p5ma852pd08gmcb1d2w51llis-python3.14-netbox-lifecycle-1.1.10 \
  /nix/store/5m7nqw56csf1w3cyj01lzrcm2r3a7ccl-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/bhj6caxc15448f17fwp3d6kgm88idsqi-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/klqq51ira4awzvwmmwfc6ch3qy6qpaca-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/kjl6dw5kdfxg0l4ficarn1lv8lcsjj9a-python3.14-netbox-fms-0.5.1 \
  /nix/store/5d5j7hrs5kzw1il1kqys0iraahhs1gw0-python3.14-netbox-attachments-12.0.0 \
  /nix/store/gcgd07w338n6irrrrirxr9dc8gpjds5s-python3.14-netbox-secrets-3.1.1 \
  /nix/store/pr5rfchviyqbs22j27sispzsv20ciy5i-python3.14-netbox-wdm-0.2.2 \
  /nix/store/49dkrngr5804yh4hr4bm5ryi4wrkgpdc-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/d7rxmpyj3i57nc8b10wpza2yhbpj99fn-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/2n6a5grhrig5gyxmnf38g2a1b11n4w0m-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/4kv74jicyb9rlld8bllbzln6bbcd2kzm-python3.14-netbox-security-1.6.8 \
  /nix/store/0am0nzlh1g92r8y240mcfixan47gqzij-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/1f0ga3zr63067xmqx1bz4b1fn0mrqcr9-python3.13-django-mptt-0.19.1 \
  /nix/store/cqj8s5xsgnmvbainhyd4kkk5sr7fy646-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/asaxw2jmc5zwysx1vm6bc0qcqrssfa7j-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/f3xgzyhq98zay78946ngx6a7krb6wvbz-python3.14-netbox-facts-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rcw9kx7ppghg1yrws11hw601q6i2lxh-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/kmlkm5frs774v1j2dv13razhqhnsfkk9-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/1wjcxa67k5042jalqwkrvncvan1339rx-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/wxlpk9qcig1czcdrgmm0a236kvy14m3b-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/xjgbdyaxr1nr1gfksbkqhsp14lhnnab9-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/8iq4bal3wqpi1xnjgzh6rqm81zmva1fq-python3.14-netbox-contract-2.5.0 \
  /nix/store/vjhngl6x3vbs0qv5gic07q0vp4w7yvk8-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/4yp7ai6lzhasvp3g99kkdqrfrx2ca8m0-python3.14-netbox-fms-0.5.1 \
  /nix/store/1k4j39va1axb0ddfj26my9k8zh9m8jhd-python3.13-django-mptt-0.19.1 \
  /nix/store/rhxyxk12nlf8ad49mf5xxsbnvwibn4a8-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/yx0fgdwp37br96g4gkw89vqqc9v3bs61-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/jbrbgbxn5v1qhix8gvj9yxz88wffmx7a-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/k4zblkxcfpm66lsgsiiip63rn6pv9cl0-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/9qwbsjs5pbjsvpvb6x7xayrp3d5fzaw2-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/nmqns8aj6hsvck05c5zpninxp1xpr9pp-python3.14-netbox-wdm-0.2.2-dist \
  /nix/store/b9s1lkxprb8zk3h09h3wv194bfrd805q-python3.14-netbox-attachments-12.0.0 \
  /nix/store/9jn0iv6mkzvkz4ywx1djcwpa32wk3d42-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/rg7mld47b402zwwyvj8v6a296mjanz8j-python3.14-django-mptt-0.19.1 \
  /nix/store/ppbk8avkydmw5qjxfrx9zaziddsvpvkj-python3.14-netbox-lists-4.0.4 \
  /nix/store/8mnp9qpj9xb5sl9vrk14cqbyh2d9q4g0-python3.14-django-mptt-0.19.1-dist \
  /nix/store/2cc6rq37gifwrzq0i5wlz37yi7p4888m-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/76fpvhs1sa7a2phsrf1szi3xr27737nw-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/85828wzy8g7231y54g2d0i7avy89i8cb-python3.14-netbox-security-1.6.8 \
  /nix/store/6swzaixhhyf1m668ayz1iynm1zr9lgvl-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/hdzlxskl85bc0xh84m15rn7sa81b3x9j-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/p6nlb3wpi9knw621bikzj2v60pnk4yq4-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/xd91jmrc09p3hi2p37q8myjp1qnf8kxg-python3.14-netbox-security-1.6.8-dist \
  /nix/store/gxi5fllhd2c182snjmcq337xfbr1cq49-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/rwlpsbp7jh28m7z4j4hcw7ym33my28a2-inventree-1.5.6 \
  /nix/store/9iwmn095cgk92l9lrvh2j58xwhmaji80-netbox-4.7.3 \
  /nix/store/2v1mi8fs9vy2zsgplq5sshnxq2hdki1x-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/xgln01a8rmm5jx56qxvj9s85d5bm3wxk-inventree-1.5.6-dist \
  /nix/store/yrfvnry0skacpvl9z6l152vn24nkbkp1-python3.14-netbox-secrets-3.1.1 \
  /nix/store/mzw5m0bxkl1888rw58f3vfkjaq13bdpb-python3.14-netbox-wdm-0.2.2 \
  /nix/store/nr143whpcw53gjqng5k861jb63w67ivw-python3.14-netbox-bgp-0.20.2 \
  /nix/store/fi51y1p04z5vyld361wl7xfarvgzk4zx-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/rkjypflf6z198mfrn7xksjl2mdhin19v-python3.14-netbox-sqids-0.3.0 \
  /nix/store/v40p16gcdhcknmajhai05039cjf04l69-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/nk3vwvpbrbcj1piipr0z93bxgspkbd9f-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/k84s9bm6cx1dqgxisdikl77dx2bbr4f0-python3.13-django-mptt-0.19.1-dist \
  /nix/store/5fn21j6n1lyvm3gdrk0zgrpgk41jqq8b-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/84ivspsaf9mn0kr1da2irj9xy58wz7wf-python3.14-netbox-routing-0.5.0 \
  /nix/store/z5lv63qbiaw20k1jg7r06b0hi9mjfb6c-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/dqvprdz586l9lzkjm9fxrbil587ismg0-python3.14-netbox-documents-0.8.5 \
  /nix/store/paha5qhi9y8fpfh9dp1x52rhhihpcqf3-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/kj7kgwa3m9kghj4szx33sn1mqvb7m2qp-python3.14-netbox-notices-1.3.0 \
  /nix/store/ga1ji1zra629cp3aca7h01k1mdxny1in-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/b01xnzgkni9i7dsmczdav903dx157670-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/92g4i55ghis04gpwlmak9gz84b2vvv20-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/plfb5qmnd7j76g1055nyjlypc9n5lfm7-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/9y4iskzjzvwr5aw9snlls4pnmv49lbir-python3.14-netbox-facts-0.1.1 \
  /nix/store/0jy1nzrz55b68hcm8qwq2zw3gjpffr0k-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/q0mrnbq33ffl846b84n3f2dzbfn8xh5v-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/5mqqvgskxbkdwqvbr42y4akaxahww6kj-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/rzy5k013dl31y1w1pg6vj5f241w6ngkz-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/27mamwpjga99886v2l9fqggm662js5w0-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/3hn980jscnyqrg99kya78q0bsrvf7f1p-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/jiv6ab1lyw43d11avsvwv8hniishfl18-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/d9872jc9jsch8s3kby4pyjkcdl8r1ylq-python3.14-netbox-inventory-2.7.1 \
  /nix/store/wfkv06acv6qy0h6sjdwxwlrg0n06rzgk-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/7fm0dww5x7nhj57snkzk0l4jqwsmarih-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/8g4jq1zyx6ndzs29h89xhrrvn0p4aliz-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/x1zcqm8d1pl7gmyn5i4g0imnna07dvs5-python3.14-netbox-lifecycle-1.1.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6qdbdn7z35v5vrx4a43pvddrqj2pl38-python3.14-django-mptt-0.19.1-dist \
  /nix/store/ikcqd25s2xs9l33dq315x93a273sv8vh-python3.13-django-mptt-0.19.1 \
  /nix/store/ap7wlfj0i4d3d9j91sd4hyvhlhp1d7lk-python3.14-django-mptt-0.19.1 \
  /nix/store/g8iw2pp00d7n44dgrsnrvgwv0jmh03r3-python3.13-django-mptt-0.19.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 32 packages built:

- inventree
- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-documents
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
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-wdm
- python314Packages.django-mptt
- python313Packages.django-mptt

---
### `aarch64-linux`

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 32 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- inventree
- netboxPlugins.netbox-documents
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
- netboxPlugins.netbox-facts
- python314Packages.django-mptt
- netboxPlugins.netbox-floorplan-plugin
- python313Packages.django-mptt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python313Packages.django-mptt
- python314Packages.django-mptt
