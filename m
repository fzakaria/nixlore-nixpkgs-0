From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-engineio: 4.13.5 -> 4.15.1
Date: Fri, 30 Oct 2026 23:06:25 +0000
Message-ID: <549856.c6535387217@nixpkgs.nixlore.dev>
In-Reply-To: <549856@nixpkgs.nixlore.dev>
References: <549856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549856#issuecomment-6535387217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 549856`
Commit: [`c12750aa4548feee231d9c07880f934c046703b3`](https://github.com/NixOS/nixpkgs/commit/c12750aa4548feee231d9c07880f934c046703b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c12750aa4548feee231d9c07880f934c046703b3..pull/549856/head))
Merge: [`94a5bcc9503d09c28268427d8e3f7b49f0d72098`](https://github.com/NixOS/nixpkgs/commit/94a5bcc9503d09c28268427d8e3f7b49f0d72098)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41129887629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zak7xl3999sfx92v31a6lx9938k55qma-powerhub-2.0.10-dist \
  /nix/store/6ipv217qx67dja8rcxgbxmah63jnha0q-appdaemon-4.5.13-dist \
  /nix/store/yad75waxsq04sfzkmcd1vbsbv7p80151-python3.13-uptime-kuma-api-1.2.1-dist \
  /nix/store/ib8v3l6ama1a99bhx7ny4n8xklzniqkd-python3.13-python-socketio-5.17.0 \
  /nix/store/7kfxf363px8zhig305w69jcl4s2v2hhb-python3.14-tagoio-sdk-5.1.8-dist \
  /nix/store/h51jn5z1q5z3rdb5q7ziql19dqy52f6c-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/47afghr5m5w6v16fyqi9syrq5aizm2h0-sasview-6.1.1 \
  /nix/store/khyjkwzxgm8wdnjm35wkbpngr7h1xfla-homeassistant-test-myneomitis-2026.10.4 \
  /nix/store/3qbalxnssklh8jn68g1qdh8p22xrzi62-python3.13-flask-socketio-5.6.1 \
  /nix/store/5b1byvivf5bhaj77nzpaammlnr4iim4j-python3.14-uptime-kuma-api-1.2.1-dist \
  /nix/store/aslmygay8bjixxb2wzqnyikn112lw8vg-python3.13-locust-cloud-1.30.0 \
  /nix/store/g18027015flgd2fqg2h4nx5nl689947m-sasview-6.1.1-dist \
  /nix/store/nbjnzf94nb4s2i2qmngfdn27hv65yhzh-homeassistant-test-ambient_network-2026.10.4 \
  /nix/store/i4bd42kk31siasc9w9scix7qxlmr1r7x-python3.13-python-engineio-4.15.0-dist \
  /nix/store/aacm4y670z86p8a65ajggdwlahrgjjs9-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/8rswm68a8p6c3yzf7hjgmlks50sr65yb-python3.14-bumps-1.0.5 \
  /nix/store/dvgksqfvx6j6bpwxinmljb2vhd95fj2j-python3.13-sasmodels-1.0.12 \
  /nix/store/rjhc4cgk1zcrxsb5jcvgz0vxrr7979k0-python3.13-pyaxencoapi-1.0.7 \
  /nix/store/81k6chyvymlp8ihxa3wbg6pqrsd7lm8w-python3.14-python-socketio-5.17.0-dist \
  /nix/store/r77f5386p3225lsrn3a8mg8hj730xyqs-python3.14-aioaudiobookshelf-0.1.25 \
  /nix/store/wajm305ywddamw7221wy3rbag7pqq26k-python3.13-python-socketio-5.17.0-dist \
  /nix/store/5pdr9v6jax2dml6ia6gq3sd61m26v9q6-python3.13-aioambient-2025.02.0-dist \
  /nix/store/kwy523hf7b2ffj888zmqswlqji237f7n-python3.14-yalexs-9.2.13-dist \
  /nix/store/5xh817wp3idzwyc75w6brdvcxq3h2mgw-python3.14-python-engineio-4.15.0 \
  /nix/store/7xswgqpvgs76inand4y34vn4jgbx6q9v-python3.13-reflex-0.9.12-dist \
  /nix/store/57123a96kgd7xwc1940a11mzm1nqa7f7-python3.13-locust-2.46.3 \
  /nix/store/c9pa2hcyb86avqrqz742bbxhn9ma7kws-python3.14-bumps-1.0.5-dist \
  /nix/store/aa3ljcpwp06gdvf20y8q65cfd7rxhjg4-python3.13-yalexs-9.2.13 \
  /nix/store/3gzc9ahpbnns4qbw8pzp9227pqsby1pr-python3.13-reflex-0.9.12 \
  /nix/store/6w93r7z8hwk2h410w681s9ax1ypy558l-pgadmin-9.18 \
  /nix/store/v4cyqfjfpar8p294qmzkgszpnkgyqy24-pgadmin-9.18-dist \
  /nix/store/l4zg14sxwxyv8g6s2rp4glz02iq6l2ls-python3.13-pyaxencoapi-1.0.7-dist \
  /nix/store/nam43kg22x7b9whzdyv5vy64lcgkfckv-python3.13-tagoio-sdk-5.1.8 \
  /nix/store/b0fwb904h5qa0lfaw201l9md1br9542i-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/s2dbb9qscwfdghz4gqawcqp289nmpas4-onionshare-cli-2.7 \
  /nix/store/0d5p78livzq3r0c61xmmh78b8cajj7mj-python3.14-sasmodels-1.0.12 \
  /nix/store/gx6n5k0xl5s3kypx4lcb1h97avw6fdj7-gdbgui-0.15.3.0 \
  /nix/store/1qgbrs23ahxhy1i4137lihb8yg54cv2j-romm-5.4.1 \
  /nix/store/rb5wh2wqr93l7m7qhbiqxlvambv6yqrs-changedetection-io-0.53.6-dist \
  /nix/store/4fx2dq3v3xcx2gnj0z8srxld2mmp1imb-gdbgui-0.15.3.0-dist \
  /nix/store/4sxp86pgmkbyz7cs3m8qkwxx7m0v4q93-python3.14-locust-2.46.3 \
  /nix/store/xvbawmcxm6di2wqv905019r8xgqgpgrf-python3.13-yalexs-9.2.13-dist \
  /nix/store/xlihyl37z3kw67ihm3swnjlpybvb9lnx-homeassistant-test-yale-2026.10.4 \
  /nix/store/xawq7v2z81a9siffifq5zshj753nqhir-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/3bphd5q7q0gjkh35dscvl2il3j9i607p-homeassistant-test-august-2026.10.4 \
  /nix/store/mi7x8z25paqrw2nsb5xs1vy2y2zgd2jh-shelfmark-1.4.0 \
  /nix/store/mfqb3xwwlixad49ggcqq66c3bclgn8ww-python3.13-locust-2.46.3-dist \
  /nix/store/lxi4m3ys56a5rgdkjpf6lhigcxzbklp8-python3.14-python-socketio-5.17.0 \
  /nix/store/brkygkhvv38651nrlpvq63x4hsn5rnss-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/78iqx5kb32d5h7cdwkhlr2ycb9kk9ppr-onionshare-2.7-dist \
  /nix/store/4cgjgifklphp8q6hs1kg6nrj9fid2yqs-python3.14-flask-socketio-5.6.1 \
  /nix/store/xqj82l3ivlp4qf0amp1dg0q4wvjmx7i3-python3.13-bumps-1.0.5-dist \
  /nix/store/0naq4mgq4ql6jlvfd5ahg6zprfj099bx-pgadmin-9.18 \
  /nix/store/hp4zxq98pkgqvsb34hzv9s5wwlmsidjd-python3.13-flask-socketio-5.6.1-dist \
  /nix/store/ppbwvb0zdg555nw83zrhyn1xdbr99fak-python3.14-aioaudiobookshelf-0.1.25-dist \
  /nix/store/2h2awsww7v9fiabakz0am6alq6i6032v-pgadmin-9.18-dist \
  /nix/store/rslrjnwzqj25rl5na6m6yhi8rmf381dq-powerhub-2.0.10 \
  /nix/store/f4wqrli3b75mxribyzw5f35fa9bzqqmb-python3.14-pyaxencoapi-1.0.7 \
  /nix/store/x8lz84kh3zb7jgma614qkfnsg3svy8mi-music-assistant-2.10.8 \
  /nix/store/andzhl6agl7x492mi9rrh96mx80p70g3-python3.13-nicegui-3.17.1-dist \
  /nix/store/q47p5694yfj4h5d99a99fwlcr0a6xgan-faraday-agent-dispatcher-3.9.2-dist \
  /nix/store/bbpxj618c9mplryin2ljhw2c334q91b0-python3.14-uptime-kuma-api-1.2.1 \
  /nix/store/6sqprlz71rcydh41fmrw6ahhhahpsaw1-python3.13-nicegui-3.17.1 \
  /nix/store/vlsspvfq84qbhjzk9z4zfpgmppsib481-python3.13-aioambient-2025.02.0 \
  /nix/store/i9wigl1ggv5rccw14ncnlirbhvbvyh4v-python3.14-locust-2.46.3-dist \
  /nix/store/a88l415305qs8514vffzgl929q4cja24-python3.13-aioaudiobookshelf-0.1.25-dist \
  /nix/store/z5jx4hhczn60dfdsj1mg8nl0xwlh8gpm-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/kdh33rpg0k3azn3d4kgcygnpq9a2hx6g-python3.14-aioambient-2025.02.0 \
  /nix/store/8awn5wqi9ws1a5xvqvf5i82sv3yb3q49-onionshare-2.7 \
  /nix/store/xh6kwmkm6nakf16kcy8i4zi7qsjq6sla-python3.14-iprak-sensi-2.2.3 \
  /nix/store/x9nzbpfs3g33nky8lwz5rrbf289cdyna-python3.14-nicegui-3.17.1-dist \
  /nix/store/plim2xl3fp9zjbljhxqc6ilgmgwva66f-homeassistant-test-ambient_station-2026.10.4 \
  /nix/store/xfcbn188f02pyhpdhq025p5xg2kh2k5q-python3.13-tagoio-sdk-5.1.8-dist \
  /nix/store/w6y96clf6q0bqr937dsy2f57q3kvkjcw-python3.13-sasmodels-1.0.12-dist \
  /nix/store/im1p547ml71ncwnl149m3zvd6cbvgsdd-faraday-agent-dispatcher-3.9.2 \
  /nix/store/82fkcgwqr8j68hv0y03dlnl6lf0ax4in-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/nlpbwdaksv8jsv8fpim7jm53328sfj97-python3.14-locust-cloud-1.30.0 \
  /nix/store/mmg4nycpr7mkgi75d4ihjr7v0w5kx1jg-python3.13-python-engineio-4.15.0 \
  /nix/store/sfp4z8a2g8q5v87cj27igsap6vx393r2-python3.14-yalexs-9.2.13 \
  /nix/store/ymdivcvfa7xv9ph6akhwhiibkxzm2l8l-python3.14-nicegui-3.17.1 \
  /nix/store/fadnfmrh6yhdh8ns040ldlfqvmxd1r72-python3.13-bumps-1.0.5 \
  /nix/store/33g6f6rizasr1vc6x6z8pr4jczy1czsj-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/8ljb3b5dfp4pb6f2x4l7pwv89czg8ghp-python3.14-aioambient-2025.02.0-dist \
  /nix/store/6p0gp3b8jrmsb3dfxrz3dddb69ga79j5-python3.14-python-engineio-4.15.0-dist \
  /nix/store/7pmn79kcqlgxaa3z74xgf4cgfn3ixcy8-appdaemon-4.5.13 \
  /nix/store/v9riimnivn6phi4ng8icpn9msw83jbmm-python3.14-sasmodels-1.0.12-dist \
  /nix/store/ca3q9h8y27m1q492k5r77a62lrxpk4yj-python3.14-flask-socketio-5.6.1-dist \
  /nix/store/349ga992030psav8vq0lxfm71y2f7yyy-onionshare-cli-2.7-dist \
  /nix/store/f413cnqhxxxdy8mmj0szli4dipdkbxja-python3.14-pyaxencoapi-1.0.7-dist \
  /nix/store/l6v3dwf1g1iqq9agv5xwz37r8kbfcc3y-python3.13-aioaudiobookshelf-0.1.25 \
  /nix/store/5jc9pvc0xgn8679lzqhxs998fm447m0s-changedetection-io-0.53.6 \
  /nix/store/9scahghhzjrxb58asm4rdn9387a70p11-python3.13-uptime-kuma-api-1.2.1 \
  /nix/store/hd043msmwzqa9li5qlvx7yzz5vc5ada3-python3.14-tagoio-sdk-5.1.8 \
  /nix/store/x1vvfjj95n0w842mb52nwffrn7wwgwjn-music-assistant-2.10.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pc0xanz6ahz3z861jgsaraqkyppll2gj-python3.13-locust-2.46.3 \
  /nix/store/cp35r3g134vl8z73791rqxmfm543ib0c-python3.13-uptime-kuma-api-1.2.1 \
  /nix/store/rgcq96f6xlw20zghyxwg0z30ph8j7y27-onionshare-cli-2.7-dist \
  /nix/store/v6js1lr96991n28bfhcvl34qa3cw3iw7-python3.14-flask-socketio-5.6.1 \
  /nix/store/asr9cvg7bmgpam5jp532zxmifh879y54-python3.14-locust-2.46.3-dist \
  /nix/store/97an6ld67j0xkh01bxw1fah3ygxbmsc2-python3.13-sasmodels-1.0.12-dist \
  /nix/store/53cphpgcfy1mg36k5bhmp3fd6vbnqbvz-homeassistant-test-ambient_station-2026.10.4 \
  /nix/store/1f67pkppwy0r8z8gy967rwinb7bx07la-homeassistant-test-ambient_network-2026.10.4 \
  /nix/store/ffqr0hbrw54rvivl5qjyv9xjglj0lpy8-pgadmin-9.18 \
  /nix/store/7jcj7nl8s74jh78is6mg18hdv5xr9a55-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/ivi3ghkjdk01c37hj1wi5six2awdrpa1-python3.13-pyaxencoapi-1.0.7 \
  /nix/store/gml5v1ynrd723lgcy7vvk58wda458jqp-python3.13-aioambient-2025.02.0 \
  /nix/store/kwf3ji0cfzdi6z7gwmf2n9rn65lbzxhx-python3.13-aioaudiobookshelf-0.1.25 \
  /nix/store/pac97dyrli18g02yjr57g16lkxyj69a9-python3.13-uptime-kuma-api-1.2.1-dist \
  /nix/store/70gwl6vf1lp81vqjj1bv234gfqlg1x0a-python3.14-sasmodels-1.0.12 \
  /nix/store/zfmwav7gw8fvhgk2mxmsp9zxl9pa09q2-powerhub-2.0.10-dist \
  /nix/store/cp09nxh03jcmnqzipkcd9wla4m5ykqwp-shelfmark-1.4.0 \
  /nix/store/xcwd3z20yz52fgg1zpqy3ziaw0y4jqaj-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/kj6g170wjlvsbm577swqd6w0pij3yjcr-python3.13-locust-cloud-1.30.0 \
  /nix/store/5fp8mfnl95w1fj78rrqxhx155b5505gl-python3.14-bumps-1.0.5 \
  /nix/store/j9nyrr8p0cz8shilczkdag73yd199qm4-python3.14-reflex-0.9.12 \
  /nix/store/axqr21v2x04zqisyq9xgnapyxf8pnnc1-onionshare-cli-2.7 \
  /nix/store/drl3y7mflby9xax3phwwcq5m43xdga0q-python3.14-python-socketio-5.17.0 \
  /nix/store/wjq5wyrjvw08xgsj97f9r1savgkdfdmc-faraday-agent-dispatcher-3.9.2 \
  /nix/store/mb92k2ng4zaajnzv9c38c8zl04rp2jpi-python3.14-iprak-sensi-2.2.3 \
  /nix/store/vl3qrq9cbbvbq4p9kghx6p6lmdpfx6gc-pgadmin-9.18-dist \
  /nix/store/z78aqmjhap95v9zh55b82q83gxxij05w-music-assistant-2.10.8-dist \
  /nix/store/9jbxp09np0pqjy5svv51gvsvx1jp730k-onionshare-2.7 \
  /nix/store/0mhymywrwmj1jwcack3kns8x0d2i1j19-python3.14-bumps-1.0.5-dist \
  /nix/store/9c22a3w4g3ay3jp2697kwaz2g2yrf5ai-python3.13-aioaudiobookshelf-0.1.25-dist \
  /nix/store/302fnmvalg64dkrpwkdy2ymza6yk6lz0-python3.14-locust-cloud-1.30.0 \
  /nix/store/5jqhsmf5fkvhwshcg14z7wg3lfim1n1h-appdaemon-4.5.13 \
  /nix/store/sspvy19pcwq1gzwsyylp4pvn6x3hvpc0-python3.13-python-engineio-4.15.0 \
  /nix/store/jqsxgc251zicc2808hvb0621z91wm6kz-python3.13-reflex-0.9.12-dist \
  /nix/store/3fd7dy8gg00cg6nnk7qbbjsyxlfn94ls-homeassistant-test-august-2026.10.4 \
  /nix/store/k097jz1pbjnbsmlfja2d9dvpzhihii4i-python3.13-python-socketio-5.17.0-dist \
  /nix/store/lnmf421m1ls2h950ggvgccwypgwd8n79-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/nfhysnk1fg5vmydspxgw0y9byyiwfwhc-romm-5.4.1 \
  /nix/store/09zwma701pvzjjv27jq805pcb6yffw44-python3.13-pyaxencoapi-1.0.7-dist \
  /nix/store/2avkrh2179wxylic1azj9iywcffvmjlq-python3.14-nicegui-3.17.1 \
  /nix/store/mbxjqnfas13rv1fc47n2mp43jwmxkl9s-python3.13-locust-2.46.3-dist \
  /nix/store/jl6j8pirmk4dww9h21xxm9zc9vssfznl-python3.14-tagoio-sdk-5.1.8 \
  /nix/store/7c5y96vjvhln46pwd55aicgi9fka6alh-python3.13-tagoio-sdk-5.1.8 \
  /nix/store/g5gc56h5jsaws9kpqa5qc0am0y8x7wsy-python3.13-tagoio-sdk-5.1.8-dist \
  /nix/store/ijswvbbgz0ch9305p9sf4868zdg4bb4p-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/83754m5mk4045shwkb48rs099k7x06fx-faraday-agent-dispatcher-3.9.2-dist \
  /nix/store/fcrj7nzvgpag2rvxax34ggkmv3scqbfv-changedetection-io-0.53.6-dist \
  /nix/store/hhq14mi1x86ziy1bp47d4r3ga0lf0y41-powerhub-2.0.10 \
  /nix/store/nwyyxa1sn8xl1mq1v4jl4ykp1a5ndpz2-python3.13-nicegui-3.17.1 \
  /nix/store/2ncrx57bc63mdqq3bhyac67h99ljiwp9-python3.13-sasmodels-1.0.12 \
  /nix/store/fsdd8n9lnyi696gkyjacslnxhpbb0f4g-changedetection-io-0.53.6 \
  /nix/store/n60977ncr15llj30i15ayikn6hz9p15x-homeassistant-test-myneomitis-2026.10.4 \
  /nix/store/y5ckfk6g8dg8ckl09lgn7f1rz0z4hwl7-python3.14-python-engineio-4.15.0-dist \
  /nix/store/qzpzh7pfjsmbcx0c3ybk46vhx5ibipld-python3.14-flask-socketio-5.6.1-dist \
  /nix/store/rh73b7jyd4mgfdjs0q0mq9734mz6whvi-gdbgui-0.15.3.0 \
  /nix/store/b5hzn8pjy5s8m8x7s22v90s0xxcxcj81-python3.14-python-engineio-4.15.0 \
  /nix/store/yyw3hj0b1maybml6kvm2mfvn5mjbnmph-python3.14-aioambient-2025.02.0 \
  /nix/store/pxzy45qs7lw531rafv443pqr92g84nli-python3.14-sasmodels-1.0.12-dist \
  /nix/store/k5ivjzjszygcra9skcrc5zpm8j96r49b-pgadmin-9.18-dist \
  /nix/store/6dd7k0p3jzxjfay0n22y8789ngi403dp-python3.13-flask-socketio-5.6.1-dist \
  /nix/store/mx2n3b8lihhm38d82ks639lr50vhk59j-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/qwph7q691p0pv4rg2h2fkazrm6x1scp3-sasview-6.1.1-dist \
  /nix/store/f6iaknni2yhnvf28mcl924gp6dkzfb9l-python3.13-bumps-1.0.5-dist \
  /nix/store/8qk322k2jqgzyg83hs8fhbfq3m3i3faj-appdaemon-4.5.13-dist \
  /nix/store/vj7n11fmaq9j1rqp2j7q86315mam8zsn-python3.13-reflex-0.9.12 \
  /nix/store/l362967lxjiznnwqa2wmx17z950j2hy5-python3.13-aioambient-2025.02.0-dist \
  /nix/store/gfypv2n5j3xh9cxcr65c5y972g07blj5-python3.14-reflex-0.9.12-dist \
  /nix/store/82k7nhn6rf3dz9d2jajh24c54fcv231w-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/zv8w5yygapmml7ks6ssm3cw7gk7hagxz-python3.14-pyaxencoapi-1.0.7 \
  /nix/store/m7h1qgf9g05c1hjj99biy20jy2pvdgqn-python3.14-pyaxencoapi-1.0.7-dist \
  /nix/store/9j8f5blhkxggz9z85px90xqv4x82kl3s-gdbgui-0.15.3.0-dist \
  /nix/store/b82mcf0v6l2ja65as6mv495v3pairr5i-python3.14-locust-2.46.3 \
  /nix/store/y17c7vmfifj6qkknmrnkjxy8a35ckma3-python3.14-tagoio-sdk-5.1.8-dist \
  /nix/store/l84841wvsm9ciz5sywb0spjdazwjbswb-python3.14-aioaudiobookshelf-0.1.25 \
  /nix/store/8zd4rfj5kidbb823qs2031pzxzx4ji19-music-assistant-2.10.8 \
  /nix/store/shd50nmwdsqb1cx2ja6nfpw1s0ks2nq8-python3.14-python-socketio-5.17.0-dist \
  /nix/store/yri5knwhy5c5bx05q9qwzhkyzj1d4bif-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/904rk33l5hpfv45gpgi56mmixm1iygsj-onionshare-2.7-dist \
  /nix/store/gyshx8ziwa2ryrpi0gqrykls8dn5ayia-homeassistant-test-yale-2026.10.4 \
  /nix/store/q387qv31jqjhx88031z560gv9syp249f-python3.13-nicegui-3.17.1-dist \
  /nix/store/x8v09ra018l39r8nanpjswbmf1wcyzga-pgadmin-9.18 \
  /nix/store/5rc2mzrhrakbj8vq49k6bcdj7dzxqy2w-sasview-6.1.1 \
  /nix/store/b8f9v45085cybw4dds5lps98r54cy7da-python3.14-uptime-kuma-api-1.2.1 \
  /nix/store/pyv0sk5932kgnihr76bhmql27p56nkhp-python3.14-uptime-kuma-api-1.2.1-dist \
  /nix/store/drn2qyg3xvmiid8cg6n1lym054mzpfr5-python3.13-yalexs-9.2.13 \
  /nix/store/7sgk6xx379la7df04l6s6bnm7bkrawm9-python3.14-yalexs-9.2.13 \
  /nix/store/jspnfs0f3s8kq95qr1v164hh4w9xzv2i-python3.13-flask-socketio-5.6.1 \
  /nix/store/b130i6p9470zm26krag6hiik8s9pfp82-python3.14-aioaudiobookshelf-0.1.25-dist \
  /nix/store/dkn484q1wbj1aypv34z4967m9vg25zd2-python3.13-python-socketio-5.17.0 \
  /nix/store/7lyvss23k41av5wx07bpbnr92cdcbdnk-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/3jyav6qfzsccibp06mb7ca4xi1fhg2df-python3.13-bumps-1.0.5 \
  /nix/store/v9h59bga3qy9arw0f6nm96pybm8f354w-python3.14-nicegui-3.17.1-dist \
  /nix/store/5nr88mmdsn3riyj39dfdia890ch783l4-python3.14-aioambient-2025.02.0-dist \
  /nix/store/65k7yf99mzd4wj7xzkkk7qwbfxvmwy3d-python3.13-yalexs-9.2.13-dist \
  /nix/store/g2kh6bx76szlmq6m7y8srprrls29jjzp-python3.13-python-engineio-4.15.0-dist \
  /nix/store/1kzlhlxlym10flcwzvc7wgjs3rmm6i40-python3.14-yalexs-9.2.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2w1cbqk4wqqm249fbb9jvlkcaparhmj-python3.14-bumps-1.0.5-dist \
  /nix/store/6wbzhp41fyvh1wappiavhcdvqw5gxpfz-appdaemon-4.5.13-dist \
  /nix/store/abn4p5v1q2pvid3acmcbsmcvc31dkn9z-python3.13-python-socketio-5.17.0-dist \
  /nix/store/wkzqlq23xb3f9dk2ccd4qcgpag091lzg-python3.14-flask-socketio-5.6.1-dist \
  /nix/store/53i1smn2355kda4gmx5rsd8jpqnwq5l2-python3.14-locust-cloud-1.30.0-dist \
  /nix/store/ga39vcann2pzds3zmc1l6w6mjgzp6ws7-python3.13-uptime-kuma-api-1.2.1 \
  /nix/store/hm1h8na149i0wlyq69i7hjm7rlfw8h4g-python3.14-uptime-kuma-api-1.2.1-dist \
  /nix/store/hwzkrpbi1yk29693fw8xi16wafsh0x15-python3.13-bumps-1.0.5 \
  /nix/store/qcbah6x4303hyh7kxk7bb5yds13xha42-gdbgui-0.15.3.0-dist \
  /nix/store/0g2x5h45gvl7nwgim3s0z897ynavcpby-python3.14-aioambient-2025.02.0 \
  /nix/store/5vc1kay65lf3ikgandg1hiy135v5gkik-python3.13-tagoio-sdk-5.1.8 \
  /nix/store/jwrwxp3jfpy2vpirff2m8a4vsfmc46ax-python3.13-reflex-0.9.12-dist \
  /nix/store/k0ng7mgiryk86fmh89f8dd97q980zhs6-python3.14-aioaudiobookshelf-0.1.25 \
  /nix/store/rr47rac8m6xpj8rv3a7idzw4bw16yg0k-python3.14-python-socketio-5.17.0 \
  /nix/store/45cxm4ysjz3hhhjlyqcr0xdjw47k1qzy-faraday-agent-dispatcher-3.9.2-dist \
  /nix/store/w4dh65a3cy6n87zrx99w7dfrb8366smm-powerhub-2.0.10 \
  /nix/store/fg44ss7m38z9fy1wkm350r7jvshf31zs-python3.14-nicegui-3.17.1 \
  /nix/store/h0dr9kpv9bl1dgd37hgaxhwnnb2bxfva-python3.13-python-engineio-4.15.0-dist \
  /nix/store/4jr3i2w8hxnjvckn395bafjgpkqb57pc-python3.13-sasmodels-1.0.12 \
  /nix/store/rjarh48x84g24sl2bsr991mvddfzbmk7-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/si38v81d77s7136453jxxvch4dasrw3m-faraday-agent-dispatcher-3.9.2 \
  /nix/store/n6i6j2zyna2ncxr5x4j8gxy79ygfkvxg-python3.14-sasmodels-1.0.12-dist \
  /nix/store/mmsmh29kz1m2znr0xfmsvx7q165jvw8f-python3.13-flask-socketio-5.6.1 \
  /nix/store/2mys405bfcriidnz6yk24hql2qvp51a1-python3.13-locust-cloud-1.30.0 \
  /nix/store/zxvgk1bynkr253352pr9vgn2r55pn5j7-python3.14-sasmodels-1.0.12 \
  /nix/store/rlpm70gza0h9vfvcikra6m95kpbh1dlq-shelfmark-1.4.0 \
  /nix/store/36d6n9pj487nhjxis40vxijaav0yfg9j-python3.13-reflex-0.9.12 \
  /nix/store/vxdmnrk6cjr6m016c55p6zc0mldszd8y-python3.14-flask-socketio-5.6.1 \
  /nix/store/5c2nabw67dzyfng8b2dqlnk9a3mlqj37-python3.13-aioambient-2025.02.0-dist \
  /nix/store/q6jnzk38x28v3lvplyayzss9qsksw1cz-python3.13-aioaudiobookshelf-0.1.25 \
  /nix/store/k44k3rqxb79sb11md1v8c2zafl0pyyhs-python3.14-reflex-0.9.12-dist \
  /nix/store/8zy1m258m1r8g2k3pij7ffmlbm0qc3h5-python3.13-sasmodels-1.0.12-dist \
  /nix/store/lyxfgf78h97rn6cy2a20w48wb2ga79yp-python3.13-python-engineio-4.15.0 \
  /nix/store/6qds52mvk1xa979s53ykzpizvq975h59-python3.14-tagoio-sdk-5.1.8-dist \
  /nix/store/ap8y7ih2sxg0virp4g5qp48njb3dwprx-python3.14-aioaudiobookshelf-0.1.25-dist \
  /nix/store/mfr4126zrqh4g0b8avn4wwma8pj2xiph-changedetection-io-0.53.6 \
  /nix/store/h5i6zcv2inzp34kf1cbk0lykb730n4f2-python3.13-locust-cloud-1.30.0-dist \
  /nix/store/r2glaijn9axicy2vsi8i3lcmym3xb708-python3.13-nicegui-3.17.1 \
  /nix/store/6qrl0cqc783k9x8bzqcfyjr5vw498bm6-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/6y93gimwyh820vin6s5dn4bq9pk4vd3f-python3.14-reflex-0.9.12 \
  /nix/store/cqd75qkbxx7grmz8p0a9mfmxjpi42zwg-python3.14-nicegui-3.17.1-dist \
  /nix/store/3k67b92rc464prx05ssf94df99787b2v-python3.14-locust-cloud-1.30.0 \
  /nix/store/lk6ab0s8sf4lzlc83k38mrh4jlcmimxb-powerhub-2.0.10-dist \
  /nix/store/5j89q6l39z8acsqhvknvmjcwdyflmapw-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/f6bxxm59wd8wln4h9nbqjk92qy0jgkc1-python3.14-tagoio-sdk-5.1.8 \
  /nix/store/a2k6139747iq28fgwvzykp3i7w5pmpsk-python3.14-aioambient-2025.02.0-dist \
  /nix/store/y2w75lsr3x24aqzs9bf1k5m8pgllgmjp-python3.13-aioaudiobookshelf-0.1.25-dist \
  /nix/store/9kqz9fmw9zzwkcj8xb2f9b287ln3ghss-python3.14-locust-2.46.3-dist \
  /nix/store/9mzr2cpxxr0cp0yhmn5aap8qnjmsjq7p-python3.14-bumps-1.0.5 \
  /nix/store/x5isfpi8dmjlns0128vjz3j159k0p8rb-python3.14-python-engineio-4.15.0 \
  /nix/store/dlnli23szbj3zx6qrpisqbcpckjslya2-gdbgui-0.15.3.0 \
  /nix/store/x8g3kf9qvcibhp495wswc6b3phwwhnwm-python3.14-pyaxencoapi-1.0.7 \
  /nix/store/xs5fj7qz6fhybq5sfjmjhjlpvgcj1ff1-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/5jkrpi25xvc4s0al6jgrkgb2l49z0g0k-python3.13-flask-socketio-5.6.1-dist \
  /nix/store/9vsmymbd8n6j902g88vdylmiyhy0mcf8-python3.14-pyaxencoapi-1.0.7-dist \
  /nix/store/1iyw7m107fs2vmhv3v115x87pmrkj8zn-python3.13-tagoio-sdk-5.1.8-dist \
  /nix/store/pi37qjjvhfj7knz95h3w9wsjj1s4ss3w-python3.13-aioambient-2025.02.0 \
  /nix/store/57yc4vqbb79dz9igk8f0kqcnshvlgmdi-python3.13-bumps-1.0.5-dist \
  /nix/store/d95f6ik0003q3blbh8ry52dqsa4mqvyc-python3.13-nicegui-3.17.1-dist \
  /nix/store/p738h9mapg3r1q75jdn7z2a2g056qg7y-changedetection-io-0.53.6-dist \
  /nix/store/damgxzjzd1y9pg6c46j3780y36rj91im-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/3lx7mnxc3ximndw3bvdrpcf1ji1hpz7j-python3.13-uptime-kuma-api-1.2.1-dist \
  /nix/store/zyz7lz8hlhn3qmzi2qvqmzgiirdn9x9p-python3.14-python-socketio-5.17.0-dist \
  /nix/store/n2sxny4p0p130n1xgfg95b4xdsfb5b2g-appdaemon-4.5.13 \
  /nix/store/g9yj2igk2cr2zvn6a5sv83incsfifrp1-python3.14-uptime-kuma-api-1.2.1 \
  /nix/store/i4l9k4kr1ix01jp6ax7jdgdfcm41g2ja-python3.14-locust-2.46.3 \
  /nix/store/8vpklpgsnvdfykzcx6blvxmv5ahkdjjd-python3.13-pyaxencoapi-1.0.7 \
  /nix/store/m8lhcbhnqa377jff6rclib4bb522hdyj-python3.13-locust-2.46.3-dist \
  /nix/store/hfwhjh1gp0m1ghx2l1n99agsy4bdg0k6-python3.13-python-socketio-5.17.0 \
  /nix/store/gz976si6mp296nkxw9187jxymb97qrrv-python3.13-pyaxencoapi-1.0.7-dist \
  /nix/store/r0p251mpj5rkfa32ydbja5ny84lb8sdb-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/prym4lrfbq3gci41sqb4wfzwqmx25q48-python3.13-locust-2.46.3 \
  /nix/store/0bgrzd3yv1aqg0nb3gflfhgz5m4wqaib-python3.14-python-engineio-4.15.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.reflex
- ttnn-visualizer

  :white_check_mark: 51 packages built:

- appdaemon
- btrpa-scan
- gdbgui
- faraday-agent-dispatcher
- home-assistant-custom-components.sensi
- onionshare
- onionshare-gui
- changedetection-io
- pgadmin4
- pgadmin4-desktopmode
- powerhub
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.flask-socketio
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.pyaxencoapi
- python313Packages.python-engineio
- python313Packages.python-socketio
- music-assistant
- python313Packages.bumps
- python313Packages.tagoio-sdk
- python313Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python313Packages.sasmodels
- python314Packages.flask-socketio
- python313Packages.reflex
- python314Packages.locust-cloud
- python314Packages.locust
- python314Packages.nicegui
- python314Packages.pyaxencoapi
- python314Packages.python-engineio
- python314Packages.python-socketio
- python314Packages.nicegui-highcharts
- python314Packages.bumps
- python314Packages.tagoio-sdk
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- python314Packages.sasmodels
- shelfmark
- romm
- tests.home-assistant-components.ambient_network
- sasview
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- tests.home-assistant-components.myneomitis

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 52 packages built:

- appdaemon
- faraday-agent-dispatcher
- btrpa-scan
- gdbgui
- home-assistant-custom-components.sensi
- onionshare
- changedetection-io
- pgadmin4
- onionshare-gui
- powerhub
- pgadmin4-desktopmode
- python313Packages.aioaudiobookshelf
- python313Packages.aioambient
- python313Packages.flask-socketio
- python313Packages.locust
- python313Packages.locust-cloud
- music-assistant
- python313Packages.nicegui
- python313Packages.pyaxencoapi
- python313Packages.python-engineio
- python313Packages.python-socketio
- python313Packages.nicegui-highcharts
- python313Packages.bumps
- python313Packages.tagoio-sdk
- python313Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python313Packages.sasmodels
- python314Packages.flask-socketio
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pyaxencoapi
- python314Packages.python-engineio
- python314Packages.python-socketio
- python313Packages.reflex
- python314Packages.bumps
- python314Packages.tagoio-sdk
- python314Packages.uptime-kuma-api
- python314Packages.yalexs
- romm
- python314Packages.sasmodels
- python314Packages.reflex
- shelfmark
- tests.home-assistant-components.ambient_station
- sasview
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- tests.home-assistant-components.myneomitis

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- onionshare
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.yalexs
- python314Packages.yalexs

  :white_check_mark: 37 packages built:

- appdaemon
- btrpa-scan
- changedetection-io
- faraday-agent-dispatcher
- gdbgui
- powerhub
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.bumps
- python313Packages.flask-socketio
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.pyaxencoapi
- python313Packages.python-engineio
- python313Packages.python-socketio
- python313Packages.reflex
- python313Packages.sasmodels
- python313Packages.tagoio-sdk
- python313Packages.uptime-kuma-api
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bumps
- python314Packages.flask-socketio
- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pyaxencoapi
- python314Packages.python-engineio
- python314Packages.python-socketio
- python314Packages.reflex
- python314Packages.sasmodels
- python314Packages.tagoio-sdk
- python314Packages.uptime-kuma-api
- shelfmark
