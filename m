From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ufolib2: 0.18.1 -> 0.19.1
Date: Tue, 20 Oct 2026 09:10:29 +0000
Message-ID: <574440.c6287539619@nixpkgs.nixlore.dev>
In-Reply-To: <574440@nixpkgs.nixlore.dev>
References: <574440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574440#issuecomment-6287539619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574440`
Commit: [`f763bd14a0329d2c27428c28017512cc1e25ffb5`](https://github.com/NixOS/nixpkgs/commit/f763bd14a0329d2c27428c28017512cc1e25ffb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f763bd14a0329d2c27428c28017512cc1e25ffb5..pull/574440/head))
Merge: [`6a8329bfec88965b68959178eaed58397da462dc`](https://github.com/NixOS/nixpkgs/commit/6a8329bfec88965b68959178eaed58397da462dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39379187744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixjd7f12z8mx2fn2wvdhxvnkzw3g5517-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/hnfm1bbwkhr4x5sc6nm7wf0iykzn0pf6-python3.14-gftools-0.10.4-dist \
  /nix/store/5az08cjj9ri8ya4ap9wsa1q5ni7p691c-martian-mono-1.1.0-webfont \
  /nix/store/l1hmw5y5w1mybm60rf2l8n0qkcq3h3fh-python3.14-fontbakery-1.1.0 \
  /nix/store/7qaakpran8k7svnv961dlwvnyd6fp7hz-python3.13-glyphsets-1.1.3-dist \
  /nix/store/qnqy2h0nq256hxilrz3p55a3x1fx5jrs-python3.13-collidoscope-0.6.5 \
  /nix/store/mi9jz0csdl4n8v63bqqh2cl7lffdk4pr-python3.14-glyphtools-0.8.0 \
  /nix/store/lib5s27l3nyfkzqzvyppzqi316zck06r-python3.13-statmake-2.0.1-dist \
  /nix/store/wj4s4mrzfysqqlx60hm0wmfs9igp5cqj-python3.14-vttlib-0.12.1 \
  /nix/store/8v9rj4a1qyszmxkcm1ba8w12ya6j4l89-python3.14-vttlib-0.12.1-dist \
  /nix/store/qm2fdq503xqk3rs935mrfamlh6fwx8i0-python3.14-statmake-2.0.1 \
  /nix/store/4yfbh1l0s5vqfx1iiyldq7cha5pdd4aa-python3.13-collidoscope-0.6.5-dist \
  /nix/store/8qz5g0lap0y15g7cprdg04xqxdvvsqz0-python3.14-ufomerge-1.9.8-dist \
  /nix/store/0wch8hw7rmz1sajdmrvvpp8dwf52bjiz-python3.13-glyphslib-6.16.1-dist \
  /nix/store/brmnapbhxkazz3a2x92z8db1a7mgg16r-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/9sn9g4sgha2fvqdx1678f46c2m2ds3kv-python3.13-vttlib-0.12.1 \
  /nix/store/lranzc1zazsw09gwamhp83y5s4x3gazk-python3.13-glyphtools-0.8.0-dist \
  /nix/store/3lr02xmx15kf5ls7ci2sxlvw8hf9qys5-python3.13-ufolib2-0.19.1 \
  /nix/store/fp0m4w6qbckwx7x5wdhbjgsdp2nyrphv-openmoji-17.0.0 \
  /nix/store/7wfzkqwnqd718mpd1p5ai7l38zqf0c6w-python3.14-babelfont-3.1.3-dist \
  /nix/store/c5l8d1wby0izansy59xh6ijpynz0sy11-python3.14-ufolib2-0.19.1-dist \
  /nix/store/1i20bkw3jikg2wgwhn476647n8hgjrr4-martian-mono-1.1.0 \
  /nix/store/82lqvmwfykfxwwazpkfdm1fnkvhjpkk2-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/5j9fcs8lxl7c9yfd5qvxlmvxdipwnwdx-python3.14-ufo2ft-3.9.1-dist \
  /nix/store/bk4hwsf1vphkijjci5bbvvyc2iak7kba-python3.14-glyphslib-6.16.1-dist \
  /nix/store/kibzh727nyyc8daynlkg7l5qdv4g3vk2-python3.13-ufomerge-1.9.8 \
  /nix/store/7d4xvqw033xz1j43k5yp5wh99vldlcgf-python3.13-ufo2ft-3.9.1-dist \
  /nix/store/md7lwgwsh4bkrkddmmdkh0kjcncc4r12-pixel-code-2.2 \
  /nix/store/1hdc8cangi0hlxp76csb84n1vnnip7n3-python3.13-nanoemoji-0.16.0 \
  /nix/store/f8ha3pp09l9dknqavb96h22ply1s1xr5-python3.13-ufo2ft-3.9.1 \
  /nix/store/kxc2iyk501gh6r2d9fhlxckd771aiwjp-python3.14-vfblib-0.11.7-dist \
  /nix/store/k77ahp0fq4x14ngpb2vzqh9vqpb3lilf-python3.13-glyphtools-0.8.0 \
  /nix/store/isgkqlhc8mdi375ajbv5v5rwvd8ilsfp-python3.13-fontbakery-1.1.0-dist \
  /nix/store/0r4jdslna4nnnqxjq86mc2hk8w26v91v-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/fa395k4jfbg2z1zip87lc70hw2b79d2f-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/0krawj99krdmi9xcz82qf5bnqfkp4q3a-python3.13-ufomerge-1.9.8-dist \
  /nix/store/6bhxh9xxwma74952ha1b484z30k7y23z-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/gylvzc4785fs3ndf23qya5fc15v907h0-python3.13-diffenator2-0.5.0-dist \
  /nix/store/ydi9h15ylgq8k2h126nykng55bx5wigv-jetbrains-mono-2.304-webfont \
  /nix/store/b4g9j3rif74aygygsv7idgs8rnr9lsfp-python3.13-ufolib2-0.19.1-dist \
  /nix/store/wi6nn6jwznnpa52zdx5r67xs8xzm84mw-python3.13-babelfont-3.1.3 \
  /nix/store/4brdb3p7iv7jppn4pa2fkxkz4j4h47mw-cantarell-fonts-0.311 \
  /nix/store/rlf74a9nzc1if5s4ff8900jvpmm69fxb-python3.14-ufo2ft-3.9.1 \
  /nix/store/wfc6f553h2mnxz1569zm811y73m6r3y4-python3.13-glyphslib-6.16.1 \
  /nix/store/pcd54fwjkpk83k7qmd2w5gas8n8h633l-python3.13-statmake-2.0.1 \
  /nix/store/yi7bhkyz50njnw5kikbpsklrswjg4f3l-smc-manjari-2.200 \
  /nix/store/2f6lv32knr8phshbzy8ggxjwf2n2ylal-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/r9as2gmmlqw1w8av5aymlgiirw6xz0vy-python3.13-vttlib-0.12.1-dist \
  /nix/store/7k2lkab8vfp61vmkdrhzxzi5d5f9i9h8-python3.14-glyphsets-1.1.3 \
  /nix/store/69zvcnp2c8l4qzspyqvdr11d237dqyxf-python3.14-fontmake-3.12.2-dist \
  /nix/store/qy55ai2imzrjc3x6j2xvp10j93qbhx33-python3.14-vfblib-0.11.7 \
  /nix/store/1nwsd01h6xwgb5jpf2bvm74j2m9pdb7f-python3.14-ufomerge-1.9.8 \
  /nix/store/978cln8x52rhc19dq9ahibaq68z58zy5-chilanka-1.7 \
  /nix/store/673gmc4ba1wlkarqkbf19z0mcif1yi0w-python3.13-babelfont-3.1.3-dist \
  /nix/store/pl45dc1ccjkkffc91rslwh76bz5kbay1-pixel-code-2.2-webfont \
  /nix/store/mkzzff90jxq7pcc9hbq4nnkn9np5n1v8-python3.14-babelfont-3.1.3 \
  /nix/store/ji1xq51pqrjavyppdbdldn5z02i1iym9-python3.14-glyphtools-0.8.0-dist \
  /nix/store/bhn31j9x02yvj18f3nkklyw38vr0k0cx-python3.13-fontmake-3.12.2 \
  /nix/store/22l71lrkpsha7hakk56rlzraqgn1z5ci-python3.14-ufolib2-0.19.1 \
  /nix/store/lg325jbz3sx0y096dpz38x56zxwx8c5g-python3.14-foundrytools-0.1.6-dist \
  /nix/store/8y4sxv4k3qdkhcw5m6pdld3zxr7p7hb7-python3.14-collidoscope-0.6.5-dist \
  /nix/store/36r9fpn7jmfqsqwmvzqqzy9pjv5jnal3-python3.14-gftools-0.10.4 \
  /nix/store/77nzk7yknz7aprdi5ph3lrcb7vwr69mz-python3.13-vfblib-0.11.7-dist \
  /nix/store/jarc685rlk9lrkhp6fz6720lfvkar7rb-python3.14-gftools-0.10.4 \
  /nix/store/dyqapncacsz0vkjqjrh5jz12p0gjq1c4-python3.14-collidoscope-0.6.5 \
  /nix/store/asx0xryr75pxj16c2wp6ap97pqkzkl57-python3.13-foundrytools-0.1.6 \
  /nix/store/9530pi4z8ck58l0n7i53rj54zs0i8rij-python3.14-diffenator2-0.5.0 \
  /nix/store/vybdpx7rrrf87470yrsp0macxg56zcl6-python3.13-gftools-0.10.4-dist \
  /nix/store/hfd6kaa4hnsj9b13vpdlfg1w21zzw666-python3.14-foundrytools-0.1.6 \
  /nix/store/cwiw5zv72rnlmynprr835j226l8fyc3c-python3.14-glyphsets-1.1.3-dist \
  /nix/store/grs8g3bvi852pk36yr3j3m2d92kwsfn3-python3.13-fontmake-3.12.2-dist \
  /nix/store/ch0qdnzmg3m88x4ayvj8rxfr9vqra809-python3.14-gftools-0.10.4-dist \
  /nix/store/kk46y3gwxik6ml32xf0sjm87sldiz0sh-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/9y67dkk95vj4v6qyffka38bf77vpn06r-python3.13-diffenator2-0.5.0 \
  /nix/store/ii9haygvdjx3y87hy3a2y53inpra5f4r-python3.14-fontbakery-1.1.0 \
  /nix/store/ibfqz1455qilhbzzfi356n4ym8v9d579-python3.13-vfblib-0.11.7 \
  /nix/store/xiw2pprzx9fna9g7s5ngnbacbn55si65-python3.13-glyphsets-1.1.3 \
  /nix/store/96ff9ijgcvpvakinwhc5gqi8yyvaq48d-python3.14-nanoemoji-0.16.0 \
  /nix/store/ac3sdkbh98sh5j7fwj9kkfmvs6lpgmrh-python3.13-gftools-0.10.4 \
  /nix/store/9n38imiww109ffm4dskrllx7sjf8w6lm-jetbrains-mono-2.304 \
  /nix/store/1zwf9kvcfg5y0kw5hjrnbwg9lbp2dapr-openmoji-17.0.0 \
  /nix/store/jmjjc7bsx3avas54l8hv67jzlsv9dlp9-python3.14-fontbakery-1.1.0-dist \
  /nix/store/4pr19p5620fd2jazadh71dk4x23qrcgb-python3.13-fontbakery-1.1.0 \
  /nix/store/v164ak527cf75ibcrvnz645h8s07039y-python3.14-glyphslib-6.16.1 \
  /nix/store/arjcs0nm0rg488sgfzkhn7dmvvrb7hs2-python3.13-foundrytools-0.1.6-dist \
  /nix/store/x19p7w7angzdrf84ld2r3gpb8nwxcid4-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/myq4ckk5v7dh8zzk6vg0m5lbj9l3793h-python3.14-fontbakery-1.1.0-dist \
  /nix/store/5047d4jaqzk965479ii7472mi52ms60r-python3.14-diffenator2-0.5.0-dist \
  /nix/store/96rn2kq0pjbx3bbqs8y7milzzyaasca7-python3.14-fontmake-3.12.2 \
  /nix/store/j2mvqbkg9rw0ggk7w9181zrcrzyn96d4-python3.14-statmake-2.0.1-dist \
  /nix/store/4d3d1f7kbnlhb35f97dg7ywqvbcfvr76-python3.14-nanoemoji-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5yvvfn2mc2wwf8p374ayqlai08phpn7-python3.13-glyphsets-1.1.3-dist \
  /nix/store/xvqb6c5q4x6x2fwcrx599iz6wip2dcgg-python3.13-statmake-2.0.1-dist \
  /nix/store/xvnl71vm5kl7yg2xlma6vd926l028i31-python3.14-glyphsets-1.1.3 \
  /nix/store/5f3ykvaharppk7sbmigznd5pxzb75sqr-python3.13-glyphslib-6.16.1-dist \
  /nix/store/xrzcb8lzscbfwl533a6swrf8vpwxdb1c-jetbrains-mono-2.304-webfont \
  /nix/store/zzw9d35qjsr2c2b3jbar90micxpv31ys-python3.14-ufomerge-1.9.8-dist \
  /nix/store/n908n7ayhk7l53klvn2qbghl1i0923c7-python3.13-nanoemoji-0.16.0 \
  /nix/store/lzpzs0fbrd3hsij0iwbwdghv50khyvyw-python3.14-glyphsets-1.1.3-dist \
  /nix/store/f6qdyakrs62f6q8zzx85hxjcy10n37yj-python3.13-fontbakery-1.1.0 \
  /nix/store/6dn3213dcnc38q2pdfaikzciaydrz8q8-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/llp5kzik4gj9nxxm3pf0xz1hs67xh9dd-python3.13-babelfont-3.1.3-dist \
  /nix/store/0dja5npr3qrxx15pk14rnilbznwwxf7q-python3.14-glyphslib-6.16.1 \
  /nix/store/kwz3g9kmn488n12his8ic76g8i6ix5f6-python3.14-babelfont-3.1.3 \
  /nix/store/8wxmy2yx136f32hjjr2rqp6l9cz6a1yl-python3.14-fontmake-3.12.2-dist \
  /nix/store/fhy6889mbdjs1wwng95banasmqlm5md1-python3.14-gftools-0.10.4 \
  /nix/store/n45c6x6gmqi200hk9q8v423flya5wsjk-cantarell-fonts-0.311 \
  /nix/store/4jbpf5j7sk6kagiz9lqbcq95zrqhwfb1-python3.14-nanoemoji-0.16.0 \
  /nix/store/4di3m98w8klm5x11zy8xlfszcyxfbwk4-python3.14-glyphslib-6.16.1-dist \
  /nix/store/05impm24ha7a5qsh4vpr556xfl0kc6r9-python3.14-gftools-0.10.4-dist \
  /nix/store/3jqy49ryg65zw1nprxnx6ickjjcfcfgk-python3.14-fontbakery-1.1.0-dist \
  /nix/store/ljlg4p3zprac4vnhf3dabzbyjyi3pn7v-python3.13-glyphslib-6.16.1 \
  /nix/store/2w9902sc4vqqfcjz81qj4dgd3k0gm1x2-python3.13-fontmake-3.12.2-dist \
  /nix/store/4js88vvs5csvpyljc3rdwkj8iyjjkh0n-python3.13-fontmake-3.12.2 \
  /nix/store/wfnfpccsimhh4jnaknmkq0csd21wl1mb-python3.13-ufomerge-1.9.8-dist \
  /nix/store/0jghd5rcfb8nw4s47jsskjw22qwlx7n5-python3.14-fontbakery-1.1.0-dist \
  /nix/store/yf5jq2dg5syawlvx86lvm6799l3qdsvy-python3.13-glyphtools-0.8.0 \
  /nix/store/0b7rsrb8m2nnhqw3hnndq1p54gql1qw8-python3.13-vttlib-0.12.1-dist \
  /nix/store/dsrm7r31vc6f1dpg20a426inir07r7hy-python3.14-ufomerge-1.9.8 \
  /nix/store/v442f7hccdcsy0f66njpakk1vyv7z854-python3.14-statmake-2.0.1 \
  /nix/store/fb5jyg9qa7h3n8670xsfk7jz3pjs0vbm-python3.14-foundrytools-0.1.6-dist \
  /nix/store/x8f8c0mrbdzlg78szs22b2z3k6l6jfla-python3.14-fontmake-3.12.2 \
  /nix/store/w4q7c8i51ywllshgd0ghvd7radr6ly38-openmoji-17.0.0 \
  /nix/store/0i58l6wy03m0k92jmjxssmjf355gvgwd-python3.14-babelfont-3.1.3-dist \
  /nix/store/dhii3bqj91c2wwr5sqwk97p8rq5had7a-python3.13-statmake-2.0.1 \
  /nix/store/6pm0n8m2c8ijwf1z1jj9whfk5x6b5bb0-python3.13-ufolib2-0.19.1-dist \
  /nix/store/2rf6spcpl52xs4lfkqnqx34fq27qdaj5-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/6nqia7a7ylxl5k3sap1awwqig5z7v0qh-python3.14-vttlib-0.12.1-dist \
  /nix/store/7jfjxiiwrkpka59kxwfxmqasjva201bc-python3.14-collidoscope-0.6.5 \
  /nix/store/a9b50jhhg76b5na2grph15is1lshclnn-python3.14-foundrytools-0.1.6 \
  /nix/store/3sa2bq4p7il5qn7fqs8gdpmr2ajrkirv-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/wxi43kvrrp3hbplzazfsqfpgd2f23wcz-python3.14-gftools-0.10.4-dist \
  /nix/store/lw4xc13d3mwirc5yk4qj29nil3gmf4rl-martian-mono-1.1.0-webfont \
  /nix/store/7s1m810h5svhhb7bbj6ic6353vr4wdk7-python3.13-ufo2ft-3.9.1-dist \
  /nix/store/9pn9pmrwjyf0yr8xk6gnn8gpyp67c09j-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/nxm7668g3x2d97j4krv3jnffy9abf0vg-python3.13-gftools-0.10.4 \
  /nix/store/wcpkr0s7k27n6bsaw9kh97fhissc4amr-python3.13-foundrytools-0.1.6-dist \
  /nix/store/qr2mc22y0ai8cgcj4zpdlsddzm3vhk5c-python3.13-vttlib-0.12.1 \
  /nix/store/nr4cfxszw1qf57b1j497bfdyar0vjfjx-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/ykqz1py1fgqb0xqzf019w8q99scz85hk-openmoji-17.0.0 \
  /nix/store/s4myx13nz65pkg4mv0lzdbyww5fg9i3j-python3.14-collidoscope-0.6.5-dist \
  /nix/store/nilla1zvnbl3c193d6vxc7d3aa9kv22h-python3.14-ufolib2-0.19.1-dist \
  /nix/store/6j0mc3a6qqlyf39wwbvxm9r452k0rm65-python3.14-statmake-2.0.1-dist \
  /nix/store/1s7l54gys25sxl3dxcpzxbhcwgadryms-python3.13-babelfont-3.1.3 \
  /nix/store/8cj7g1xak0j5c6vihy4gadqzm7ph12ds-pixel-code-2.2 \
  /nix/store/qy9bwldn91p9zk9rs7zk0cixl9h7v2xr-python3.14-vfblib-0.11.7 \
  /nix/store/wzrz4fgawws7ayqj66g4b9dx2xza0pyv-smc-manjari-2.200 \
  /nix/store/9wivyx9hhkbj6yiyhdwj00fkpx95x280-python3.13-foundrytools-0.1.6 \
  /nix/store/071j1k9l09rrzdaj8q37982fp5nkc5bf-python3.14-ufo2ft-3.9.1 \
  /nix/store/m70yx8qczjabc5b2b6sa1nrgx27c173d-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/qs9cp9can6ic44q55ypa9x5aj2ibgd8p-python3.13-glyphtools-0.8.0-dist \
  /nix/store/d66rk8023xxcxgr41azaqaljbvzydll6-python3.14-fontbakery-1.1.0 \
  /nix/store/7ql69nvamjs1chw8cpj2xggr5h1jlscw-python3.13-fontbakery-1.1.0-dist \
  /nix/store/y5hjmzic6hy5y8nr8mcjka1gvgiqi6fc-python3.13-vfblib-0.11.7 \
  /nix/store/1lnwgydm8d10lidx3riyhs76bhlf7942-python3.14-diffenator2-0.5.0 \
  /nix/store/31d41nspj067pf1kkfxcfvxbqm0lr6zv-python3.14-diffenator2-0.5.0-dist \
  /nix/store/r0zilvrrl8gdyg7hhldbwv8gn7wjg5g2-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/n701yy71bpy8aq56v4lhhixslyrj3zbz-python3.13-ufomerge-1.9.8 \
  /nix/store/alxlq4xi98k25s6zw4m4iihvhg8bgbv5-python3.14-glyphtools-0.8.0-dist \
  /nix/store/rl0k5x45zzjj2287d8s5fkw894aa57ha-python3.13-diffenator2-0.5.0 \
  /nix/store/5jgisms49x2l0kb1wzmq4hzv7zh3c8cg-python3.13-vfblib-0.11.7-dist \
  /nix/store/snsbg5f4a1wyx2ihxfv7bf4rvfy70vqr-python3.13-collidoscope-0.6.5-dist \
  /nix/store/dzgsnmddg1q6x1hj1wqp9wd7v168cbpn-python3.13-ufo2ft-3.9.1 \
  /nix/store/fbky4c1fm9y7az7f6m1lf451s6qrb9nw-python3.14-ufo2ft-3.9.1-dist \
  /nix/store/mf5f48w3ldqrhljfxf8cq9d1zg1dxj6s-python3.14-vfblib-0.11.7-dist \
  /nix/store/w409xqlqza0ngh526myn6d6vq55nri56-python3.13-diffenator2-0.5.0-dist \
  /nix/store/yyldzi9xpgqqr2g8gy0ys3r9gq4d8rpx-python3.13-collidoscope-0.6.5 \
  /nix/store/6w6wni9nq95l69vibk91hm4s58459mb3-martian-mono-1.1.0 \
  /nix/store/mrzg0m8p4by1pmryzwrmlh9rfhyzj3cv-python3.14-gftools-0.10.4 \
  /nix/store/1d7jxwlv95a09gfyr26ib0wp53w4bz2y-python3.14-nanoemoji-0.16.0 \
  /nix/store/ib6k5z2xyzi410bpr736almabf2lhm7i-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/p75kjh965kp37j2zybd6qc1591g97iqj-python3.13-ufolib2-0.19.1 \
  /nix/store/gwm2inyk76cmkdhbx7qxpi1kyhazk0i6-chilanka-1.7 \
  /nix/store/8ff8nsd8lpnha51gnw6rh49qzy10w2ax-python3.14-glyphtools-0.8.0 \
  /nix/store/9gn47f61j1jp70b27c3kvxv1m3jqvcbl-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/d4dm0wp5qnmpv00kdsw76890pj2xvqa9-jetbrains-mono-2.304 \
  /nix/store/jw5nwiamp2l672zqhp4f09zhjrxan8x3-python3.14-ufolib2-0.19.1 \
  /nix/store/4h6ydlm26w8d8yjwl4zasmqxwglpmj37-python3.14-fontbakery-1.1.0 \
  /nix/store/ca512y1dp0gkl0zw11ri30yx0vyb9ndj-python3.14-vttlib-0.12.1 \
  /nix/store/8xmc2jw52qga2myhb6s8aw2ds0l0zbk3-pixel-code-2.2-webfont \
  /nix/store/a97i86p5333aby2wnrx9xmhrap1y1j3s-python3.13-glyphsets-1.1.3 \
  /nix/store/km011rc08n288pyki27gwnwps7r040lz-python3.13-gftools-0.10.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dcn4sqik0cccprsf2nq6pnqikfh3rp8y-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/j6qsj9i5jv1bprfkvpj896ngdmx3ghn0-python3.13-diffenator2-0.5.0-dist \
  /nix/store/jjv21csaf1v8zarqpijcr1aqsdsmpf59-python3.13-collidoscope-0.6.5 \
  /nix/store/mxyn3sdys17r3zms28qlzzmyf3c2yslv-pixel-code-2.2 \
  /nix/store/myraxabb5pd2l7qvipc8n2zjni2rclp3-python3.14-gftools-0.10.4-dist \
  /nix/store/q5w2x3wg9w31jj817kl2b4ymfxxklmk9-martian-mono-1.1.0 \
  /nix/store/yyp80npppnj73hxa4lnjk2g898j24rwg-python3.13-vfblib-0.11.7 \
  /nix/store/iayl9v7184h653sygc3z82grgs8zrq8r-python3.14-ufomerge-1.9.8 \
  /nix/store/nlzsd3x0fzviv1nzf10y7507hj8a91w5-python3.14-babelfont-3.1.3 \
  /nix/store/h31b01wmc10vzfsws1mwk0cnlpvzvcj4-python3.14-glyphtools-0.8.0-dist \
  /nix/store/x5srpnzdkqkidcfp9ywjv0p84lk6afpv-python3.14-vfblib-0.11.7 \
  /nix/store/w364fbg0xmkflrzg3q6vz416idqzqwqd-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/zl7lhvx27hvn8npi9ygn1iyyngzaad3s-python3.14-ufolib2-0.19.1 \
  /nix/store/0k1nvgjg7vj59q90lvz3b8s0llkahb3p-python3.14-fontbakery-1.1.0-dist \
  /nix/store/4giqxr8c6cjp269nh20kxrwlbkvi2i9g-python3.13-diffenator2-0.5.0 \
  /nix/store/aakab77jhmdmc4vkfgfqwvi5dz1xmq54-python3.14-ufomerge-1.9.8-dist \
  /nix/store/l4lmnl4za6r2jm30g49r4havffc6zxk8-python3.14-vttlib-0.12.1-dist \
  /nix/store/kzzfz2sc2ykfvfwqjvsjdqrk6c18w794-python3.13-ufomerge-1.9.8-dist \
  /nix/store/6yk86zph6yg5ajnvy0dqzw57cxq41scj-python3.13-fontbakery-1.1.0 \
  /nix/store/bx1lv3ph3306jvvqvd0p7dayapfy0s71-python3.13-vttlib-0.12.1-dist \
  /nix/store/sc733zp86kafz0rjz8bxazmdsar5xc74-python3.14-diffenator2-0.5.0 \
  /nix/store/4kwsg9ic6rhpbbc3lz7j6rvg1wglr7fq-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/mqjcxcfn3h30qk2bpbrm2mpxpb33hj9j-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/k91mwr08xagagg2prv6xda44f2haxv4p-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/mgx3qzpkr0bdim98zsrynixddjp7x85c-python3.14-fontmake-3.12.2 \
  /nix/store/i8jls6075q3ydmks9p51adlkdd3ia4j3-python3.14-statmake-2.0.1 \
  /nix/store/rbf5xf3h6d7gi268inw16f8b1gvsvpsx-python3.13-babelfont-3.1.3 \
  /nix/store/gd0r8xshbx8i8z1bdxnmsm85cilxmm3b-python3.14-glyphtools-0.8.0 \
  /nix/store/yn6k64ha96zc1k1x9342fc3bsawpjxgv-jetbrains-mono-2.304-webfont \
  /nix/store/7xr758b1f0r73pksqy3zczpnz1xyix0v-python3.14-diffenator2-0.5.0-dist \
  /nix/store/cf4as32ifsnz81y4jxxkbfr0p7c1yvmb-openmoji-17.0.0 \
  /nix/store/6gamxj7v7zdszdyw237i5l41304pdcv0-python3.14-foundrytools-0.1.6 \
  /nix/store/wqvbmcbzgdzaqllwq23pscb1qvnlak2j-python3.14-babelfont-3.1.3-dist \
  /nix/store/f79vz2i6slxhdd2848v049k6wxhgc6vv-python3.13-babelfont-3.1.3-dist \
  /nix/store/ic3n6g99c4b3hh0gwhcpgj7qk8ccfjqc-python3.13-ufolib2-0.19.1 \
  /nix/store/5w1p2445n711b3lxdh5f61y89pc5g4dd-openmoji-17.0.0 \
  /nix/store/nb91q93j6z9pfb5kcvgi8lqasnz70ps2-python3.13-ufolib2-0.19.1-dist \
  /nix/store/0iyij4hlwds8sbvi52nsal3ww3vgrdnq-chilanka-1.7 \
  /nix/store/21l6c38zwx1b7a96mi8m6m9fgpz9c77r-python3.14-glyphslib-6.16.1-dist \
  /nix/store/jkz303n3w3kvn6p0ba6h51ms4r47ffls-python3.14-collidoscope-0.6.5-dist \
  /nix/store/y2a873rx60zikfl79gn7c7jg3yavj8bf-python3.13-vttlib-0.12.1 \
  /nix/store/2dr4qvfhchirwa8221snrrwb0v1ns24b-pixel-code-2.2-webfont \
  /nix/store/h9blrbcm47mrsdnng31w34rzvdvb8khm-python3.13-statmake-2.0.1-dist \
  /nix/store/y4ymm1giazdp1mhi40bxxy9jv2d4xfd8-python3.14-statmake-2.0.1-dist \
  /nix/store/jiff91nk39gs494ngfqpgwkq3rwvik6p-python3.14-gftools-0.10.4 \
  /nix/store/1ysxhx0glfrrjwbrh9xbq40f5rymh922-python3.13-ufomerge-1.9.8 \
  /nix/store/p3grnr8iv27n4r7q8kmj944mjydrrgq3-python3.13-glyphsets-1.1.3 \
  /nix/store/r1ac1awgmdrfk1pc7v77dh1y0l5h2gcn-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/qpqnv3wd0v5msv82d4y85s39ij1aip62-python3.13-ufo2ft-3.9.1 \
  /nix/store/nc0804w7l51lwgr38gxv6p8qbww3s1m1-python3.14-gftools-0.10.4 \
  /nix/store/9k86zym37zwgajx535p5fxh3vyypc7m4-python3.13-glyphslib-6.16.1-dist \
  /nix/store/26i6wnp5v8wfl6j83y7amha88pzsc03b-cantarell-fonts-0.311 \
  /nix/store/bkdzb9hm9g79hrid2p8xnpwjy1kfwv44-python3.14-vttlib-0.12.1 \
  /nix/store/vnzdhmhx5kjvnxwrrk3axigvrbckqs6y-python3.14-ufo2ft-3.9.1-dist \
  /nix/store/8q8gpvwyfnf1whkm4rg1lxk6pnb26g4d-python3.13-foundrytools-0.1.6 \
  /nix/store/jwz9hsii37a9v6hmj3idg10xfic1hhg6-python3.14-nanoemoji-0.16.0 \
  /nix/store/csm1v7dgqnafzq6hq38q39dfwkphh6lp-python3.14-vfblib-0.11.7-dist \
  /nix/store/9aa6vn5g2q46dygyvmx3cpindpckryx6-python3.14-fontbakery-1.1.0-dist \
  /nix/store/4cd1rjpy4skmhxjlcxvm81zm70j446k6-python3.14-ufo2ft-3.9.1 \
  /nix/store/s7sgldacyavjcgv1mycxzcvqa77vz251-python3.13-glyphslib-6.16.1 \
  /nix/store/vvjbybf47sznm37yn7yr1bkdr18xg7yn-python3.13-foundrytools-0.1.6-dist \
  /nix/store/1c0jndsq4z4gamypyh54wc2f35frkk2m-python3.14-ufolib2-0.19.1-dist \
  /nix/store/hs9gvz8nqyp1a062zsghbplmxjhq52c7-python3.14-fontbakery-1.1.0 \
  /nix/store/cwwx6n6pfanfyivb0bh03764iac62y6s-smc-manjari-2.200 \
  /nix/store/n5b4nja15r1npbvmmbawacbxa6l3w9nx-python3.14-glyphslib-6.16.1 \
  /nix/store/iazkkwdf2pkq9nq8c1ch5fcb249iydb2-martian-mono-1.1.0-webfont \
  /nix/store/yjdvkihb69sxd3wmx71l3bdgm6zjizk4-python3.14-foundrytools-0.1.6-dist \
  /nix/store/hj68830vykr33gnfpfvr5fjh87lsb34g-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/w07914qclsf0m2mndf5sl6q6yv7zgvcr-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/xig8m1j922m37ji95z82j2xcc9qva5kg-python3.14-glyphsets-1.1.3-dist \
  /nix/store/s54xxi12i83x40ycq0rccs8s6c6amxc4-python3.13-gftools-0.10.4 \
  /nix/store/b5mq6c5r1pv3l1mhgfym4wcljzih8laj-python3.14-collidoscope-0.6.5 \
  /nix/store/x3lrhd51yr1bpbgd75mc1ismmry38mld-python3.13-vfblib-0.11.7-dist \
  /nix/store/i602sp601vizv66vl71xrx18h2l3q3dk-python3.13-nanoemoji-0.16.0 \
  /nix/store/zdcyw8skhckfcmp6h4fmpm94xrgjd5ff-python3.13-glyphsets-1.1.3-dist \
  /nix/store/cq806y3rl1m49vxhyxxpxg94ybdc4y2s-jetbrains-mono-2.304 \
  /nix/store/pam4j8h4g7zibj95xck4l9siidb95vb8-python3.13-ufo2ft-3.9.1-dist \
  /nix/store/2nw4rszdlq22i14fidlr9ar17maychvy-python3.13-gftools-0.10.4-dist \
  /nix/store/gzq7af3k99v7bx4a4v8ijz3a5lh0dn9m-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/hvygzgkmw8b9v2yj91f8p9sg3gf3swdl-python3.14-fontmake-3.12.2-dist \
  /nix/store/2jpywxlawflsfxchwfwbrz3kbd9jbvix-python3.13-fontmake-3.12.2-dist \
  /nix/store/hfhi82kkxg7ivalvbb27rlc7aj4k0wd3-python3.13-glyphtools-0.8.0 \
  /nix/store/fzv7yqd2iyyhv9bf5wr6i91pqj622jhw-python3.13-glyphtools-0.8.0-dist \
  /nix/store/n6c6m2vagngga6wvnv7pq5559k31wpqp-python3.14-nanoemoji-0.16.0 \
  /nix/store/8g9a6imski91km0ifm3b4c5z40sldvnj-python3.14-fontbakery-1.1.0 \
  /nix/store/zfbzvr6kv2ila62p6xjql37whray5f4y-python3.13-fontbakery-1.1.0-dist \
  /nix/store/qv24mgr7g1ma43ivrsgx7s94sz806a28-python3.14-glyphsets-1.1.3 \
  /nix/store/sqvlgrfp3wbm4x5pmvfmi2n9164v9clx-python3.13-statmake-2.0.1 \
  /nix/store/26dx5c4i7d2dh8lchrm1m41i3p1bv6yx-python3.13-fontmake-3.12.2 \
  /nix/store/ig75cx9ab8w655xzi1mrm546b7p79x6h-python3.14-gftools-0.10.4-dist \
  /nix/store/4x6nwalnf6a9dhcdwrdq7iddybkgvbix-python3.13-collidoscope-0.6.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 49 packages built:

- cantarell-fonts
- fira-math
- fontbakery
- martian-mono
- gftools
- nanoemoji
- openmoji-color
- pixel-code
- openmoji-black
- jetbrains-mono
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.fontmake
- python313Packages.foundrytools
- python313Packages.fontbakery
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.nanoemoji
- python313Packages.gftools
- python313Packages.statmake
- python313Packages.ufo2ft
- python313Packages.ufolib2
- python313Packages.ufomerge
- python313Packages.vfblib
- python313Packages.vttlib
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python313Packages.diffenator2
- python314Packages.fontmake
- python314Packages.foundrytools
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.statmake
- python314Packages.ufo2ft
- python314Packages.ufolib2
- python314Packages.ufomerge
- python314Packages.vfblib
- python314Packages.vttlib
- python314Packages.fontbakery
- python314Packages.notobuilder
- smc-manjari
- smc-chilanka
- serenityos-emoji-font

---
### `aarch64-linux`

  :white_check_mark: 49 packages built:

- cantarell-fonts
- fontbakery
- fira-math
- jetbrains-mono
- nanoemoji
- gftools
- openmoji-black
- openmoji-color
- martian-mono
- pixel-code
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.fontmake
- python313Packages.foundrytools
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.fontbakery
- python313Packages.nanoemoji
- python313Packages.glyphtools
- python313Packages.statmake
- python313Packages.ufo2ft
- python313Packages.ufolib2
- python313Packages.ufomerge
- python313Packages.vfblib
- python313Packages.vttlib
- python314Packages.babelfont
- python314Packages.collidoscope
- python313Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.foundrytools
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.nanoemoji
- python314Packages.diffenator2
- python314Packages.statmake
- python314Packages.ufo2ft
- python314Packages.ufolib2
- python314Packages.ufomerge
- python314Packages.vfblib
- python314Packages.vttlib
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
- python313Packages.notobuilder
- serenityos-emoji-font

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 49 packages built:

- cantarell-fonts
- fira-math
- fontbakery
- gftools
- jetbrains-mono
- martian-mono
- nanoemoji
- openmoji-black
- openmoji-color
- pixel-code
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontbakery
- python313Packages.fontmake
- python313Packages.foundrytools
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python313Packages.statmake
- python313Packages.ufo2ft
- python313Packages.ufolib2
- python313Packages.ufomerge
- python313Packages.vfblib
- python313Packages.vttlib
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.foundrytools
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.nanoemoji
- python314Packages.notobuilder
- python314Packages.statmake
- python314Packages.ufo2ft
- python314Packages.ufolib2
- python314Packages.ufomerge
- python314Packages.vfblib
- python314Packages.vttlib
- serenityos-emoji-font
- smc-chilanka
- smc-manjari
