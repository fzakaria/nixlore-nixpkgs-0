From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asn1tools: 0.167.0 -> 0.169.0
Date: Fri, 23 Oct 2026 00:39:19 +0000
Message-ID: <561315.c6354552445@nixpkgs.nixlore.dev>
In-Reply-To: <561315@nixpkgs.nixlore.dev>
References: <561315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561315#issuecomment-6354552445
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561315`
Commit: [`a0d8833594e4e656033d8c6c61cf6a5886a41d4e`](https://github.com/NixOS/nixpkgs/commit/a0d8833594e4e656033d8c6c61cf6a5886a41d4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0d8833594e4e656033d8c6c61cf6a5886a41d4e..pull/561315/head))
Merge: [`7f3934e016162549f73d5919b709743baa0b924c`](https://github.com/NixOS/nixpkgs/commit/7f3934e016162549f73d5919b709743baa0b924c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39874879098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15f4sgqw6hqfg10l550f2l5cxj31akf5-asn1editor-0.8.0 \
  /nix/store/aq3dgb6d76ik9ayz7abj5gmwa1g6f2rj-python3.13-asn1tools-0.169.0-dist \
  /nix/store/sjhmbvfyn21pm64rx1qk736a8pv2l5z2-python3.14-asn1tools-0.169.0 \
  /nix/store/2b4qs9hhwim6f7rm8qcsy47l6rmhkviy-python3.14-aardwolf-0.2.13 \
  /nix/store/z6qr0n29n5iz5679x4gzfm3gh0si2nfd-python3.13-web3-7.16.0 \
  /nix/store/63wrr6ii3g2iin3xw8yfrm4kglbcp83x-python3.14-aardwolf-0.2.13-dist \
  /nix/store/ssab0lhcagmns88n2b966qri32ni2g14-python3.13-web3-7.16.0-dist \
  /nix/store/5i520r4wdhjcnxnc09llii8apbgrxhn1-python3.14-slither-analyzer-0.11.6 \
  /nix/store/v21gsgr3xjspbmzc9lnq95q35dsnfscl-netexec-1.5.1 \
  /nix/store/7ayvpbdd6j5ibipy2rjgvvwcjb3gznqm-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/pk1yi3qf6wwx66z8bv2mz1lhd2r77r07-python3.14-web3-7.16.0 \
  /nix/store/shl3fqij20s8k7a4b9nbck5ny6g7vn0z-python3.14-eth-account-0.13.7 \
  /nix/store/adr3p01qpngyg5lww9aazc25am30a2ah-python3.13-aardwolf-0.2.13 \
  /nix/store/hkcj4fwr3rzp2d4l6dcz74kvm6qvg0m5-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/s1x6argysk3lqcpzp3b1vszn15c52pd9-python3.14-web3-7.16.0-dist \
  /nix/store/0nv169mljyp21gdnyxsva0fxxaj85k5a-asn1editor-0.8.0-dist \
  /nix/store/c5hwj5a612h3azp5b7l8lg4s79fkza0s-python3.13-slither-analyzer-0.11.6 \
  /nix/store/qyvhghmx9vjxi8lw34l59plk5xjnfaid-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/qs1hj2igfp1b3j61ll5zwp4q8xpxfqwh-python3.13-asn1tools-0.169.0 \
  /nix/store/xcnd5i2dip2fz5s0hsbbsi8hnrip48zr-python3.14-asn1tools-0.169.0-dist \
  /nix/store/hiswb8p3ybr8p0pbwqfk532lwd1kmsdc-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/piyzzfs1ppia29f9rfnsx7dmw451h5fj-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/kpi4vpidqqxhyjp28ciqjls9gm0kl8i6-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/w2vdvdy4i1s3bbk20i3zcmjifjf255h7-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/xabh8mk0cni71440n3rvn0mq92v1v33w-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/pvgwjkivadaf835l8k1vagca915y2ah8-python3.13-eth-keys-0.7.0 \
  /nix/store/0gxqajfnp7mwlyy9ra65ybia54ywlx5q-python3.14-eth-account-0.13.7-dist \
  /nix/store/ycrcghg2q9p4gqrc24srqxrbn1z2ibfm-python3.14-eth-keys-0.7.0 \
  /nix/store/1bddp1xb8w7pjr273ydrkafgwil4149v-python3.14-slither-analyzer-0.11.6 \
  /nix/store/zw666wn1ahv6c7j3jfmwm9v49vqixdm3-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/p2w9np444fwi68wpvi34l4clxih0q91g-python3.13-eth-account-0.13.7 \
  /nix/store/k22cdkbqs18gczd5bqrjvws73z0i7f15-python3.13-eth-keyfile-0.9.1 \
  /nix/store/8vjahmp0wqzg130dkivpgdblf89ab8lf-python3.14-eth-keys-0.7.0-dist \
  /nix/store/14xs6bazph1r9cbd497xb0vl94h4n1w4-netexec-1.5.1-dist \
  /nix/store/41ysjsxcj2ibxallna1x1swnr7qwswpw-python3.13-eth-keys-0.7.0-dist \
  /nix/store/15rsvj7i6dbak5kycff8vl4dkmrnd1ng-python3.13-aardwolf-0.2.13-dist \
  /nix/store/sgmc1jdi7gcsx7dbp7p9b8hypnqxs7fx-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/y2vm7w8xd6ky3iwljz1kg0m8m9p8qnym-python3.14-trezor-0.20.2 \
  /nix/store/j2f33m9zkchi4rliw0gvgh9m7454krnd-python3.14-eth-keyfile-0.9.1 \
  /nix/store/s07isja2qi7drq4zyyksaywhsv30jz07-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/ishv27d152wy86m7h2nzi39yfqf6a8zf-python3.13-eth-account-0.13.7-dist \
  /nix/store/7v82a2ic15k4zb18kw8yj1fvxqg39qhr-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/nk8gwi0c02sirmcgcr9fdvvb63jg1cyy-echidna-2.3.1 \
  /nix/store/k9y8g0i7cljz958rcdl910xpvs8arwv9-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/zk76qfs7j1axh42iakq1s0j52cgc6g7w-python3.14-trezor-0.20.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkrip135iclnn6gygw697sga4nsn1ang-asn1editor-0.8.0-dist \
  /nix/store/y2j2ziky2kg5l1z6bn4q5lg42zkj3yr2-python3.14-eth-keyfile-0.9.1 \
  /nix/store/akmh3yfgk0xcglkdmjc8qa229azbba69-python3.13-web3-7.16.0-dist \
  /nix/store/3h6yhvjj26s7agcl6sp3wr51jbgkj8dv-python3.14-aardwolf-0.2.13-dist \
  /nix/store/w7k2r0gv3l52lq36vh35rgnpcsjwf1yj-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/qwzp5y39hd707paba1lwzm82kq5q1gxy-python3.14-trezor-0.20.2-dist \
  /nix/store/mbw9mr5cvmm9is1nkp8r79h0d3s5y5xm-python3.13-aardwolf-0.2.13-dist \
  /nix/store/28v2x77x3cfzmfn6i3km6vlv8pxfddld-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/krvj1i9wfvf7n0fwxzjnrim37xh3cc5r-asn1editor-0.8.0 \
  /nix/store/7qv26znag4ybzhczjrcrzic5628ch79k-python3.14-eth-account-0.13.7-dist \
  /nix/store/j4la5z2zhscb5snlnl9df4z9w8baxdck-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/6vs617j8knah8gv56bdd2vfba2a9c4j7-python3.13-eth-account-0.13.7 \
  /nix/store/zw5cwim2y4hfvi3bwdyc1kl5a13p0zvh-python3.14-asn1tools-0.169.0-dist \
  /nix/store/30cvpzfchpsmqhjg9gn40hay5s5c4wy6-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/hvw3v6m4glyiyyxmmd3pkjp1336syz1q-python3.13-web3-7.16.0 \
  /nix/store/9q2m9qn54drcwnkrsaxqr7f3in4hyn34-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/b7bxlba4lwwv1lq2fxnghvgidfv94lhk-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/jrhk3jw2pqck2ijfd5kxadii7qm9vafb-python3.14-slither-analyzer-0.11.6 \
  /nix/store/gw3qgcp1yaqmvab17l3awnsx4mq27xma-python3.14-eth-keys-0.7.0 \
  /nix/store/54hx8vvm36x63b9a6lcm6n1lckzlrvcq-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/isar04zk736ckgnkfjc6czjnh44dfwpj-python3.14-web3-7.16.0 \
  /nix/store/w0nnqr74yx6yryk02rs5mvkhgy254daq-python3.14-web3-7.16.0-dist \
  /nix/store/4h8d21s1rg60qian779bjpmcyz2592yi-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/bw4pwbdzic2kd7xw0wwb0q8m3lx6anmb-python3.13-eth-keys-0.7.0-dist \
  /nix/store/wvw077775jdb2amw8gvwzvw16n2a40fg-python3.13-eth-keys-0.7.0 \
  /nix/store/pp1x48cdq62hxx50x9i4zzj69b0a9smr-python3.13-slither-analyzer-0.11.6 \
  /nix/store/1gq74w74gv3bpizniqp5cq66krrh6fyz-python3.14-trezor-0.20.2 \
  /nix/store/z11jnk795mdgjkciii34yg6l9babyi8h-python3.13-eth-account-0.13.7-dist \
  /nix/store/pv3svkpz7npa5m4zjf6ikxwl6d9ihzmj-python3.14-eth-keys-0.7.0-dist \
  /nix/store/hacwsdf9lb8j0h6shwqd3kdmc1mwar0y-python3.14-asn1tools-0.169.0 \
  /nix/store/x378bi8rw6ahp4fx0z0pyy0wn7laashh-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/fs4wil9pp23fy7nmiq3ri7xbhwv29fhg-python3.14-slither-analyzer-0.11.6 \
  /nix/store/gbmnj3fbmy4h6fxjgz5nv4kljiyhr7ji-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/xv62l2dznirz9awvmx1m23p23b12n0py-netexec-1.5.1 \
  /nix/store/2rig4hvzpdlh1c87dlgghc9pbwsc1k4z-python3.13-aardwolf-0.2.13 \
  /nix/store/rnmpn93kmh9psxiai147ws9is1mhvibb-netexec-1.5.1-dist \
  /nix/store/w2mp74pa40hvcgkbigaf7wa2336cdwsc-python3.13-eth-keyfile-0.9.1 \
  /nix/store/86ai4a0wrc1fs8qij44npdjqx0463qgz-python3.13-asn1tools-0.169.0 \
  /nix/store/n15l2yl0dqjg3961agsv2w0vlr07bkg3-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/0cy3x8xw5zxlbvaf0wdvxa9grp1fyh3g-python3.14-aardwolf-0.2.13 \
  /nix/store/j0y3q4884ylq5fblqp5ahviby3sfy2wz-python3.13-asn1tools-0.169.0-dist \
  /nix/store/1j37109xkgs8a6njc0sgkz55z4a9d5wl-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/d3620d88skf58nrc3xifd879f25d55c0-python3.14-eth-account-0.13.7 \
  /nix/store/kk09g4rhmvdqscj1pycan301c742ghqw-echidna-2.3.1 \
  /nix/store/n458cmldmv6z0mxizsa9c3if0h1jx83j-python3.14-eth-keyfile-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k88flm7n3bi3xa399b06yyl05lbl30nr-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/91qzpkwjm8akdcda4z8pnay2fzk7jxdi-python3.13-eth-account-0.13.7-dist \
  /nix/store/7xd7kf97cy6mdmx6p61ym4b13hl01hkr-echidna-2.3.1 \
  /nix/store/jq91mfwhs8mws4hsbvgmfpnnnvsbblwh-python3.14-eth-keyfile-0.9.1 \
  /nix/store/rr013ddap0hni3mb482pay44img3lw3s-python3.14-web3-7.16.0 \
  /nix/store/jyf920b1si185q28s24a1y590fh3nhm1-python3.13-web3-7.16.0-dist \
  /nix/store/w5rfv3mnilmxsx3as5jai6kpzkvh1axa-python3.14-eth-keys-0.7.0 \
  /nix/store/q0bszfskj8g69p0n8xgcnx1sq9x9sqhq-python3.13-eth-account-0.13.7 \
  /nix/store/cg21zsvcazi21jd0vpf7g3qzl3pfrhpd-python3.13-asn1tools-0.169.0 \
  /nix/store/vir433lrwl04683b1wxvs9adj2x0icq9-python3.14-aardwolf-0.2.13 \
  /nix/store/wadj6rqzv1fvsi3c0hr2fakabw3r9fxr-python3.14-trezor-0.20.2-dist \
  /nix/store/siykjsadp2ax1dxsgv5bkyllr3ak8473-asn1editor-0.8.0 \
  /nix/store/8g709cdscrswzsdzld8hw7sqvkfsnqvd-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/xqfnvd54xf1k441l46xj1z9s0p94g8w5-python3.14-slither-analyzer-0.11.6 \
  /nix/store/9dr1hzd0va9mkhryiag6zxdg0cacal2s-python3.14-asn1tools-0.169.0 \
  /nix/store/4qi1li3jz9ffr7v4268s5n6h4z0394dd-python3.14-eth-account-0.13.7-dist \
  /nix/store/nmgjkxc7ycgmq7y5dp5v94xklqd5ivxa-python3.14-eth-account-0.13.7 \
  /nix/store/y3jnng09gkpvg393xlf3fnmipi28ph6z-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/hig9fiq81zd1fkyhad26526v5myygckq-python3.14-web3-7.16.0-dist \
  /nix/store/dd7xqn2y2lchrbadzn9ya0fjmqhpdd33-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/72a0ib39961gqjw1zlfxajbf21h2in19-python3.13-eth-keyfile-0.9.1 \
  /nix/store/xmai58q4lwvmspl6m9ynljjqa31b3wn1-python3.13-eth-keys-0.7.0 \
  /nix/store/bmna0n53bjh0ynk4f6dpf9cj7yfyiqsf-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/zgmgxxqjnp1bg5j5m8ilh9dgpadqzigy-python3.13-aardwolf-0.2.13 \
  /nix/store/svakminxdc4fl1sy9c97x8jzvvi1zl35-python3.14-trezor-0.20.2 \
  /nix/store/mj0y6pinh4glxqv33wzv20ib0lxk3bgg-python3.14-slither-analyzer-0.11.6 \
  /nix/store/7liih7km1fsmx14lhd0kqlwi16hjj7lq-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/pp2psa6s3fpvlpkgl2y99mq9k6gn1dpk-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/wcywvfy8i0a8d2af7hci2gpis1w0na9r-python3.13-web3-7.16.0 \
  /nix/store/i883kl80zf4dgmzavbq27p70iah9m3m0-python3.14-asn1tools-0.169.0-dist \
  /nix/store/xyc9wlk75qvkqv4cnfvrm1y2m3iy39zp-python3.13-asn1tools-0.169.0-dist \
  /nix/store/p6a0ymlgzg05mvxp8vp1xdq7zknskbwp-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/5xhfb0h9dn3i4djvxyrshhl8waxbvvci-python3.14-aardwolf-0.2.13-dist \
  /nix/store/inyh225zr22bkd9pjqmxb2hx27z28ivj-python3.14-eth-keys-0.7.0-dist \
  /nix/store/l9kdjpw5i300gkdv1nm56fn7shdqzmhr-python3.13-eth-keys-0.7.0-dist \
  /nix/store/7v8s7l890pxpdvnbc5iw7jy161b96473-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/jy4j2cvf351a2xas6yp9j9w9g4ishc06-python3.13-aardwolf-0.2.13-dist \
  /nix/store/p0ws6g76d9swlnaj64cm2nbb5hywk5px-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/h4pwmn0ks92z55azy9yhpdgknpw8jbq4-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/2fg55lffyyg0nni97cl4jmzkgxbsx8ak-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/34973fgldv1hd45b16nhlx1k9b0l10f8-asn1editor-0.8.0-dist \
  /nix/store/91rwfss01dahr81sqkc6856v8v64scz1-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/92hwvz2khrggizfycjaln12w5smi8bv0-python3.13-slither-analyzer-0.11.6
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 3 packages failed to build:

- btcli
- python313Packages.bittensor
- python314Packages.bittensor

  :white_check_mark: 23 packages built:

- echidna
- asn1editor
- netexec
- python313Packages.aardwolf
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.asn1tools
- python313Packages.eth-tester
- python313Packages.slither-analyzer
- python313Packages.web3
- python313Packages.py-evm
- python314Packages.asn1tools
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.py-evm
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python314Packages.aardwolf
- trezorctl

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 3 packages failed to build:

- btcli
- python313Packages.bittensor
- python314Packages.bittensor

  :white_check_mark: 23 packages built:

- echidna
- netexec
- python313Packages.asn1tools
- asn1editor
- python313Packages.aardwolf
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.eth-tester
- python313Packages.py-evm
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python313Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.py-evm
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python314Packages.eth-account
- trezorctl

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- btcli
- python313Packages.bittensor
- python314Packages.bittensor

  :white_check_mark: 22 packages built:

- asn1editor
- echidna
- python313Packages.aardwolf
- python313Packages.asn1tools
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.eth-tester
- python313Packages.py-evm
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.py-evm
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- trezorctl
