From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Mon, 19 Oct 2026 10:34:32 +0000
Message-ID: <575801.c6265220980@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801#issuecomment-6265220980
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1dcacb9`](https://github.com/Defelo/nixpkgs-review-gha/commit/1dcacb95cd0e707fbeb02613c98183734c22b2b5))

Command: `nixpkgs-review pr 575801`
Commit: [`1dcacb95cd0e707fbeb02613c98183734c22b2b5`](https://github.com/NixOS/nixpkgs/commit/1dcacb95cd0e707fbeb02613c98183734c22b2b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1dcacb95cd0e707fbeb02613c98183734c22b2b5..pull/575801/head))
Merge: [`4391e8e08d9912e3f2ed3b5e5dbdaba43d516149`](https://github.com/NixOS/nixpkgs/commit/4391e8e08d9912e3f2ed3b5e5dbdaba43d516149)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39184526493

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3daasc6zrh1wjqjpinx6rfc92i20hl2l-python3.14-beets-ytimport-1.13.0 \
  /nix/store/s8imyc0271sxg23lla92j5zsp4bjc6qm-morphosis-48.2 \
  /nix/store/xwwaw6hrad7fphs8fb37nnqxsskjzid0-better-control-6.12.1 \
  /nix/store/8vqgddnzixhrh4zx0v2yk19jlbc6hps0-gerbolyze-3.2.0-dist \
  /nix/store/4qbb53wiz2dvx1dnw1ykyy9hkamd4lah-python3.14-mov-cli-4.4.19-dist \
  /nix/store/d1scnray6q13lxm0i729ivsfb8j3ygk0-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/nn2gzgdyhig6x6078pyl5byqb72z0kai-python3.13-beetcamp-0.24.3-dist \
  /nix/store/m6zrz9a3cqdz0m9l6i387srs2g85586y-python3.14-beetcamp-0.24.3 \
  /nix/store/58gwyf3p7fj72adwav0a84svyhasajfh-pantalaimon-0.10.6-dist \
  /nix/store/6jb39mxygbx7k3szqzv15xbbm1g185va-maestral-qt-1.9.5-dist \
  /nix/store/ds36kc8mnk16ib4xhp0xa307jqgzgfzj-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/5ypwanihawr9vl02x4cqgr16g1dzd8im-python3.13-beets-2.14.1 \
  /nix/store/dgl3hqzbrprqnvrj55qh3pgh9rv2pfxi-python3.13-beets-2.14.1 \
  /nix/store/m0q2smhbciz1sfs7zbr1lbrdggidsjxs-dnf4-4.24.0-man \
  /nix/store/075psv5hbidza7kdliaa2pf03x36fb8w-pince-0.4.5 \
  /nix/store/lyakc7l006x65cw50pbwsk05sq5b470m-dnf4-4.24.0-py \
  /nix/store/vsjdgd4f9ih8rjvvsy257mnigw9idxv3-rednotebook-2.43 \
  /nix/store/p8cadkr1q5ny35mf4pq9c9w44pxnzz3z-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/jmz3asmpv7jg7brkp83x8z348ivlvrl2-python3.14-beets-2.14.1-dist \
  /nix/store/31w2i8y7ipy8rpcmla7p6l2sa9avy5h6-redlist-0-unstable-2026-01-30 \
  /nix/store/liqs2bnsz8c7q3j5fdk433laqk6772r1-esphome-2026.9.1-dist \
  /nix/store/jv0lb9v0ygvwd1zanbzpss8468cahz6j-python3.13-beets-alternatives-0.14.5 \
  /nix/store/y05ddzk0z5i7pkk10rf1s3qkqbww4y0m-esphome-2026.9.1 \
  /nix/store/fmrvzh6rjhpk673avm8s65d2wiszyadh-python3.14-beets-2.14.1 \
  /nix/store/f31cqxg3gnrh0cd1v96qxa2k8zg6zp40-alpaca-9.2.5 \
  /nix/store/cv74cfz4xnncmccsjxpp3qp40cvhlfrz-maestral-qt-1.9.5 \
  /nix/store/nlzqws98pwqyhq01rdrq0khcqqb462cl-gearlever-3.4.7 \
  /nix/store/04xldxdl7vddp4vp427cf44l26gkqjcd-pantalaimon-0.10.6 \
  /nix/store/d6fp0pgimxn92q0xii743y1ysznj2phl-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/sl554vldjgkgj6gimjzkb8iyz7xy1p2j-python3.14-beets-audible-1.6.0 \
  /nix/store/ycfy307g4swga7fgv5lbjalpfwpraj13-python3.14-beets-2.14.1-dist \
  /nix/store/1j290p90b43fr1cvmdpjw7iqimxwdnhv-python3.14-mov-cli-4.4.19 \
  /nix/store/7hfw1f28fkdk623s0a3b4ij9v8fqs54i-tartube-2.5.231-dist \
  /nix/store/nfyw6965c3n5nvjchh739grm503ksyvx-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/20wd5xyxpkgjy8dj5vskq5aq5bn9jmx7-python3.13-beets-audible-1.6.0 \
  /nix/store/qbqh75dfcg1v4vcx1n0xbjwd9jvikwpc-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/57ah5lgg6086k2y6qaigj01zm4gwhv64-pywal16-3.8.15 \
  /nix/store/r87svdpzhx2cgwyvq9wcsc21k23zp9mn-tauon-13.0.0 \
  /nix/store/k8gqnbq9n6p73z8vrb32zy87fbillmig-vectorcode-0.7.20 \
  /nix/store/k0zj8wq8i9jrq3pry8s39lhm0p30b6l2-deface-1.5.0 \
  /nix/store/zybpp3fnflcxfsfflq0ca9jfkrfk9zx8-odoo-19.0.20260104 \
  /nix/store/fs4l1snwbhni63dp1az6gfjcapzgvqjw-amd-debug-tools-0.2.20-dist \
  /nix/store/0v2441gm1rj7gsgn9rijbmzi62x8gl1d-python3.13-beets-importreplace-0.3-dist \
  /nix/store/3mbsw430yqx4jcc83nyj6c8im66cngkc-python3.14-beets-audible-1.6.0-dist \
  /nix/store/iymynk0ig452zsk4na3n4k6s87vsxgnf-amd-debug-tools-0.2.20 \
  /nix/store/dqa4f4aas43bv1bf1k33d8ci9n1d33la-tiddit-3.9.7-dist \
  /nix/store/bniyz2a3ylnjwfra32489n3xwfsb97ym-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/2sd930crcwrf6idvbldnzhcphqh9mldj-voicevox-0.25.2 \
  /nix/store/kb4wj2mwzr06yhgc0vvna6rwp727qr01-tarsnapper-0.5 \
  /nix/store/2jr9vjd87vgqci09qcj0wpqs2rvh5qkg-python3.13-beets-importreplace-0.3 \
  /nix/store/jq8vjnjiwhbgph80k2m7bj0wvag2pjd8-redlist-0-unstable-2026-01-30-dist \
  /nix/store/gw3dqis9gcfb5dwfprm719nl29gyjqz1-dnf4-4.24.0 \
  /nix/store/9lg6s0vvw8pii1477951fl1x4365g74v-python3.14-mailman_web-0.0.9-dist \
  /nix/store/7gmf9yh65h204aibvxipiqybxs1295iy-python3.14-beets-2.14.1-dist \
  /nix/store/vfy2m32xinwnnjvl04jncyy7q9cn1ldq-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/r12nh85vqlz0ydc3c6r0hs71aqq69hba-aurral-2.10.0 \
  /nix/store/3p5mic0z4xqvw029prml4kkqlam0g4j8-python3.13-maestral-1.9.6-dist \
  /nix/store/mn7c8dwjdn415z9y4ky8ilbbqjzr0ssa-python3.14-maestral-1.9.6-dist \
  /nix/store/6n545gyfq6dai06xwmpyxm88xkcgvj73-supergee-0-unstable-2023-11-21 \
  /nix/store/88g4hsirgvqfgxjh4ygnjljgbdlm2sqs-python3.14-beets-importreplace-0.3-dist \
  /nix/store/1wr1q1yjk9d4r47w3ad8ycj5f3k7wzii-python3.14-beetcamp-0.24.3-dist \
  /nix/store/39y6nw2lz140yk1arnxhfb6z2d1pbwgd-python3.13-beets-ytimport-1.13.0 \
  /nix/store/1bghv1n4qgpj45mv3mz5mg0i67kcravl-tarsnapper-0.5-dist \
  /nix/store/vl4swyksz7lys4iax5mqjfafqhr0qbp6-python3.14-maestral-1.9.6 \
  /nix/store/7hmkmib3himzfz6akhkij1pflxxskw0r-rednotebook-2.43-dist \
  /nix/store/k58akw8hhqr5d8a7z1fig8i3y23xbbii-python3.14-maestral-1.9.6 \
  /nix/store/bhci2ka8d6qasbdr7l0vg42x35byr99i-pywal16-3.8.15-dist \
  /nix/store/7pk5yhfd3ip1ylwc3dfgiwik8lcyw0zn-python3.14-maestral-1.9.6-dist \
  /nix/store/s06c7gkdq4zxiyz9787wifpn1mn0pnih-tiddit-3.9.7 \
  /nix/store/47bha112gfzqj170z9c26xn5hw66scr5-tartube-2.5.231 \
  /nix/store/x1z173yxdgbs0j3p7cg92ljdvvchar8b-newelle-1.5.0 \
  /nix/store/zy0bjiv92bmhmkmgh84lc1hqn6467qn7-python3.14-beets-importreplace-0.3 \
  /nix/store/yjvrgnq4ry2hf3ncb5wy6mnr9agy20zm-voicevox-engine-0.25.2-dist \
  /nix/store/qb3mmzmbcgdb3125xabvgckn7sain45h-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/kcs7xdggr6hk8v6i0q4i9rgc7xc1hiz4-buttermanager-2.5.2 \
  /nix/store/9zdjp0yh3hgvajxlf87cmv8f21g5hkx7-knot-resolver-6.5.0 \
  /nix/store/6r7k0fpbphqazrbqhh52v3y409xw0hwg-buttermanager-2.5.2-dist \
  /nix/store/vpc2v0n6xfjwp5ax9fw89n6dj65kwv9q-odoo-19.0.20260104-dist \
  /nix/store/lvxlnrizl5kvvh2pijha5vm9q8yd4v3j-python3.14-beets-2.14.1-dist \
  /nix/store/xqdfm5ahv77gyb5q6wgmw0cjni9qn6kr-python3.13-beets-audible-1.6.0-dist \
  /nix/store/40n199h6j1ki72q41czgb71rk8qp9fss-python3.13-beetcamp-0.24.3 \
  /nix/store/60law8xlb5yads3ndwrrjbsfnkl7c556-deface-1.5.0-dist \
  /nix/store/03dpr1k9fvw1fa9hnp2283nbpk9byfhs-python3.14-mailman_web-0.0.9 \
  /nix/store/0fa1hrk0b3bbxh2qyp63wmh5c2y8zkr8-python3.14-beets-2.14.1 \
  /nix/store/9qm1dli9bivb0p34r9c71hr4maggzbn6-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/4dkaklkfgin75qzj8l3v7xjylqdhri8q-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/a5267fn7jym7l76jdrnik42c058xmira-gerbolyze-3.2.0 \
  /nix/store/4vlr2x0kjk6a4x2hhz7cn8j5kdwxnmxw-tauon-13.0.0-dist \
  /nix/store/jxg0fnh8lxwh3yw8isbr90ngmhxj9q7l-gam-7.43.04-dist \
  /nix/store/5c9ijlmm35xf6m6j4dbv2wzrbmf92b7a-python3.14-beets-2.14.1 \
  /nix/store/d4kl5wpv22k8jlhs6sijm3ljvdwzm341-voicevox-engine-0.25.2 \
  /nix/store/lr9rcvy7ypmy7pgf92gn0gfvkaggaskj-python3.13-beets-2.14.1-dist \
  /nix/store/6l1v39jwsxz7v1wb0nsilailr4s54hdj-open-webui-0.12.3-dist \
  /nix/store/62n2vkwcnp1i97i025da8fn7323yyafk-open-webui-0.12.3 \
  /nix/store/4ahci5d6nqynaifdimz5qrpz83qs12l5-knot-resolver-6.5.0-dist \
  /nix/store/9gh37zmnhgzdicvhwma94i0p1whrsvk1-python3.14-beets-alternatives-0.14.5 \
  /nix/store/r70hhd8f4pxicnvg5bbapxkdfxr0nwqb-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/kj7siq3ljg54fq72w4227h9xgycsswsv-python3.14-beets-2.14.1 \
  /nix/store/2dc1zk3ljr476lk3l909x09qc18fjlqa-python3.13-beets-2.14.1-dist \
  /nix/store/mxycgqglf3cw5k2fch8rvs45dmfdjlqp-pantalaimon-0.10.6-dist \
  /nix/store/gd04lxzizg9hm1b0c8z9cf0wghm0k574-pantalaimon-0.10.6 \
  /nix/store/kw6ldvdrnlv61jkn5snw6q4cjavh585h-python3.13-maestral-1.9.6 \
  /nix/store/9nll8b3a5ci4y966w6i56m4xxsp77w15-gam-7.43.04 \
  /nix/store/lvg4qgmpyax8mkyvkij8xbwk23ylb7i2-vectorcode-0.7.20-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/cyq80bdnaak0f6gbdih31ccyva558v6l-supergee-0-unstable-2023-11-21 \
  /nix/store/insfx8yqxjay81bh2plmvr3n7i6kzrwl-odoo-19.0.20260104-dist \
  /nix/store/81p2ar15q25myz0hqq4ifwj7lhcgjrfb-python3.14-beets-2.14.1-dist \
  /nix/store/njckpsskpigr7iqnh132j76hs7nrp9rm-pantalaimon-0.10.6-dist \
  /nix/store/vy0rkki6987hw59v21lx4v3w0dbh3c97-python3.14-beets-alternatives-0.14.5 \
  /nix/store/pxgywn3d6w0l2z54sifsjzrqdlybhy74-better-control-6.12.1 \
  /nix/store/90vmkf9ldv8ih5cypy2ds59iwnw0rz2k-python3.14-beets-2.14.1 \
  /nix/store/c5fn12zb777la2y6gvcyjif0knpn8xd6-gerbolyze-3.2.0-dist \
  /nix/store/bf80p6mhws3gfaqssln498qd02d66kqg-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/0qpggrv0z0p3vzin5idz4wysm99893rc-python3.13-maestral-1.9.6-dist \
  /nix/store/3hyjkfdcih2s45q5jnbmcpard67v7jqz-maestral-qt-1.9.5-dist \
  /nix/store/q7s222gjhcvx2xdmls98r32k75gphlss-esphome-device-builder-1.24.0 \
  /nix/store/6xax4lpmj3y0yg89bvqj0c89k5mhx9ap-buttermanager-2.5.2 \
  /nix/store/7v246n2n5k8kvfm59mi78z8q8pq6gsz7-python3.14-mov-cli-4.4.19 \
  /nix/store/9g1wqr9r97crc18zdfh8pa5hsq9fx4bm-maestral-qt-1.9.5 \
  /nix/store/hh1z4sfm4zlzdnhbys4kmcnd9scc9069-rednotebook-2.43 \
  /nix/store/w9bprl15v8q0nx5hnifdcsgv502cx8hn-python3.14-maestral-1.9.6-dist \
  /nix/store/dm63ihix8vcz2sfw6zdpfpzc9m1ma4ld-redlist-0-unstable-2026-01-30-dist \
  /nix/store/d9r9b76yxncxj89pjxig90b9kfzcjbkj-python3.13-beets-2.14.1-dist \
  /nix/store/vdmqxg54pvmmglds6yn7bfh3jzw3lamg-knot-resolver-6.5.0 \
  /nix/store/g5qblhshlbkwibn04mlyc5sb16g9y0hb-alpaca-9.2.5 \
  /nix/store/5zzj2kakrr631m7fsm2s8y4vaifsfyyh-python3.14-beets-importreplace-0.3-dist \
  /nix/store/qmzywpmp61rcycvdfwmj9i2m7zx5xqvj-gearlever-3.4.7 \
  /nix/store/qqi5wf0pr9mlvixknib9zj5pv334lf4w-esphome-device-builder-1.24.0-dist \
  /nix/store/fh9n4sbs59ysv0vif0smyijrg2qpz9z0-tauon-13.0.0-dist \
  /nix/store/7hhsnp1f2awxr3amb34yj303hj0agjvp-python3.14-beets-2.14.1-dist \
  /nix/store/y5j82aqwpaakhss4p2vs0fr6qjlfby70-python3.14-mov-cli-4.4.19-dist \
  /nix/store/8vbkd4vvmk66ppsfy6rirn4g39ahn0gj-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/31j4m2xr20kx8y8l7if3m6w7ms3qckhf-python3.14-mailman_web-0.0.9-dist \
  /nix/store/jpyq04wqbh2lcf66raw8s1n5rc2hzpmg-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/q5n03zffrb5mp4j8w03hmvbcp6qm1si2-pantalaimon-0.10.6 \
  /nix/store/sy2wv734mnym2w6s4ilmghav99fqpg2w-python3.13-beets-2.14.1 \
  /nix/store/c6rcqi3qvhnnfkrq8man4xmqr9aa1q8f-python3.14-beetcamp-0.24.3 \
  /nix/store/rs5snzw1cnqsnv9qj5n6akbaj87d6ib2-python3.14-mailman_web-0.0.9 \
  /nix/store/8ziw0n5z9dyas050x6i1fpnhw0b9j3c3-odoo-19.0.20260104 \
  /nix/store/nqifmg3x78wwjq41k4znjz2pvqvws989-aurral-2.10.0 \
  /nix/store/91l88a1g65sgs9wdq5b9kr4kz8c7swbp-pantalaimon-0.10.6 \
  /nix/store/c68k2lqnvk42jm0ljklq27ia1a67m2ci-newelle-1.5.0 \
  /nix/store/fgh3vdhxi3nw4fj88fs1fbxaiaadickg-python3.13-beetcamp-0.24.3 \
  /nix/store/gv51md467x8vgjfrxdag6k8ckhhl67b9-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/mzisa1wgfmvhjphiy5wwa6bi38v60a1a-python3.14-maestral-1.9.6-dist \
  /nix/store/80nxcglzlmyjqvqwv49r59x0rh5mv1wf-python3.14-beets-2.14.1-dist \
  /nix/store/8zcyq53rnp532a1xs3ba77drwr3mjk7i-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/hgq52kxyb1qkjxwq3r2hjbdsbfg42291-python3.13-beetcamp-0.24.3-dist \
  /nix/store/8x4gl4hvbhy7yvm1wzmc8bfci6wcqqsz-open-webui-0.12.3-dist \
  /nix/store/lb2dm7jvx3gbd39hlhgh9w81xf4g5day-esphome-2026.9.1-dist \
  /nix/store/cym76fkx6q2dxxml3wals8drc7if00mr-python3.14-beets-2.14.1 \
  /nix/store/jlgg447v855jilai7p3fylzif8w4fls5-python3.13-beets-audible-1.6.0-dist \
  /nix/store/2smxy7assq3s9s1n5wczx340mrxjpi48-open-webui-0.12.3 \
  /nix/store/sa4misc5s0rc38id9lr31dhzvf7p44kv-voicevox-engine-0.25.2 \
  /nix/store/ba8na51bapgzpvzyimdxm47qsb823p5r-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/is05c5jxzbhbrnxw0gygkqxk6l0yc2bz-tartube-2.5.231-dist \
  /nix/store/kb2g9w6aq8mnmbm21xliyld4d9f8x4ip-python3.14-maestral-1.9.6 \
  /nix/store/qs8xilwssqaz49jzmj3qigcmsqqk9c33-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/xazd6gzdhri5d0rqkk0kbhjh80700w34-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/s3h4gp270zbgxgn15lhlks0clh70k442-python3.14-beetcamp-0.24.3-dist \
  /nix/store/4r73254x75jz44krv30swd3pyd44zsfk-python3.14-beets-2.14.1 \
  /nix/store/vm6saxdjq02zp25imsvr2f96axr5cbxx-tauon-13.0.0 \
  /nix/store/hiyr2cxxsizhlir6yhf6s5j5zikmbk3z-python3.14-beets-ytimport-1.13.0 \
  /nix/store/qgqhp9nrdi2xzkx3zf1ilr6dmffk4zkx-tarsnapper-0.5 \
  /nix/store/0kjp8g00vw2w7glvpc4zia9ybhn76y2a-tartube-2.5.231 \
  /nix/store/p9nvgrif2k25x6ww58xjki979138ykpw-amd-debug-tools-0.2.20 \
  /nix/store/w2i92737bvsg2xymk6yplih0dmc2h6zv-pywal16-3.8.15-dist \
  /nix/store/1ndd2hpbcciwyk20xp5zvbrx99x9971i-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/5g3pd9imx8gijfrn8v9wq5qcjf4fvg5j-python3.14-beets-importreplace-0.3 \
  /nix/store/yf9azcnkjmqs555bc8311190j54df5n0-python3.14-beets-audible-1.6.0 \
  /nix/store/17jzajv1f3lglx1dk6fjp4f89vr7p8i4-python3.13-beets-ytimport-1.13.0 \
  /nix/store/rgv7crzxh3hk56qvx8bi0sns3m82mc4i-pywal16-3.8.15 \
  /nix/store/y6g5cgq4mxljmfz308qx1jdhs0p60ihx-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/61my26v7crwvzngaw5rld859i4ny2qgv-python3.13-beets-audible-1.6.0 \
  /nix/store/8fw9amnzj6xv98s2kshr34zr5r5zlcsp-dnf4-4.24.0 \
  /nix/store/7is1qkr5dh75y659flsyykak8lq752g7-gerbolyze-3.2.0 \
  /nix/store/hk8ci6d9nqqzrjsyid7i58w4bsk5l3r6-python3.14-beets-2.14.1 \
  /nix/store/jbswxbjv1d0r6ac5x9sb7pmdq04sidj1-python3.14-beets-2.14.1-dist \
  /nix/store/8s2qmprqqjw13kjxcz6i7873vbziay50-python3.13-beets-importreplace-0.3 \
  /nix/store/rk0jnqwnqnif5r7b53dzwrkgyiwshbdj-knot-resolver-6.5.0-dist \
  /nix/store/8m6aky5c5n0rh4v48bkmg8jdgjv6qq7h-dnf4-4.24.0-py \
  /nix/store/w86hl49hj8y4xi7jxw3ry9zg6rnsga8k-voicevox-0.25.2 \
  /nix/store/pvx5jhbzpsr0irycmh5iw5mk7xl3knh4-redlist-0-unstable-2026-01-30 \
  /nix/store/h864biwwl7qbp35z7sf3hziz3arcqgxq-rednotebook-2.43-dist \
  /nix/store/pf1c5mwd10mp2bc6ykxd8qjgpp3amlgm-tarsnapper-0.5-dist \
  /nix/store/76k84gr096bxqlhlzza4w9p9cryavffs-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/948j6gjsa7l1ly5iq5d0gqbfpfvd4jgj-python3.13-beets-2.14.1 \
  /nix/store/bys84mwwkg8d4bh9l2ila4hk4xrr7hjj-gam-7.43.04-dist \
  /nix/store/7c8yvzxfd3w64f9ggzif7nk6xczjbvsq-voicevox-engine-0.25.2-dist \
  /nix/store/6wdz4pqb6dfl8ihvjc1fc8x652j1750v-python3.13-beets-alternatives-0.14.5 \
  /nix/store/vxy9c4j5haqwlqrkh3ahpxcp2y7gfqkb-buttermanager-2.5.2-dist \
  /nix/store/q1xj0isv726bakpz24p412shfkvjywpc-python3.13-maestral-1.9.6 \
  /nix/store/d77i8j4yhqgq80w980xmbi3wxgf1b9sk-python3.13-beets-importreplace-0.3-dist \
  /nix/store/c8qzi64znpddkd6ivfikwfadlnkyyhra-python3.14-maestral-1.9.6 \
  /nix/store/fk587zfcx243z8hvwn911i84qqfwcl80-pince-0.4.5 \
  /nix/store/csd7ca22g8mfjx0y968i5w8dxrjg0c83-python3.13-beets-2.14.1-dist \
  /nix/store/vnfbf1h0bi9b7w2hgb9lwbjra8k3qlbm-pantalaimon-0.10.6-dist \
  /nix/store/xk2kkmka46ccr899n4pccd9i8qp92xpa-gam-7.43.04 \
  /nix/store/c7fnsva5gfi8wcg4pq9b2dxajqxgdi1j-amd-debug-tools-0.2.20-dist \
  /nix/store/l8c3lmawz34m15whkwyywq86m490g80p-morphosis-48.2 \
  /nix/store/7377dq53b5vyfd7k5qvl1cv9qx96ik7f-python3.14-beets-audible-1.6.0-dist \
  /nix/store/gk9vz3qcq93212g74n3rajm5wslc3iwq-dnf4-4.24.0-man \
  /nix/store/1lgdiacfb91a8zql1f46s1xj7yciw1fz-esphome-2026.9.1
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- afew
- activitywatch
- aw-qt
- lxd-image-server
- esphome-device-builder
- sasview
- tartube
- sbomnix
- typ2docx

  :white_check_mark: 57 packages built:

- amd-debug-tools
- beets
- beets-minimal
- better-control
- buttermanager
- aurral
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- deface
- ebpf-usb
- esphome
- gam
- gearlever
- gerbolyze
- alpaca
- maestral
- knot-resolver-manager_6
- maestral-gui
- mailman-web (mailmanPackages.web)
- morphosis
- mov-cli
- newelle
- pantalaimon
- pantalaimon-headless
- pince
- odoo19
- open-webui
- python313Packages.beets
- python313Packages.beetcamp
- python313Packages.beets-audible
- python313Packages.beets-minimal
- python313Packages.beets-importreplace
- python313Packages.dnf-plugins-core
- python313Packages.maestral
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.maestral
- pywal16
- redlist
- rednotebook
- python313Packages.beets-ytimport
- python313Packages.beets-alternatives
- sla2pdf
- tarsnapper
- supergee
- tartube-yt-dlp
- tiddit
- tauon
- voicevox
- voicevox-engine
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- afew
- activitywatch
- aw-qt
- lxd-image-server
- sasview
- tartube
- typ2docx
- sbomnix

  :white_check_mark: 54 packages built:

- amd-debug-tools
- beets
- beets-minimal
- better-control
- buttermanager
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- ebpf-usb
- aurral
- esphome
- gam
- gearlever
- gerbolyze
- knot-resolver-manager_6
- maestral
- maestral-gui
- alpaca
- mailman-web (mailmanPackages.web)
- morphosis
- mov-cli
- esphome-device-builder
- newelle
- pantalaimon
- pantalaimon-headless
- pince
- odoo19
- python313Packages.beets
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.dnf-plugins-core
- python313Packages.beets-audible
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.maestral
- python314Packages.maestral
- pywal16
- redlist
- rednotebook
- python314Packages.beets-ytimport
- open-webui
- supergee
- tarsnapper
- tartube-yt-dlp
- sla2pdf
- tauon
- voicevox-engine
- voicevox
