From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabextract: 1.11 -> 1.12
Date: Fri, 13 Nov 2026 08:36:35 +0000
Message-ID: <587453.c6848126685@nixpkgs.nixlore.dev>
In-Reply-To: <587453@nixpkgs.nixlore.dev>
References: <587453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587453#issuecomment-6848126685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587453`
Commit: [`6c4774fc45c3f19a33994777ad665fc6a367de3a`](https://github.com/NixOS/nixpkgs/commit/6c4774fc45c3f19a33994777ad665fc6a367de3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c4774fc45c3f19a33994777ad665fc6a367de3a..pull/587453/head))
Merge: [`6b834ce69a2aefc7216f426b418b642a46019498`](https://github.com/NixOS/nixpkgs/commit/6b834ce69a2aefc7216f426b418b642a46019498)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43384564979/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dg0iqacjdxkpzhyqac5lyzrkzw8m5sr-amethyst-mod-manager-2.6.2 \
  /nix/store/8hvwc3262kwa4sqc08dh6cj0fmqj64dn-python3.14-pyunpack-0.3-dist \
  /nix/store/9x6pw8370nscqpacpla6kil4121krnsw-distrobuilder-3.4.0 \
  /nix/store/qwfrbigknfzbldlcayb829cmdszhmlrc-vista-fonts-chs-1 \
  /nix/store/6w67rkn7kf8wjrln4h54yjf25zgx0jhd-lutris-0.5.22 \
  /nix/store/pjfqxx8nzdnnxf44rr0bcn67g60za196-vinegar-1.9.4 \
  /nix/store/31qml50bbgr0057sxwl3q2mfp2q6qjcd-pipelight-0.2.8.2 \
  /nix/store/82hgq879b18njj55s97855js7d8b1743-bootiso-4.2.0 \
  /nix/store/0m5k14mpchjs6p5r5d69a9la18fafha2-python3.13-datalad-1.8.0-dist \
  /nix/store/gr9b8n6576nlp01y1jbqiw9slfp6siqv-nero-umu-1.2.0 \
  /nix/store/blwr41h90njybbx5j4savcx76r6h85ls-protontricks-1.15.0 \
  /nix/store/wllbxj0n16kcpfsy937vhkf0npjkkxs9-protontricks-1.15.0-dist \
  /nix/store/yjw074jp7b7iglmvqzxsgqvshxwbands-loadlibrary-20170525-721b084 \
  /nix/store/hyqwn890rc4y5wmnb6lv4556i8pnr5m4-winetricks-20260125 \
  /nix/store/7h7vp9kaf1j836pxr46884sya8sh6xwy-lug-helper-4.17 \
  /nix/store/ma6811wkwycj2c3y6ljilcziy49fddkh-python3.14-pyunpack-0.3 \
  /nix/store/55l84ndkvfpcv8qcfcnqxz2qspvd96ad-portprotonqt-1.5.0 \
  /nix/store/p5laf6wnmgqxnj367z925a54pgspbnv6-python3.13-pyunpack-0.3-dist \
  /nix/store/qyh40pzv47yf99rgwmh9iffqsavz8rs1-corefonts-1 \
  /nix/store/y7p30mxi7hsd9x1jzifqbb3bg60j1fsn-wimlib-1.14.5 \
  /nix/store/iwc1mp0yfznnbag6i1pgwmzm6ycrpxl4-bottles-67.6 \
  /nix/store/rzb44kzbj1m582vlwnnzwrikzvhyy9aw-bottles-unwrapped-67.6 \
  /nix/store/k5xrm7kxrpx9m52653qc86rvwz96d1f2-python3.14-patool-4.0.5-dist \
  /nix/store/y02vjh7sqbsfn2nkv7xg8sxqiicd1grq-playonlinux-4.4-unstable-2025-11-07 \
  /nix/store/yihqhz6whj893hqgphsiyzd6sypp765a-vista-fonts-1 \
  /nix/store/qva054bm7dmy1czqwllxawqqpmwgw88m-vtfedit-1.3.3 \
  /nix/store/bayg44fvch7mlf54b2n7zzkfl7qkbfqj-python3.14-patool-4.0.5 \
  /nix/store/rhfz0y4a2nlgw53ky11fmw70nmbclhi5-ghidraninja-ghidra-scripts-0-unstable-2020-10-08 \
  /nix/store/ngxmgqlys04lbhhp4dcgygc8rsxvry59-xone-dongle-firmware-0-unstable-2025-12-18 \
  /nix/store/2wi318rrrv9pg10593j0yr0n8hvwqg6i-amethyst-mod-manager-2.6.2 \
  /nix/store/94azywcw6rs5s6jg69vmbjz83f23pys7-python3.13-patool-4.0.5-dist \
  /nix/store/bva0mdilg5jcx45kr679j50xmmpjm7ax-python3.13-pyunpack-0.3 \
  /nix/store/mjgji0rzi77iksaxdngqiwncl4c0yacl-python3.13-heudiconv-1.5.1-dist \
  /nix/store/fzwr6a4ir9lrk0f4lwcwb4wrab8bia5n-cabextract-1.12 \
  /nix/store/rdj9v12qikvhyk7wmdyihc4dzd4y3iyw-python3.13-heudiconv-1.5.1 \
  /nix/store/s5vxd74d9azy0fqmvwvyxi0sygnavsg4-dtrx-8.7.1-dist \
  /nix/store/p616zi67mkzl0q3vmihdqf1flqbp5ip8-impression-3.8.0 \
  /nix/store/zbdgbjv1m5r6snwcc8yq1087ignrjb23-dtrx-8.7.1 \
  /nix/store/g3vsq98zxmn58z3hb4jjlr7gyckzx823-unityhub-3.22.5 \
  /nix/store/bpqhlsvki7pbfx6lrgj78sy7hx87spkx-crosspatch-1.1.5 \
  /nix/store/wf7lyqn3pacl6xzx40gdqsg52w3m6qvf-python3.13-patool-4.0.5 \
  /nix/store/w51qqrpb5l20lssq2qnzgkgj6kbmv50f-python3.13-datalad-1.8.0 \
  /nix/store/98gnnmfhihxb1lsimv36q44vfyb8702j-woeusb-5.2.4 \
  /nix/store/r3ijk91jwprsxx6xkbi9xn4c6ssmii21-vista-fonts-cht-1 \
  /nix/store/2vbxlkgrw6xpypllq9h1c9rf2mha62l8-lutris-0.5.22 \
  /nix/store/iyc9jjps3006wn936zms588ki1d2whrv-binwalk-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5yfafc4bia95pzrgv7l23mvhdmpknx3-vista-fonts-cht-1 \
  /nix/store/lmxl7937mjlpz8hpplxx30s76iakjm1n-cabextract-1.12 \
  /nix/store/lih5srccx1qgkrv3hjjxl400zc14ypy4-python3.14-pyunpack-0.3 \
  /nix/store/p46yj57g03xb0341ay139naxd9kzw4vv-xone-dongle-firmware-0-unstable-2025-12-18 \
  /nix/store/xg86g35y6ss43v43dgbjddrmk9igb8sz-python3.13-patool-4.0.5-dist \
  /nix/store/w54nyrd6j5sddfvwb0i6m2skc9anxm6i-vtfedit-1.3.3 \
  /nix/store/63ra8yg4f4pvanyr796rbcgvqiyqsvsq-crosspatch-1.1.5 \
  /nix/store/5z39rzwz5nwvffj44yvy6862m7j35cc3-ghidraninja-ghidra-scripts-0-unstable-2020-10-08 \
  /nix/store/9x455dzpc4xjgg77y2krf803kg5viv6s-vista-fonts-chs-1 \
  /nix/store/7wgmch7fcndlgnzxj6xh50f69811nwjv-python3.14-patool-4.0.5 \
  /nix/store/04l0raz0c7ni8qg61yx0avw7dq1sbjpv-lug-helper-4.17 \
  /nix/store/02b4hjl97w5ly8dkmbpx8c3zagiz5lid-python3.14-datalad-1.8.0 \
  /nix/store/ddv72r55jknshnlv8n0jibbp3jbg1rbw-winetricks-20260125 \
  /nix/store/x6bv1k8lk0r5i42g20pq16rpp704r0lm-python3.13-heudiconv-1.5.1 \
  /nix/store/v2l7k24xg80zfjwb3xvpg4aypxh05ml5-python3.13-datalad-1.8.0 \
  /nix/store/8csppgq5s2jib0vaxp5xqlqyp6f73brj-python3.14-datalad-1.8.0 \
  /nix/store/7sk4h7b02p2q26ly78x0cvnvy1xyj2w7-python3.13-heudiconv-1.5.1-dist \
  /nix/store/jxrg8mh7s5qqh18l0zkh25cfs39w6a2b-python3.14-heudiconv-1.5.1 \
  /nix/store/v1i8wszp464f6nnxi2ppvhy10n7qn1j7-dtrx-8.7.1 \
  /nix/store/vfv8anhfsl5nrp5pwm061f3n5gqy6gxp-python3.14-datalad-1.8.0-dist \
  /nix/store/2r6cndf693cnb34znli2al0nswmgg3hh-corefonts-1 \
  /nix/store/nqnrf6q4dj09yx6nyxj15cg8bvwb3i7z-python3.13-datalad-1.8.0-dist \
  /nix/store/ijz274mhwbvzjd6iwlrhgg687jhz9igq-python3.13-pyunpack-0.3-dist \
  /nix/store/47p9prayxvnpr8dzynz23a530h612g9a-python3.14-patool-4.0.5-dist \
  /nix/store/2qamz12m150rrnf2rdv0j9qjxks80fks-python3.13-patool-4.0.5 \
  /nix/store/91sd1wxlyfvznfh69p93v0lcxyf4i7y1-binwalk-3.1.0 \
  /nix/store/cvm0ic9a9bpkpak8589sf2mdj0my3b67-dtrx-8.7.1-dist \
  /nix/store/009ksgjk8m1jpr59r63bqnw5x1i25963-python3.13-pyunpack-0.3 \
  /nix/store/klf8yzgfbd50ba9lbxjcqyd0y4wipmb2-vista-fonts-1 \
  /nix/store/zp08r1widh6qw4mjnpv35akryvr8x5aa-python3.14-datalad-1.8.0-dist \
  /nix/store/70his5gcbxqbh1arqvgsb8a9v6g4k6w9-python3.14-pyunpack-0.3-dist \
  /nix/store/bfb2r9rwa66v6ipa5mv5wsj2zxf0s37k-python3.14-heudiconv-1.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi55xq682y7aw4vd4svlvcanzrl77372-python3.14-datalad-1.8.0-dist \
  /nix/store/bfnfx9ypdrgfacrwv00avr271yrsn4zx-python3.14-pyunpack-0.3-dist \
  /nix/store/db7klavqxjw37bn34x9l58pqwmwcv9x6-python3.13-pyunpack-0.3-dist \
  /nix/store/2h4dl02qi2mh3h4y42b2s7rx3q5grr3k-python3.14-pyunpack-0.3 \
  /nix/store/0asavag0brhdgw356ikalsvbf49vd28c-python3.13-datalad-1.8.0 \
  /nix/store/ilsm87app9gyip484dpl3pravxf9zl9p-corefonts-1 \
  /nix/store/pmfjx83jmns8r9b4xm7x19nligwm221x-vista-fonts-cht-1 \
  /nix/store/gxk0g48kxi9ii3hnnv89yjh78nzvcrfs-wimlib-1.14.5 \
  /nix/store/m5n4kdsc1nn6pqqwl9cyjw8c6xp4a9jn-vista-fonts-chs-1 \
  /nix/store/5zr3v3nfvlqb952mjsmldqqv0cann4x5-binwalk-3.1.0 \
  /nix/store/q9hszxx24lsrq71i57dsj92dkkn8sq05-dtrx-8.7.1-dist \
  /nix/store/2d2zzgacgkfl2pclkjnk90jpwwi9kpv9-python3.14-datalad-1.8.0 \
  /nix/store/fbfah8b3gzzvqlw4wvv1zn3ry39ksi2i-winetricks-20260125 \
  /nix/store/a6a1frm46f4w2haj9cbkr0m3v7zznfw9-python3.14-datalad-1.8.0 \
  /nix/store/l1q3wz1k2kszzg3nv1n91avpii1b8da1-cabextract-1.12 \
  /nix/store/dmxbv6ln4jds6pbagnmgkkjad9ss6zsa-dtrx-8.7.1 \
  /nix/store/0h679i1sp5dnp3ws8d6w95rcm0cw0hdv-python3.13-patool-4.0.5-dist \
  /nix/store/b7fkp0ajl5nywrhv9ndxjxr6han8rf5z-python3.14-heudiconv-1.5.1 \
  /nix/store/lgchpnffbw71i7kbp46gwkhv8qcsrbb2-vista-fonts-1 \
  /nix/store/c0n73wl1nb8fv0xnzapg58f7lzppcky4-ghidraninja-ghidra-scripts-0-unstable-2020-10-08 \
  /nix/store/c9fx3zq94bc98nnx8w9qx0q3b8860g8m-python3.14-patool-4.0.5-dist \
  /nix/store/4d9frakxyj9zscrhi4bijvd7pbxylamh-python3.14-patool-4.0.5 \
  /nix/store/2zz3ckg9lxcz0z7b995fzr7xnf0bbk86-python3.13-pyunpack-0.3 \
  /nix/store/jhakd8df88cswrgnj7ssc2qgip6d1xpb-python3.13-datalad-1.8.0-dist \
  /nix/store/1zz5ficbp3sjksbjxhc3xxrvl82qhpzl-python3.13-patool-4.0.5 \
  /nix/store/dfvx3cawj1f5xw1b74w06yxdy587b9y3-python3.14-datalad-1.8.0-dist \
  /nix/store/rf61yg45r3nlvi02l3pfisn7n1d79hwb-python3.13-heudiconv-1.5.1-dist \
  /nix/store/wvrj4k1y0gjdarrgdpzqnwm7cnr63gli-python3.13-heudiconv-1.5.1 \
  /nix/store/hf47i7fmm39kap64ijl0rxnc46drric8-python3.14-heudiconv-1.5.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- datalad
- portmod
- python314Packages.datalad
- python314Packages.heudiconv

  :white_check_mark: 38 packages built:

- binwalk
- bootiso
- amethyst-mod-manager-unfree
- amethyst-mod-manager
- cabextract
- corefonts
- bottles-unwrapped
- crosspatch
- distrobuilder
- dtrx
- ghidra-extensions.ghidraninja-ghidra-scripts
- impression
- loadlibrary
- lug-helper
- bottles
- nero-umu
- patool (python314Packages.patool)
- lutris
- lutris-free
- portprotonqt
- protontricks
- pipelight
- playonlinux
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.pyunpack
- unityhub
- vinegar
- vista-fonts
- vista-fonts-chs
- vista-fonts-cht
- vtfedit
- wimlib
- winetricks
- woeusb
- xone-dongle-firmware
- python313Packages.datalad
- python313Packages.heudiconv

---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 22 packages built:

- cabextract
- corefonts
- binwalk
- dtrx
- ghidra-extensions.ghidraninja-ghidra-scripts
- datalad
- patool (python314Packages.patool)
- lug-helper
- crosspatch
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python313Packages.datalad
- python314Packages.pyunpack
- vista-fonts
- vista-fonts-chs
- vista-fonts-cht
- python314Packages.heudiconv
- winetricks
- xone-dongle-firmware
- python313Packages.heudiconv
- vtfedit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 19 packages built:

- binwalk
- cabextract
- corefonts
- datalad
- dtrx
- ghidra-extensions.ghidraninja-ghidra-scripts
- patool (python314Packages.patool)
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- vista-fonts
- vista-fonts-chs
- vista-fonts-cht
- wimlib
- winetricks
