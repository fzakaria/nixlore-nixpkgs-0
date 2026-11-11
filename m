From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudpathlib: 0.24.0 -> 0.26.0
Date: Wed, 11 Nov 2026 14:48:09 +0000
Message-ID: <584685.c6798974055@nixpkgs.nixlore.dev>
In-Reply-To: <584685@nixpkgs.nixlore.dev>
References: <584685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584685#issuecomment-6798974055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584685`
Commit: [`7b956329ae32805af61a4070490bde2edd51a110`](https://github.com/NixOS/nixpkgs/commit/7b956329ae32805af61a4070490bde2edd51a110) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b956329ae32805af61a4070490bde2edd51a110..pull/584685/head))
Merge: [`2a265af2712eacf80d2cddc88e8a3147450b407e`](https://github.com/NixOS/nixpkgs/commit/2a265af2712eacf80d2cddc88e8a3147450b407e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43034956395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/239l7fc2154akjjnr9z93zzdwydzhbzv-python3.13-cltk-2.0.4-dist \
  /nix/store/njgnc69w5n154la9m0g7sqwm5gfwixjy-python3.13-argos-translate-files-1.4.4 \
  /nix/store/4vsljivicviw56mpqcw18gd8cd6v2s67-python3.13-argostranslate-1.11.0-dist \
  /nix/store/6mxb75rkihpa8jyyf5qpwvy58bwqvci4-python3.13-spacy-3.8.19 \
  /nix/store/kx1fsk4a6qzcdb1fr5m5pcs01k71ljrf-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/scfn2i3nb3va43yg9ygl88rc9pydmnhg-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/bbw33mrrxm03va0hryjf1v6igvjmwg3a-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/qamvwm65zzqyhilmfxm0m4chg09bzsn4-python3.13-textnets-0.10.5 \
  /nix/store/wp8bd54ygjlgyxw84scjqjjvsjbyva0q-python3.14-cloudpathlib-0.26.0-dist \
  /nix/store/z2xqc48kfwkpi3mmr59bg2k0lmihq423-python3.13-spacy-transformers-1.3.9 \
  /nix/store/z760pxv8b678gwmdsr27b1nrdln14wq1-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/zin7xqqzf141nfhgs8zh976zxgjzacag-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/5cr2nfr1mkxilipkm3hgqnqd8z40qyfw-python3.13-translatehtml-1.5.3 \
  /nix/store/8vclkaylpn1zdkf31c0f9dmylgkvhih0-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/k3wh43zhznqfwvj7y3agj026flna9iia-python3.14-weasel-1.0.1 \
  /nix/store/7j6mj31nnxwk0v5v0ppfwcbqyqsp6qsy-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/khkl5bra589077bi6n8vl4sj052l7b04-python3.13-libretranslate-1.9.6-dist \
  /nix/store/wd1k9d4lsc78awvym21bmnimdqq1n563-python3.13-fastai-2.8.12 \
  /nix/store/njqg6vmc2lw52lh6lvh94pjzckjc05nq-python3.14-cloudpathlib-0.26.0 \
  /nix/store/471hdjijm58jnd6pmf29jlkvqssmav32-python3.13-cloudpathlib-0.26.0 \
  /nix/store/zz7mr9wipwyv83wfw2cl1vf5snk4hm1n-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/743sydf0g1syj3921kid1y7bbmp15mf7-python3.13-pysbd-0.3.4-dist \
  /nix/store/9494jmi3bw7j9ijyqkcza90wb3sr27ww-python3.13-spacy-3.8.19-dist \
  /nix/store/1gqaca20iqip8p7bs1lyni0w8jb69lq1-python3.13-textacy-0.13.0-dist \
  /nix/store/vhdss9c73zqa2plyx4mw8hrmxcrfzxjh-python3.13-textacy-0.13.0 \
  /nix/store/a1zhjqv1i5n64kdiml019n6wzh6d8wwh-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/0p470a71bnld1rzgl8pj1pgjnbk2p282-python3.13-weasel-1.0.1 \
  /nix/store/ix64gw926xj039gcfhvd88cw7q2d735n-python3.13-libretranslate-1.9.6 \
  /nix/store/p737ykw5bcf291012rddp60arvp9w6vv-python3.13-argostranslate-1.11.0 \
  /nix/store/adn3nqczadb6yv03sqyjrrk7nifhgq43-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/96djzhml8zqmgan1808pd2aqnfjsd35s-python3.13-weasel-1.0.1-dist \
  /nix/store/b87gcfh0qfnk4g6xzw2nrngy25652iw2-python3.13-fastai-2.8.12-dist \
  /nix/store/mqyrjs3mkiaimaqllz37s2hdpfgsbc5w-python3.13-translatehtml-1.5.3-dist \
  /nix/store/aj88zba30q6d006wn400m2qss1y4pjfc-python3.13-pysbd-0.3.4 \
  /nix/store/i0zbwc5kxxf3hc3y24iwx9l1ma5adc8l-python3.13-cltk-2.0.4 \
  /nix/store/2f85hpiqqklcgb0s4s6h1y5a891h40nl-python3.13-cloudpathlib-0.26.0-dist \
  /nix/store/92s0kpsapxv7n0c9l56918491pwm7jic-python3.14-weasel-1.0.1-dist \
  /nix/store/a7spgjrgv1qlyfvxcmqrfibf1zbkrqx0-python3.13-textnets-0.10.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzfnz3bxnzvyqm68gcn0zclp16y7nlnv-python3.14-textacy-0.13.0 \
  /nix/store/65jjkr4xw2c5ia2r4xzfjvvmchfprnai-python3.14-weasel-1.0.1 \
  /nix/store/7sqmhf6wdb28rvxkkfw3rsdzaab1ga4w-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/4rvdq0kpx7qxqrj4m5pgsjrc2sldxnxa-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/cbgqxy3lxvwxsvaqdzxzhfamhwbw6qfy-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/bsd24nq6q6fwgwni3kl4lb47qzkbv980-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/v0s3dcrvfpwrma6vgf9xv3xrdvl7vcqs-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/qqhrd5d8qrf32d26ah9wwyzrw1dx4fsz-python3.13-textnets-0.10.5-dist \
  /nix/store/k0d7mw65j0fgcvzbgjh8vckvy9pwf0n2-python3.13-cloudpathlib-0.26.0-dist \
  /nix/store/qc302k0dknwfpx20nd14br3hz9vsl78a-python3.14-fastai-2.8.12-dist \
  /nix/store/z7dijwpg38pl3x0jq21a1wn1viim5h0g-python3.13-spacy-transformers-1.3.9 \
  /nix/store/3r2jsb8pfi1hn00a4qs2jrkf2w766j05-python3.13-fastai-2.8.12 \
  /nix/store/4i9129klk2rnii0kj30mnw5ma163fyc6-owocr-1.26.8-dist \
  /nix/store/mv7bdwiijfl3gqgclwp1fyhy1lj6r943-python3.14-spacy-3.8.19-dist \
  /nix/store/p908dpa9xcxyrjijwc7rw1gir30jlvdf-python3.14-libretranslate-1.9.6-dist \
  /nix/store/dqnnvr5bvjr3rvk003z9d1lddwd9yni3-python3.14-weasel-1.0.1-dist \
  /nix/store/nsn6h0pfvjjx8s6agxanlirm00vva8b2-python3.13-spacy-3.8.19-dist \
  /nix/store/fb4sbgbjb4i39xcrxarhj4dnarv0anqz-python3.13-weasel-1.0.1 \
  /nix/store/k79qs86dp6pr64ghislxambpzf146ggv-python3.14-libretranslate-1.9.6-dist \
  /nix/store/762mr1p2l6fl4ny8p6yy5kiq432f3l8z-python3.13-textacy-0.13.0-dist \
  /nix/store/y7i0dy95da96r7pdmszhkb6mjcbnn5lp-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/1p6xljsxvpwcvbbw8gwsjwvnk8lmwrr8-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/y48v74d52p135qj9c7s9931d2grmjwar-python3.13-cloudpathlib-0.26.0 \
  /nix/store/hbyvws2hhhqc23x1q98gn0mlxga90z5g-python3.13-translatehtml-1.5.3 \
  /nix/store/0lblbv2pwax6r1raw5imvj3dihwafmm3-python3.14-cltk-2.0.4 \
  /nix/store/92sz432jnq227kjm7nrd5b0d1h4rv8jr-python3.14-argostranslate-1.11.0-dist \
  /nix/store/vbjrsvdyxfv8irj845zb4nv0kxfdispf-python3.13-weasel-1.0.1-dist \
  /nix/store/i02aqnq1dh1mxbjgpai3yiiizk8hgcn8-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/4i7ndl8zxam7qn71s79drn8czprnzj5b-python3.13-cltk-2.0.4 \
  /nix/store/a4ys0sxiy3204igvjdk83ga83v7ml4m2-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/wvfivpdrg1k798z7k156hlri3xhndlj5-python3.13-textacy-0.13.0 \
  /nix/store/69b291wdp31mfyjqlb34czs7jiz2im6p-python3.14-argostranslate-1.11.0 \
  /nix/store/1111jiahak2bg0f667rzq0rrjxprycgz-python3.14-textnets-0.10.5 \
  /nix/store/3ik8gwrdcgh280fs1cpw490k660mkxzf-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/l8l63kpanfbzxhfy4yq4yic0c7zlw47d-python3.14-translatehtml-1.5.3 \
  /nix/store/6bqp9bqn41hpzxm0ww9if2ax3kpivwjk-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/pnzvkhw4hpzv83pw3djksb1cw6ys06dx-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/kc18mhgphhnqwr23am9vpikxi6h0q0nh-python3.14-cloudpathlib-0.26.0 \
  /nix/store/558vczvbbqdr55swwss7cq0q7fs6lyal-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/3gwl5j1pbh21nhcj1df29bd3ra2vj8q6-python3.13-cltk-2.0.4-dist \
  /nix/store/d8s0n367jrzb3irdf24k20dn5v6xf5sf-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/204gxqnnrjny0z7vhjrvyjh3i8fw5i7l-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/57sn1kmnhkq5yzg40y1iq6xm9gqg81ah-python3.13-fastai-2.8.12-dist \
  /nix/store/4qasss7k1r44yjdbplczwla0ww98i65q-python3.13-pysbd-0.3.4-dist \
  /nix/store/byp2bhic8mlr3phq598rw37z83al9a7g-python3.13-libretranslate-1.9.6-dist \
  /nix/store/zyw1kk4mfprrmnq7ajv7nmn4lrg9wfr3-python3.13-textnets-0.10.5 \
  /nix/store/xfg9ldnp9wc2kjqs8g6mkcxvg0sf4153-python3.13-pysbd-0.3.4 \
  /nix/store/gbkymml5dv357ayv5as2zndrh163hzy3-python3.13-spacy-3.8.19 \
  /nix/store/7v09l9n3xswz99r1hrrgdrqqdp9004az-python3.14-textnets-0.10.5-dist \
  /nix/store/786k44wb14izbl75vcw5m4cc0lw36kww-python3.14-translatehtml-1.5.3-dist \
  /nix/store/mvl83515xyn2cihi8dg25wlwnrjg9kh6-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/zv8sk51dxlw4qgwlb3w5291kdipj4ynh-python3.14-fastai-2.8.12 \
  /nix/store/lrcggxmd3zkvdr541v96gywl8p7bi8zs-owocr-1.26.8 \
  /nix/store/plncqz3gj59bki1zw358gv0qvlmmyq4c-python3.14-argos-translate-files-1.4.4 \
  /nix/store/0dnifggy6g5z5g600b6yfw4g6ls1b6v2-python3.13-translatehtml-1.5.3-dist \
  /nix/store/l0js7rr85kzg10qb4wyikl3jgib2y8y8-python3.14-libretranslate-1.9.6 \
  /nix/store/9lb9jg57krr33kmi4ww7rvs9laml2wrv-python3.13-argostranslate-1.11.0 \
  /nix/store/mynznh3b17h89xkbdi5vyv53h7qrd5ga-python3.14-pysbd-0.3.4 \
  /nix/store/pf4810bqcnanly5bb3771rqvwfpncjg3-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/fyixc465wh662x39yr62024lhk8fcgpj-python3.13-argos-translate-files-1.4.4 \
  /nix/store/144zmkfpgmfq1m18nrmnh9w332vp9k09-python3.13-argostranslate-1.11.0-dist \
  /nix/store/c4s6y469g8wvvv9kv6kvmis6867yi7rw-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/888jb8fsgqj1jrbj5i6mb5bnyhp96zn4-alpaca-9.2.5 \
  /nix/store/krhmcmqqp8maiaqx9j33a74bd3xp3b3y-python3.13-libretranslate-1.9.6 \
  /nix/store/vw0d2s6jgqh9nmz0ippb092zgmwai5ib-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/qr5njkanw7p7jfjywqwymmcvd2hhzc53-python3.14-pysbd-0.3.4-dist \
  /nix/store/jn2wabngk2zdcrmk2mrdkmdj5is59l78-python3.14-spacy-3.8.19 \
  /nix/store/3xddf7bvqdk88cj4zppv751dsp5229c0-python3.14-spacy-transformers-1.3.9 \
  /nix/store/hwf05dyyn7aw1wdxigbj48bvnxz7skwy-python3.14-libretranslate-1.9.6 \
  /nix/store/hs57cyv0rq7f9kcrbb2r3lg439nyyxl0-python3.14-cloudpathlib-0.26.0-dist \
  /nix/store/f9zbi2yqxxkhmpw82z8dmd60rk9ldjkp-python3.14-cltk-2.0.4-dist \
  /nix/store/4pvvnvvlbcl2mvwkacx656y2jnp8rwsv-python3.14-textacy-0.13.0-dist \
  /nix/store/fqlxx9wls61sj59qscsnl3z9xs56z45c-python3.13-spacy-lookups-data-1.0.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gxk5agfj3v9swfw2c90fkic3aspzlp8-python3.14-translatehtml-1.5.3-dist \
  /nix/store/i5wc6xfn5lb85lqafibmrjshaqy5x7hb-python3.14-cltk-2.0.4 \
  /nix/store/n38y0xx65l9fnrq8702c0chbk7a18fmc-python3.14-translatehtml-1.5.3 \
  /nix/store/182jsf4yw7hwprr7h4r68skg1ygkd1v0-python3.14-libretranslate-1.9.6 \
  /nix/store/4q704rg2gv5awp6abk3zxpcrvdpfh65b-python3.14-pysbd-0.3.4-dist \
  /nix/store/9kh77723ac4wvmsc8m65w2dr1kakz1i0-python3.13-weasel-1.0.1-dist \
  /nix/store/dbkz9fwy8vknj8lc0nza05zh4niwbkv8-python3.14-textacy-0.13.0-dist \
  /nix/store/20w8a98rnrszprh8k979a5ykd71ndf56-python3.14-spacy-3.8.19 \
  /nix/store/rk3fqfqai5d0nq83wvcws7m2jh8zp93p-python3.14-fastai-2.8.12-dist \
  /nix/store/i13gsb5kcwgdywxdagpf3kkafacj7ip7-python3.14-spacy-transformers-1.3.9 \
  /nix/store/ihf7gcin38mnkcq87lp2ah0m44yjhr8a-python3.14-argostranslate-1.11.0-dist \
  /nix/store/90bpzk92g864g54vy1lhfiqkcy3sb6l0-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/8jxn99jnq4ylwmyx9wi40w3b2gvvzwlf-python3.14-weasel-1.0.1-dist \
  /nix/store/nwkwdkkx6ksvikbgyrdk2yz8k82zyvka-python3.14-cloudpathlib-0.26.0 \
  /nix/store/icqh418q8424bfpkg04h74na23sj91kq-python3.14-cltk-2.0.4-dist \
  /nix/store/yd2dzdwgaxbpad07fkmn2zisk18mgxrw-python3.14-textnets-0.10.5-dist \
  /nix/store/i30vgvvz3c4qq0inszarl3pm9j6ag4x2-python3.14-libretranslate-1.9.6 \
  /nix/store/7dypqr4s972adwm8qlj2px13wm01v60s-python3.14-argos-translate-files-1.4.4 \
  /nix/store/xc8iv1lh8iipbjqrwa8gs2rjac8vhnll-python3.14-cloudpathlib-0.26.0-dist \
  /nix/store/xizp3vjwj9n79jmnaqlhp38813vhvzka-python3.14-libretranslate-1.9.6-dist \
  /nix/store/8yw59b4qszh8kh8b5dfsc2gnjqxk9b5l-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/dx11r3gp5sxbb46zrrjg9264gdw837x4-python3.13-cloudpathlib-0.26.0 \
  /nix/store/yi7djm6by3lk6m7816b8swpa8qwp3ci0-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/v16kmh7fk34ajp9i13yd2rlmrrkvbkg7-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/q11pj1asfv2briwi5h6a7iy8gcpkkf8b-python3.14-fastai-2.8.12 \
  /nix/store/4m39bingdzgsr5zyk2ws8l21m4d12xph-python3.13-weasel-1.0.1 \
  /nix/store/xkcqpkdghm10x53cysv01fcl9r4ym28b-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/fvg1hly4jbiq8qna0wgaifm463d03fxm-python3.14-spacy-3.8.19-dist \
  /nix/store/j0vn9yh3j1ibbdazygvdddyazni1vm3n-python3.14-libretranslate-1.9.6-dist \
  /nix/store/0xpqnvws1r3b2x7l9j8k58m8dw07nq98-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/8rrpd1ww3j23hmp94wn1ch37szzqdgq6-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/sd648rjbi28azqj3s493vxllhi2s4nr0-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/3rhdr8cpv6a2b8v5k4zf3m1bf85kqii9-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/cmxv6xa752jwpxc62j4g4n8k9qdw9kab-python3.14-argostranslate-1.11.0 \
  /nix/store/1d493g8xb52zpblm61i00br13l43lswc-python3.14-weasel-1.0.1 \
  /nix/store/27pvdj3sqn3j4xp3wda7sckyrajxzfxi-python3.14-pysbd-0.3.4 \
  /nix/store/nhpd7j4lk72wfhdw1hg1khh2gvyy5xmv-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/5j4wd3pjq0jdcvq4jagdsikwws8aaj35-python3.13-cloudpathlib-0.26.0-dist \
  /nix/store/dddvv2ikwgwk4llqrlwwv8jjlk4xcqxm-python3.14-textacy-0.13.0 \
  /nix/store/3byp67znmgxqv91dj2gnsqlnl2v4qvk7-python3.14-textnets-0.10.5
```
---
### `x86_64-linux`

  :x: 18 packages failed to build:

- libretranslate
- owocr
- alpaca
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.libretranslate

  :white_check_mark: 19 packages built:

- python313Packages.cloudpathlib
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.fastai
- python313Packages.defeatbeta-api
- python313Packages.cltk
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.libretranslate
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.cloudpathlib
- python313Packages.textacy
- python314Packages.weasel
- python313Packages.kokoro

---
### `aarch64-linux`

  :white_check_mark: 37 packages built:

- owocr
- libretranslate
- alpaca
- python313Packages.cloudpathlib
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.fastai
- python313Packages.cltk
- python313Packages.kokoro
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.defeatbeta-api
- python313Packages.spacy-transformers
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cloudpathlib
- python313Packages.libretranslate
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.kokoro
- python313Packages.textacy
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.libretranslate
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.weasel
- python314Packages.textacy
- python314Packages.defeatbeta-api

---
### `aarch64-darwin` (sandbox = true)

  :x: 15 packages failed to build:

- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.libretranslate
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml

  :white_check_mark: 20 packages built:

- libretranslate
- python313Packages.cloudpathlib
- python313Packages.weasel
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cloudpathlib
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.libretranslate
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.weasel
