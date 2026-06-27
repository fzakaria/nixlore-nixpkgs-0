From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.34.24 -> 2.35.11
Date: Sat, 27 Jun 2026 15:21:26 +0000
Message-ID: <536046.c4818747319@nixpkgs.nixlore.dev>
In-Reply-To: <536046@nixpkgs.nixlore.dev>
References: <536046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536046#issuecomment-4818747319
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536046`
Commit: [`7c63868ac22eac746f5207044eaa56c74a54fd44`](https://github.com/NixOS/nixpkgs/commit/7c63868ac22eac746f5207044eaa56c74a54fd44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c63868ac22eac746f5207044eaa56c74a54fd44..pull/536046/head))
Merge: [`9e1d757f640d3a2d6c7b4e037da174faec0faa5b`](https://github.com/NixOS/nixpkgs/commit/9e1d757f640d3a2d6c7b4e037da174faec0faa5b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28292176475/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hiarmdj47rbwkbp2pb44mh46w1gzvf3c-aider-chat-help-0.86.1 \
  /nix/store/ndma8m6np4r3jhryi8n9fmf8srjn6rvv-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/7a0dfh9rk8gigsj058vzqkjg2kxzsbs9-python3.13-llama-index-core-0.14.19-dist \
  /nix/store/3n3ra1d459m4pcnldlvvpwp80qs2vblk-python3.13-llama-index-embeddings-openai-like-0.3.1-dist \
  /nix/store/md31qcqnb0ba6r5szghjj7phx021lbsb-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/8g4jvbcx8gx2kcwkywaq6s404nk721az-python3.13-llama-index-graph-stores-neo4j-0.7.0-dist \
  /nix/store/9rzcpkmsw36sczq0q9nd0cbx7911vkpa-python3.13-llama-index-legacy-0.9.48.post4 \
  /nix/store/d02ibfhkqca31x2djpm3r3dxbdkx8x90-python3.13-llama-index-embeddings-ollama-0.9.0-dist \
  /nix/store/zbx6y817bf20n7gbb0jp34nqdxd1h1fm-python3.13-cltk-2.0.4-dist \
  /nix/store/43zgdnpvn5q3a7ymv405br1xyigs6i82-python3.13-llama-index-vector-stores-postgres-0.8.1-dist \
  /nix/store/1rrpyz648njxkjdh41r128fa0c1vwyri-python3.13-natasha-1.6.0 \
  /nix/store/jg9d95zbh9aic0pz3ljcxi855hnxdj07-python3.13-llama-index-embeddings-huggingface-0.7.0 \
  /nix/store/pkz1dipwc4lwy7qv4b3s4dw37s0w3hhj-python3.13-textacy-0.13.0-dist \
  /nix/store/2vlpgvskfcd641lqmlwm69r4h98l7k6p-python3.13-llama-index-legacy-0.9.48.post4-dist \
  /nix/store/va03h4qyayxq28m2s18akpjsjrj5cq85-python3.13-llama-index-llms-openai-0.7.7 \
  /nix/store/99kiwshr8fl2fspws7lsbd95wa4hihdg-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/39szbic49a6b2l0cb3z31zigg2pw59ji-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/b2r0dpd40bsw1vx0pdwjny9d33bavp43-python3.13-textnets-0.10.5-dist \
  /nix/store/xv83dcmq38nzln42vn9y1ik31bh7nf0v-python3.13-fastai-2.8.6 \
  /nix/store/b3k3skp56vc72jn52ic6cz8a48h63gng-newelle-1.4.5 \
  /nix/store/qaz3dyn5bz0nfvdq6d2h24cqc07bbfx7-python3.13-fastai-2.8.6-dist \
  /nix/store/1gy77ccz38imhmkyfh4ax2db734diyd6-python3.13-llama-index-cli-0.5.7 \
  /nix/store/96cprnkij24ir382w478gic39rrnad3m-python3.13-textacy-0.13.0 \
  /nix/store/dni4f4j72rhfhwjs4l8i6l4k6mrzrg21-python3.13-slovnet-0.6.0 \
  /nix/store/1a21gw0daki9cyjvxh3abzpalsrfffpb-python3.13-llama-index-embeddings-google-genai-0.5.1-dist \
  /nix/store/2b6j64dlk79g0q4hq2g5aic2lmfm5p7x-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/wgkrr2az50kizvzc6j5ss9hnpigxkbll-python3.13-gensim-4.4.0-dist \
  /nix/store/bnxh7mjd76a06y9pl38rfgpjhp59h8bc-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/a25p7dlsldmw8fdbn0y6fdkkwhc0g9wc-python3.13-llama-index-embeddings-openai-0.6.0-dist \
  /nix/store/9fwh81f0jyqy5gkd9z7rylzg0dmyh1gy-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/lfbgdkv36fjkgj2agmsw92ck6n9lasiy-python3.13-llama-index-readers-file-0.6.0-dist \
  /nix/store/k6f61f0aa0ih2wpb3dbvvhc3gkv59b7w-python3.13-llama-index-vector-stores-qdrant-0.10.1 \
  /nix/store/shyc8v55zdlibglxzqs4sh0nbic6bgal-python3.13-gensim-4.4.0 \
  /nix/store/nkjsnxwizh7vkk3372pqii19953gh4mw-python3.13-llama-index-readers-database-0.6.0 \
  /nix/store/xda6p9d3pj3f10zq1xhl5dk7cba3gjri-python3.13-argostranslate-1.11.0 \
  /nix/store/wjqgwim3js4gqar0kslr6hnrqkppl9gy-git-remote-codecommit-1.17 \
  /nix/store/1srg0lyb7vj1gzmik7d58176llmnxpwb-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/9wy7c4wnfjvazz8vq2x63cbznnw457sb-python3.13-natasha-1.6.0-dist \
  /nix/store/q0jcvjd7vk68m1h0a4in383hqlqid5xg-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/yqy87lnjnylkgmwvh4dfvjh9kh9xw88h-coqui-tts-0.26.2-dist \
  /nix/store/wg5h4na7wzj3dwdlkq15ir4f8bysabhy-python3.13-llama-index-readers-weather-0.5.0-dist \
  /nix/store/478p2ygzp99ashfyxppw4vym1z76rrbi-python3.13-textnets-0.10.5 \
  /nix/store/7abw3qz8njgdnnzfj6k6zxj9sxv155lk-python3.13-llama-index-readers-json-0.5.0 \
  /nix/store/anc8flx9yi9nky1187qgvcx47w2j7cj2-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/mv6cwdvivvqif6rhmfd0jn0rf2iryaa4-awscli2-2.35.11 \
  /nix/store/mx9gbfdxafcfdpqbqqc3gqq1y5nfhhk3-python3.13-slovnet-0.6.0-dist \
  /nix/store/70wcgw78idyrbqrxcn1w602707zxcd4n-git-remote-codecommit-1.17-dist \
  /nix/store/fia6rfhgrl5gpv2hrh9j95fa9c051g5j-python3.13-llama-index-core-0.14.19 \
  /nix/store/ry1vgvssxmms3y6w7z9ib8aw3vw9zk16-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/bmfhd2snaqsacvh0cdl0yp80qrc8yl3k-python3.13-llama-index-vector-stores-milvus-1.1.0 \
  /nix/store/1f8hh9b19g9cjjkqc8n9ca7bb5jl7g48-python3.13-translatehtml-1.5.3-dist \
  /nix/store/7axjs23rw6qhb1as77yyfv7h79amifab-python3.13-llama-index-vector-stores-faiss-0.6.0-dist \
  /nix/store/h6iwmz7g7n2sp6hympzavl87zfi3fg6w-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/bia0hzd2f4jnqz15l05hdxwaiqsj1ixn-python3.13-bpemb-0.3.5 \
  /nix/store/ga9a98b08w4r8gyk2b1749i584b7wmch-python3.13-argos-translate-files-1.4.4 \
  /nix/store/n9i39zjf9i7ax7n0vr6xj4wd1vaxl24q-python3.13-llama-index-llms-ollama-0.10.1 \
  /nix/store/j91w559b4v8bca3rwlcdr6bvb8xpc7dx-python3.13-bpemb-0.3.5-dist \
  /nix/store/kjrb5w3fixwxkq00vlm7spjlv9ww26kn-python3.13-llama-index-readers-twitter-0.5.0 \
  /nix/store/p026vack8w7bjdvdf0pfbcv1i9kzwl77-python3.13-llama-index-vector-stores-faiss-0.6.0 \
  /nix/store/mrk2fn5nmgvlncldq5mafbkqhmk7wj4d-python3.13-llama-index-cli-0.5.7-dist \
  /nix/store/xf5y3crk3vbxkvby88i31n0ii4yk229l-python3.13-weasel-1.0.0 \
  /nix/store/7071p0vxpxvnap3whr9dgvhz1fb983k0-python3.13-llama-index-readers-twitter-0.5.0-dist \
  /nix/store/ls62vq60nj2gzpw8vvjcn4lhsyp4fsgs-python3.13-fuzzytm-2.0.9 \
  /nix/store/rf6b2gmm2qp6yzrp7yz1xhfac3a3mw8p-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/ds2cxk0fn2vfcqqmzrkg8szbiv7iydnf-python3.13-llama-index-readers-txtai-0.5.0 \
  /nix/store/fq5md8v8bh2m1n5v7iqr05ppbsmd5gc0-python3.13-llama-cloud-2.9.0 \
  /nix/store/693rkhy55mh155qzdmw0g8qivvhk0jzy-python3.13-llama-index-vector-stores-chroma-0.5.5-dist \
  /nix/store/2z1h2dfk79fgf6cnpnfwhp2c613bz31d-python3.13-llama-index-readers-weather-0.5.0 \
  /nix/store/5ayzazfz607iilzi085xqi190ycqgrhk-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/4fyl9fg7dwfqbx8i742vj4kfhbvhb1bd-python3.13-llama-index-embeddings-google-genai-0.5.1 \
  /nix/store/g1b29igh8gsv75ip2inh2kgz33abrpla-python3.13-llama-index-readers-database-0.6.0-dist \
  /nix/store/xrg6ii188ah4v4c563biwj5nrqllpx03-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/75i376r98k1qr4wxxlyviwixxf7bjh9a-python3.13-llama-index-llms-openai-like-0.7.2-dist \
  /nix/store/h65y8rs6kpq59y1c6c3r30ax2w85ibsw-python3.13-llama-index-graph-stores-neptune-0.5.0-dist \
  /nix/store/f9niwdii182wlmqngrpvm9q2bvf7zz5a-python3.13-llama-index-vector-stores-chroma-0.5.5 \
  /nix/store/5ixfvdkh61xka1qb53s5smm62gd718pr-python3.13-smart-open-7.5.0 \
  /nix/store/xbmhpclr661yhdazsbimml40w9a6xj1d-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/wxbxsq994sm8md1v84gx6j685d5bq006-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/2k8858p6z0q7q7avq5lmvbqazqb5d9x5-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/cbm6cd7vv7dy73jgal4qqdwyy5s2wl19-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/ppdwhj2jn321sf2w09c6p1d3cl0prlfj-python3.13-llama-index-embeddings-openai-0.6.0 \
  /nix/store/hyj54fm2pzrygxn4k8b7522hk4n6n0jv-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/4racm5zngf12iww2y4x1a2vwij03b8aw-snakemake-9.23.1-dist \
  /nix/store/pc1qzr7nh4p7y0wxsff7pmnlzzn5rawx-coqui-tts-0.26.2 \
  /nix/store/551d1banvb88fwgmid2gzddq8gb6nlh1-python3.13-llama-index-vector-stores-postgres-0.8.1 \
  /nix/store/lzvy581jgg62wkiarj5jcgid3rxja4ck-aider-chat-help-0.86.1-dist \
  /nix/store/w5r305d9ay5z55ja4cl31rc0cz5mvr73-python3.13-llama-index-readers-file-0.6.0 \
  /nix/store/61104xrgxhfnpjp0sgmdgwp8cbvam2lm-python3.13-llama-index-0.14.19-dist \
  /nix/store/r9bnrs4rfcyxqlcmnfp8000pa1mp45zs-python3.13-spacy-3.8.14 \
  /nix/store/wsnka9yqmamy0nzrwz2gjizl0qhhhxj9-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/1c69kz0s7byizchbjxja9lzrsjqgpa5d-python3.13-libretranslate-1.9.6 \
  /nix/store/s8m7101ag4az0rfjk6zqyfrmq90bihld-python3.13-llama-index-embeddings-openai-like-0.3.1 \
  /nix/store/6x1vwhg6qgqdsizyzhgfg8x37h65xv8j-python3.13-llama-cloud-2.9.0-dist \
  /nix/store/rnd61qasi7898g6764jvgrm8p1llarf8-python3.13-llama-index-llms-openai-0.7.7-dist \
  /nix/store/x2cd1v5av54chv6jdqlna9gs9ah9j9py-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/fravcw0sawgrb75yzlnqjwa3a5yq0j4f-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/jag6793lfz4gsl0mi86plg16669n9j4j-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/x5666alzlxkbyp9qak5bkvyim3fb3a78-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/56c636bhsny6yp93pcnk939as3ks08bz-python3.13-llama-index-llms-ollama-0.10.1-dist \
  /nix/store/fyj7wlnakpjx10a9hzww3yslyhpra97v-python3.13-libretranslate-1.9.6-dist \
  /nix/store/19zhfa7wv6bkv11c5ixih5gdjghdbhcw-python3.13-cltk-2.0.4 \
  /nix/store/kxi09dfcg4v3fq5fc3qs1lzy4s8yzq35-python3.13-smart-open-7.5.0-dist \
  /nix/store/9kqydmzp1dkdmsslhxykn6gij1dcw6ng-python3.13-spacy-transformers-1.3.9 \
  /nix/store/077pq9qww05wi5xhva0fmy6rhnp60ky4-python3.13-llama-index-llms-openai-like-0.7.2 \
  /nix/store/y620diz0sph6xa9qb08j42xdm9lwcm65-python3.13-llama-index-readers-s3-0.6.1 \
  /nix/store/8f4hyzmfcy7wvxifyqkss8x122fbn2wl-snakemake-9.23.1 \
  /nix/store/ypqsa7qccp1mf2lllgw9xdrpf37mgkhj-python3.13-llama-index-graph-stores-neptune-0.5.0 \
  /nix/store/1rlfssqnnsvny42drbjipkb45jzcr3j7-python3.13-llama-index-vector-stores-milvus-1.1.0-dist \
  /nix/store/m6h5vk585rqp4jlr678j1m0l10azkhbs-python3.13-llama-index-embeddings-huggingface-0.7.0-dist \
  /nix/store/cdc4inq85ykk50jpdk4z17xnya7r1qhc-python3.13-llama-index-readers-s3-0.6.1-dist \
  /nix/store/w989ir00b2yvqx3vpbh2q5pj67gf82fg-python3.13-translatehtml-1.5.3 \
  /nix/store/8v5hxjsb2achnbp82pwr22crlv30yk0d-awscli2-2.35.11-dist \
  /nix/store/x30wpfksc5y8dqz9zp5iddaysjgwnlhv-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/wkjm4aahd49gdawcd7774pd84r6c7bcy-python3.13-llama-index-0.14.19 \
  /nix/store/h3j7gqxnhcf92x8rr52j34a65r65h9iq-python3.13-llama-index-vector-stores-qdrant-0.10.1-dist \
  /nix/store/w1wpj0smn1xvfrw77ai618a4d86pfgjx-python3.13-llama-index-readers-json-0.5.0-dist \
  /nix/store/gxvm0djknzrirj4zr2rnf5sxk9j8lnnf-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/49qp0d1dnwxf5cbq1pnxww2sax67b70b-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/amn2a8k14s25ify7yzmamlg641zvn97g-python3.13-argostranslate-1.11.0-dist \
  /nix/store/649jybc5wlwfkypcbyqw3apgxdqc8ypw-python3.13-llama-index-readers-txtai-0.5.0-dist \
  /nix/store/z1ddv1cfaxyyp50fvbx721pdk4m0wc7v-python3.13-weasel-1.0.0-dist \
  /nix/store/glf9ivgylqlxvx9c3dwgfm7d1qrqaff1-python3.13-llama-index-embeddings-ollama-0.9.0 \
  /nix/store/9i0fjvmsb2q2nk566bpwlp2k28vjrh3s-python3.13-navec-0.10.0-dist \
  /nix/store/4f1l7i2p9z6pzqmfmpbvm1bg6c3674y2-python3.13-spacy-3.8.14-dist \
  /nix/store/2jdx0y88yw2yn2rfcljaybi3qkcp09zd-python3.13-navec-0.10.0 \
  /nix/store/vh6gjadg65v88j6fbqzrh1njp2xsg5l9-alpaca-9.2.3 \
  /nix/store/zcrvyama64zzfn4kw9hws0507zl1a2xc-python3.13-llama-index-graph-stores-neo4j-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wx2ljmggijpygx5xpwvz6ff6ydxpzs6q-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/pn9pwfms6c1ghw9h5zgy4yphmxb5i4nk-python3.13-cltk-2.0.4-dist \
  /nix/store/d5xzpr390b3d7j4nr9ag1jjynh2cmb9z-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/3m6gqs10a8ssh2pqcswcpxdhdri2ynij-python3.13-llama-index-embeddings-ollama-0.9.0-dist \
  /nix/store/m62c84f9jr2kaj50vq9fxndxysw6iwq1-python3.13-bpemb-0.3.5-dist \
  /nix/store/2y19pwrfclj4l4bg4z42rk2f25zrn90d-python3.13-llama-index-readers-txtai-0.5.0-dist \
  /nix/store/0yr2hqym12k8rf9gmzwnmxfi6zzkjfzw-python3.13-libretranslate-1.9.6 \
  /nix/store/imncv5id1i5z66cq0s6jn4zzwz42rpd0-aider-chat-help-0.86.1-dist \
  /nix/store/6g46g3v41ry1cavg1vxbrnl71r1nvsfq-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/g1a391ji58gxf8p6h4mw346ycz3ns29h-newelle-1.4.5 \
  /nix/store/46f6ibdckilkwqn7xwanwi61qp7idviz-python3.13-gensim-4.4.0-dist \
  /nix/store/rkgw9h2nvliipbri6cwz5p2y0d3ia3f2-python3.13-llama-index-embeddings-ollama-0.9.0 \
  /nix/store/2j6pdd87dx4p7lxjr5hj40fc5g82srpv-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/sfzd85f5g12lfl10fnn8v8rg2b1ks1w2-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/7a08snshafh038yrdd07cxv8sbmm1h7c-python3.13-llama-index-vector-stores-faiss-0.6.0-dist \
  /nix/store/rvr4fvfnpyq73zzcmmspkidb4qvwa6zx-python3.13-spacy-3.8.14-dist \
  /nix/store/7cgp3ck5ps9hcykncjrgip30vjqyp9cv-aider-chat-help-0.86.1 \
  /nix/store/w40a71nva3zka5gq4s21zm613k9r4a1w-python3.13-llama-index-graph-stores-neptune-0.5.0-dist \
  /nix/store/ki2fhipxaimb1mg5d3qla7d54irjvxdz-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/k8cyxw54pn5hxh531ck7gg0igr55pwg2-python3.13-llama-index-embeddings-openai-0.6.0-dist \
  /nix/store/ghp1s1ra2r2hhl68fw3bl6w573zd6mkd-python3.13-llama-index-vector-stores-faiss-0.6.0 \
  /nix/store/64zi9k02dpf8r3gnjqm5ajlfyms1kgbb-python3.13-llama-index-readers-database-0.6.0-dist \
  /nix/store/ipd9g9hkx7jpr96z8b89xc937rsz92rl-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/bmlqmq1w8zg95isiv4kl2y8hd395f2vy-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/kab16dk4xx4qxd5ms15xk43iv88kwzsy-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/p2lgi8kahff9d4a89qq5nacmzgf4qr3d-python3.13-llama-index-readers-twitter-0.5.0 \
  /nix/store/9fmwjv9f1n1yyi6rs9qs9rr4a5488cp2-python3.13-llama-index-readers-s3-0.6.1-dist \
  /nix/store/1z9jmjv05acjl1zk00sqb7jjy6ycr2j6-python3.13-llama-index-embeddings-openai-like-0.3.1-dist \
  /nix/store/zdf9r1l676v311qikrnr9yh3b4grq5y8-awscli2-2.35.11-dist \
  /nix/store/albjxpckinch38s6ha76ldaz76y98836-python3.13-llama-index-readers-file-0.6.0 \
  /nix/store/jbvszh144fljxxqkxv02azdyf77zgzz4-python3.13-llama-index-vector-stores-qdrant-0.10.1 \
  /nix/store/3c2wxw9dwf9x3d35lhw21rn7qp0l30dr-python3.13-llama-index-embeddings-openai-0.6.0 \
  /nix/store/1x9cdh6y0rl38qf440xz7ks36m6xvp5j-python3.13-bpemb-0.3.5 \
  /nix/store/fyl93svbffn08c094dlsv14b5bbshjhr-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/49hp33zww41n9a0rj1h50cvxrs6i2lpl-python3.13-llama-index-cli-0.5.7 \
  /nix/store/7jbglpl42vxmlzs24vy5zg0xpsydgll2-python3.13-llama-index-readers-file-0.6.0-dist \
  /nix/store/8azjblv2mrhx8qaahqmb1cmr2vzd4bq0-python3.13-llama-index-llms-openai-like-0.7.2 \
  /nix/store/d3kvwm74c403rqqkh8yv9rjkab6ps98f-python3.13-llama-index-readers-weather-0.5.0 \
  /nix/store/bcc391iryb1sndrx4fjj3ymrgjb82c9c-python3.13-navec-0.10.0 \
  /nix/store/29fznn7xvaym9y9j0xbz4yb5nnlz84ay-python3.13-llama-index-graph-stores-neo4j-0.7.0 \
  /nix/store/la4kj4n0vjfvriyjs6lxmh0c5jgy9sx9-python3.13-libretranslate-1.9.6-dist \
  /nix/store/9sx8z7ll1819sp241czfvq87x481hhlz-python3.13-llama-index-embeddings-huggingface-0.7.0 \
  /nix/store/3x22hhr6jrya6sgrskza250qcjh0aj15-python3.13-llama-index-0.14.19 \
  /nix/store/4zm9kska74qk5kmv6g6qrq2rky18sng3-python3.13-smart-open-7.5.0-dist \
  /nix/store/di8gafj0iy6v21a19px607iaqd21pdix-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/x5ryi3dssglwaaymn774pygp9ay5wbdx-python3.13-llama-index-vector-stores-milvus-1.1.0 \
  /nix/store/yvwm870nvap013jcfh2rcsjdpdsc4krq-alpaca-9.2.3 \
  /nix/store/j7m3fv77l000bmv4aax7ppybln6w3dcm-python3.13-llama-index-graph-stores-neo4j-0.7.0-dist \
  /nix/store/y4wnifqkr3r0yzmwiha8vbk8yf109g7z-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/536fcwcmhwj8igzphfdsf67s4jqs8wl3-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/sf71mf9v7m5lmdz3mbslfdai2admnlbs-snakemake-9.23.1 \
  /nix/store/7hyx13svpliayl9pdxw6z1a9blrh8z06-python3.13-weasel-1.0.0-dist \
  /nix/store/jyj4f352ibshwgvkdcfnzgwbwvvwjdnf-python3.13-translatehtml-1.5.3-dist \
  /nix/store/qi5w8sjgfylw0x5k1295q905f6l1iy5n-python3.13-llama-index-vector-stores-postgres-0.8.1 \
  /nix/store/9hcbnvqsaqvw43a0nnrafncfx335j6fn-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/y130h934jb242v2gyqkxd02fb920cgyb-python3.13-smart-open-7.5.0 \
  /nix/store/1zzkai1djg26ywkng61fnrli28y4z9v5-python3.13-llama-index-llms-openai-like-0.7.2-dist \
  /nix/store/8dvj606ap1ih62pcf5g12n57qfnr5d4l-python3.13-natasha-1.6.0 \
  /nix/store/jl8w1c4frk4w38saz1qfkl8fn2jx8c0q-python3.13-gensim-4.4.0 \
  /nix/store/hvk6s058x0q73iv2qbwmm923lc33ixph-awscli2-2.35.11 \
  /nix/store/65qb997bbpbq8bn0lm0s3b9sb4hb4n6r-python3.13-textnets-0.10.5-dist \
  /nix/store/kch07gp1clajlky9ddbxzrpccbjp0gps-python3.13-llama-index-llms-openai-0.7.7-dist \
  /nix/store/6grm6vz7r7w8iwyxv64fn6ivzlb6sg4l-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/dm5qc46qacap2i6h5mn92miy305b9kyx-python3.13-llama-index-core-0.14.19-dist \
  /nix/store/12ac75yqky4qb7p1pwrrk26lqvjakpqb-python3.13-fuzzytm-2.0.9 \
  /nix/store/6fhip831myhp1fh8qvpc29zif940jzxi-python3.13-argostranslate-1.11.0-dist \
  /nix/store/ijmsn36pdnyzbz4j3n66w5zw8pnhls5v-python3.13-llama-index-core-0.14.19 \
  /nix/store/bp4hghl5ym6bzh52xxg0610j7zv7zxy4-python3.13-argos-translate-files-1.4.4 \
  /nix/store/h1qzckci0p0h44hxwnafxj59qkd8qp49-python3.13-llama-index-readers-s3-0.6.1 \
  /nix/store/344g9i8q7q3m05w60fx2jf7jc71rnbcp-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/9xqrv1cakxsj4zfl16aah52kwgzj2zzg-python3.13-slovnet-0.6.0-dist \
  /nix/store/72hdd2m8w2k869xx75kz928i3z5rg2xv-python3.13-llama-index-llms-ollama-0.10.1 \
  /nix/store/n8zdhaqjc5h16nd3w5vgkagcysd0x7m8-snakemake-9.23.1-dist \
  /nix/store/wyj6fm952a743d0yvil618cgka9vadb8-python3.13-llama-cloud-2.9.0-dist \
  /nix/store/2cwn08zqy7wa21n1hivjmfwgd7y3z6i6-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/ifqiqmrrwp93p7iz2b8gipfbp8l213kx-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/wn5589anxhg1mnyq0qfy9vi555cc6lbv-python3.13-llama-index-embeddings-google-genai-0.5.1-dist \
  /nix/store/wayixiyx075ywsrxdai2fd8p1gcpqy22-git-remote-codecommit-1.17 \
  /nix/store/2y5q3akfg75b4nqiqbl302q45rjnx5a7-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/3hvg25ap3wgpg94b18r7a67854f4nsdj-python3.13-llama-index-legacy-0.9.48.post4 \
  /nix/store/zhljh9902bvkjd948lbxhmgkryb3j96m-python3.13-weasel-1.0.0 \
  /nix/store/v64dl4pvncni5flzrr7ncpk5yw7ddcsf-python3.13-natasha-1.6.0-dist \
  /nix/store/94ds27vhxgz61pmlsh8fc2srz4qii175-python3.13-llama-index-embeddings-openai-like-0.3.1 \
  /nix/store/asxhj50j60i3xyyhzhkimiwdlz6dp8qh-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/am5hzqcpw4br99xq4ka63456a0vgg4d0-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/x5vp4dhjv1ss64137y8z80blibmyf6fk-python3.13-llama-index-vector-stores-qdrant-0.10.1-dist \
  /nix/store/sm92aakrw0dxzfzq4c03ga8y8na4lvrj-python3.13-llama-index-llms-ollama-0.10.1-dist \
  /nix/store/12k13rgpm3wd9nh50sja7gkmd1k292xy-python3.13-textacy-0.13.0 \
  /nix/store/skjlj53ah4p54a2jnda6psf9zj4z976c-python3.13-llama-index-0.14.19-dist \
  /nix/store/ayqxlba98s2z4jyhp51pi40xgsrhzy87-python3.13-llama-index-vector-stores-postgres-0.8.1-dist \
  /nix/store/1b91bhbi00l5zclzilcrq7nk2w967jaq-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/1gv993rkl5w4g845vqn6jncik4p2lp57-python3.13-llama-index-vector-stores-chroma-0.5.5-dist \
  /nix/store/rhx5xha9064xwy2av8jy8hh6gx1jnhid-python3.13-spacy-3.8.14 \
  /nix/store/rcw9q5gy0p6vadvwrz0yxfcnsw83jm82-python3.13-cltk-2.0.4 \
  /nix/store/6dzhs2x29vyzvzgf47h4gafpmc6wgm8m-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/3j54jqja6npd5smrc30wy6cvbc64bp23-python3.13-translatehtml-1.5.3 \
  /nix/store/i2sn9kjivzn0x08ywdm6rqjj44j5z701-python3.13-llama-index-legacy-0.9.48.post4-dist \
  /nix/store/q6imxg27jnlhzvr467bigjcgkzx6iqbf-python3.13-llama-index-embeddings-google-genai-0.5.1 \
  /nix/store/64ws2jkahh42b6m8j2an52gn88pha4ly-git-remote-codecommit-1.17-dist \
  /nix/store/s0vd6pyn5fl9mj8mc1hwsnbwgnzdwfl7-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/p7iaib3n531lmff7pi9mgddvi03s51qn-python3.13-llama-index-vector-stores-milvus-1.1.0-dist \
  /nix/store/n0j800h5z6n0iadjmlf3zfv8msyjxvs0-python3.13-argostranslate-1.11.0 \
  /nix/store/l7frdl151a2b16h3jr8i09lqv99r2l9l-python3.13-llama-index-llms-openai-0.7.7 \
  /nix/store/90vhk131k87w5vy191bs86mvbbkag1py-python3.13-llama-index-graph-stores-neptune-0.5.0 \
  /nix/store/kf0cvfqrdwbzkyff1zskyg35wcz2p2cr-python3.13-fastai-2.8.6-dist \
  /nix/store/2hr858j3vhcxf4rh8hbzk3rbk7d2gyj2-python3.13-textacy-0.13.0-dist \
  /nix/store/wca7nhz0mknafsjrhpp940i45a4ji38w-python3.13-llama-index-readers-twitter-0.5.0-dist \
  /nix/store/cf30fkcycl3xppy5xz959gx1a8sinn2i-python3.13-llama-index-vector-stores-chroma-0.5.5 \
  /nix/store/v2r0vl8ra54a6s1hzmhxw4n9jn98kjkx-python3.13-llama-index-readers-weather-0.5.0-dist \
  /nix/store/ncv8bf6il0i69mwryi3aq1298ijdwjy6-python3.13-spacy-transformers-1.3.9 \
  /nix/store/q6a43qfdv8vc47zhn13ywy2q4r8akds1-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/csnisj8zk1zc6jiyjn9iv29v5cbchg95-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/wxr52m3p88vnyzmx6gd710lq0i54rsrp-python3.13-llama-index-embeddings-huggingface-0.7.0-dist \
  /nix/store/sqbm98r7abv9lj0vm4aj920xl66b5kh8-python3.13-llama-cloud-2.9.0 \
  /nix/store/fl2mfly8lf7riyz65f1y118z7q64hy80-python3.13-fastai-2.8.6 \
  /nix/store/62nxavkxmfxhmcm4apsbfyxrbwm95aaq-python3.13-slovnet-0.6.0 \
  /nix/store/82p306a1vxrbzj5n8dfzgssjr2qjxiwr-python3.13-llama-index-readers-txtai-0.5.0 \
  /nix/store/62764j9v8m0i9hy3836xz0m4bdbafs5s-python3.13-llama-index-readers-json-0.5.0 \
  /nix/store/qpp6b9xigxy50zh10jcvh1x43axxs3bd-python3.13-textnets-0.10.5 \
  /nix/store/br6j316aa3z2079m2i6hp39z2ir81x0v-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/a2x552ccjkfyw200pz670qn3hrql9z8i-python3.13-llama-index-cli-0.5.7-dist \
  /nix/store/hq43bzsfzxw8m8bn6f06w1q8j2kjxl2c-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/l9498fq4pnsyf23sr3qsnk2ihsszwklb-python3.13-llama-index-readers-database-0.6.0 \
  /nix/store/b2mqj8s26xrfca39gdhfn11gf8wl24mn-python3.13-llama-index-readers-json-0.5.0-dist \
  /nix/store/f6ns8iw0p6zsfbpyhhkf41304v3b2cd4-python3.13-navec-0.10.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zfjlp5kznaby94m54lrabn2fik1d2jvy-snakemake-9.23.1 \
  /nix/store/67lzqnn6vg508s0rknqqn1djb5ypqzrx-awscli2-2.35.11-dist \
  /nix/store/4mlsq5kz6s2pv5a1219m3pdkz4sqlsqk-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/gyymx0vqy2b8726arrdd5rgrr8mm82kg-python3.13-weasel-1.0.0-dist \
  /nix/store/ighkw0bjp4vna1s67wxfkirn1cibybzv-python3.13-bpemb-0.3.5-dist \
  /nix/store/81i7nnhm2rym42zgy3apv3126v1mb0h8-python3.13-natasha-1.6.0-dist \
  /nix/store/bplhqdgslnn2k5hh5i1mhk8sm4hlmn4n-python3.13-slovnet-0.6.0 \
  /nix/store/67bpm85068b1rlpr1jz2rjbgik84kqfr-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/hka19yv3dghnaxd9faqh8dfl93c6q0gy-python3.13-slovnet-0.6.0-dist \
  /nix/store/x421p9fsvkwwa6mh3xhljp5l4mz06b91-python3.13-navec-0.10.0-dist \
  /nix/store/xkm8m7clvavvnmyl1kaafy27lkyb92z8-git-remote-codecommit-1.17-dist \
  /nix/store/pqfl9kci1qawhkvm3vg3lgz4a8fx0a83-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/4x4p803437bp064w3jsn4bvmny88dmrs-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/nc7lc47mzjr0mylpf284vqgbnqxhmba9-git-remote-codecommit-1.17 \
  /nix/store/spb95kfyw213l8hbr1xhkhp5gk177gjr-python3.13-smart-open-7.5.0-dist \
  /nix/store/mjka1mpsr18pyd4l70n13sjk2pgay9rz-snakemake-9.23.1-dist \
  /nix/store/hv2sd2prgxrnkh31agkrck6c32zay0xa-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/wmgpk1z81ia2ddvrdnknziwfbjrjhgri-python3.13-smart-open-7.5.0 \
  /nix/store/242pvdv6f6z7d6pg46mzlsn2riqlbyqh-awscli2-2.35.11 \
  /nix/store/j8hjd9hxlw1iv0isd2nl6id4gagvylsd-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/adln6p2sadqyvng1s81nf27mj9g412sx-python3.13-gensim-4.4.0-dist \
  /nix/store/a3ykdqrq2xfd11yzm733qyr2vwxppbp6-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/wh8idvyh1njamyb1zyd7zgfk59vb5sx1-python3.13-bpemb-0.3.5 \
  /nix/store/hj64415k45jbc4vzk0l1mn83ppspg7rq-python3.13-natasha-1.6.0 \
  /nix/store/6bh8v53k1rn55r0z965s18yha6hygi43-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/glfpf9a79z26vwndyqar2jbxmdzw3r81-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/7rx8zhxh5947yqy3mg3nijv2wa43cnxn-python3.13-navec-0.10.0 \
  /nix/store/1xbs2z0x2h2n9rs18xc8lf8rmi2q74mi-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/p6yqpsnlm21s4hsfdplbdfy7bzg394ry-python3.13-weasel-1.0.0 \
  /nix/store/mkwb57kr57whp7m3l50ay7rmf59fj1z7-python3.13-gensim-4.4.0 \
  /nix/store/9zlfyg80xny4m7sfxd5mn1flvc3a8vkd-python3.13-snakemake-storage-plugin-s3-0.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/djvxy6nnsj2m94p2dvgb6xx59lfkjiig-python3.13-translatehtml-1.5.3 \
  /nix/store/qf248wmdl4x8i6q2z3cg5xb3px1j401z-python3.13-slovnet-0.6.0 \
  /nix/store/kb07z1k79ha0iqwfdzjn6ls8apl857kl-python3.13-llama-index-llms-openai-0.7.7-dist \
  /nix/store/7rwgy62pgbiw8xk5jfr0sidvy5wjn4rh-python3.13-llama-index-graph-stores-neptune-0.5.0 \
  /nix/store/q0bs1k8iwxwdr7p4hv7bm3wnxqmh66p7-python3.13-llama-index-embeddings-openai-like-0.3.1 \
  /nix/store/ag2vza7lc96k1zl9z4njdjmmf28p5zjq-python3.13-llama-index-embeddings-ollama-0.9.0-dist \
  /nix/store/2z311mlnllvmwibajcp82x2q73fpjz9w-python3.13-llama-index-vector-stores-postgres-0.8.1 \
  /nix/store/40z136ndfpklh85rfzv86xi9fl05j3rh-python3.13-cltk-2.0.4-dist \
  /nix/store/jskvfz67c0dh64a36mim3z3s16m3jabh-awscli2-2.35.11 \
  /nix/store/i6h9q2bm3mf3xrg9bph2f5xyfsj3ijh2-python3.13-llama-index-graph-stores-neo4j-0.7.0-dist \
  /nix/store/jw9aq16adj67ld5apjylvp5dnj7y7dci-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/67qbgw071hqz92xjmcwfi2k44spv7amk-python3.13-weasel-1.0.0-dist \
  /nix/store/ljwf8zb7m2rcmfzfm0zcjlj443wnq6xj-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/g38k3c1hr5kw1kzmh78933pifi4c4gvl-python3.13-llama-index-readers-txtai-0.5.0-dist \
  /nix/store/ylc58h6cmfaqnl56yr0281dpr0k70x28-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/3l9yi9958w15x3qzkxd7ihnxrszgf4hi-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/qv6sjwj80igsqi15pnim3w977cw3dpf0-python3.13-llama-index-core-0.14.19-dist \
  /nix/store/ahjbv9jx0wzpzbbq21f1g061y6hjbr06-python3.13-natasha-1.6.0-dist \
  /nix/store/07mhxz4x350ngxs0zidv7iyk5fbp61pw-python3.13-translatehtml-1.5.3-dist \
  /nix/store/2rj9asrdrinqhc9c75j9679wprssh7vq-snakemake-9.23.1-dist \
  /nix/store/yb1hprnd38ggkxp5cikms3hy03rh8v2c-python3.13-llama-index-readers-txtai-0.5.0 \
  /nix/store/r6vdwxk96f4kj98h9ycnb359libchqq8-python3.13-llama-index-graph-stores-neptune-0.5.0-dist \
  /nix/store/p61ayj9bqfvljz45l1b74q9ri3c7n5ad-python3.13-bpemb-0.3.5-dist \
  /nix/store/2xkn0ciq7x7sj54kyq0snsl7j5asdi2x-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/mv5i5imd3fpqs20vqcy4p2z224bjm2pr-awscli2-2.35.11-dist \
  /nix/store/k31rxymyv6796scsn1gim25q1wimsqj1-python3.13-llama-index-readers-json-0.5.0 \
  /nix/store/qfndgdx6whnqcyxdlzykbncn6bvj0a35-git-remote-codecommit-1.17-dist \
  /nix/store/0wjhi7452sy91khayrbhlwjjs7d3qvkr-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/dmy64zqwsfw2ycz0f4ajmy1km4cpk92x-python3.13-navec-0.10.0-dist \
  /nix/store/5lsvh5pqkim6qmqmspg6r30b7hd7j7f9-python3.13-natasha-1.6.0 \
  /nix/store/nhpx0b8aa2wb366l9nywlwiv2m870ml7-python3.13-fastai-2.8.6-dist \
  /nix/store/6nj8clvj04z0iw793yaxg5mjn96py2rs-python3.13-llama-index-readers-twitter-0.5.0 \
  /nix/store/1xf0dxnc7xwyfy0204561nc80pywicpg-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/lh6rbq4knmhyl2hw8swqhxxp6q1xj5x5-python3.13-llama-index-legacy-0.9.48.post4 \
  /nix/store/d3s5048lp2bva32dd5ak1mcwhpkjwy3f-python3.13-llama-index-readers-s3-0.6.1-dist \
  /nix/store/x6dk4yylyvbl2q3nic7p2hxj6zdnpa5f-coqui-tts-0.26.2-dist \
  /nix/store/23z635pc8p4z9qbdpfrcdshl64mqyd6h-python3.13-llama-index-0.14.19 \
  /nix/store/zib6jqcc9q0pwn9hbvyvc5q6q42c3flb-python3.13-llama-index-graph-stores-neo4j-0.7.0 \
  /nix/store/3d2qyqnp8w0bl9iq0i7kvmr7cd503hk7-python3.13-llama-index-readers-weather-0.5.0 \
  /nix/store/1zdgyd1ry00ghznpv9ahyrk16785988s-python3.13-llama-index-readers-file-0.6.0 \
  /nix/store/ldirhmf3znfjg400r8cpnwm28kba80cv-python3.13-textnets-0.10.5 \
  /nix/store/21waiasprspvn7svxppqrxqmdinwxfrz-python3.13-llama-index-llms-openai-like-0.7.2-dist \
  /nix/store/n5i9haax2sfj9cxbih53l2jjvvrcpyvr-python3.13-slovnet-0.6.0-dist \
  /nix/store/zq71nn4s87l3a2k7gdc0a539b981hd6g-python3.13-llama-index-readers-twitter-0.5.0-dist \
  /nix/store/sgz4f7cclyx6d8xk110r8qjknzvrx5v2-python3.13-llama-index-vector-stores-chroma-0.5.5 \
  /nix/store/rpgv5l7k4s9ym6mm7fsw31zxyyw09n69-python3.13-llama-index-cli-0.5.7 \
  /nix/store/5846jd3g93cnhncaln5smdrhfsyv1jjv-python3.13-spacy-transformers-1.3.9 \
  /nix/store/77i4qgzcm60cagadfiarhw0hxwsvwwxi-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/n4d9qyga10lxlxfmzfr1w90gknsyvpmc-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/wp97bq96g181nd778vbxnhwpq6rv4zx6-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/bpgwddz7k7ysa74pchqzcamgcxdgbh8q-python3.13-llama-index-vector-stores-milvus-1.1.0 \
  /nix/store/q72wxkmy338ik340piy46byn1z8lxrpd-python3.13-llama-index-vector-stores-postgres-0.8.1-dist \
  /nix/store/nsqrl9phmhqknd69mqlvn42fx8cdd08m-python3.13-bpemb-0.3.5 \
  /nix/store/mx8hckmzhz74h2nnnanzxf1dkqvhkdpj-python3.13-smart-open-7.5.0-dist \
  /nix/store/54lbsxm0ihfrf5lkjx8mm1csmwmyhpb9-python3.13-spacy-3.8.14-dist \
  /nix/store/m3vjd8szh8vm6gixkwdz43nn5az75xy5-python3.13-llama-index-legacy-0.9.48.post4-dist \
  /nix/store/vz6n2wg586la2wghhkfmnzfpla1a53ys-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/s0i03inrm3rcdygyj7673mkp89rwc3nd-python3.13-llama-index-vector-stores-milvus-1.1.0-dist \
  /nix/store/z40d8vvlb6cy2c738b153rk2lly4lw6f-python3.13-textnets-0.10.5-dist \
  /nix/store/lkvpv3sr4in399sq6s92hgrf7530l4i1-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/pxp6dlxymzbqax8kqggy8rzg7wy7wvlr-python3.13-llama-index-cli-0.5.7-dist \
  /nix/store/jw32h9pz9m4fyy8al7989mbfc08spiqz-python3.13-llama-index-vector-stores-chroma-0.5.5-dist \
  /nix/store/9gcxsqdhwhrwmdqrxxq8xbr392kfsmkq-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/n9q9m2av50qglgxrgwvps2w5yfrza19i-python3.13-gensim-4.4.0-dist \
  /nix/store/dyfz5syafb1sjnvvrdq1vxa56kfd968h-python3.13-llama-index-vector-stores-faiss-0.6.0-dist \
  /nix/store/kh57jzmv33zb75xxda73alxgwx3c6gcm-python3.13-llama-index-embeddings-google-genai-0.5.1-dist \
  /nix/store/xvxl25fb6x3f2d59bj9ff8s1sq9nad6p-python3.13-llama-index-readers-weather-0.5.0-dist \
  /nix/store/13rm92m8h4w91xp0qxv9p7gjbd4m295q-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/i0l31j1cxa62fa2m55qkg7rd07ds8vgl-python3.13-libretranslate-1.9.6 \
  /nix/store/4wqzyz69vls55jfs11cnpz7wdmii4l0g-python3.13-llama-cloud-2.9.0 \
  /nix/store/bki9sff5j7b7l35brqhb78d3apf0j3n5-python3.13-libretranslate-1.9.6-dist \
  /nix/store/ps3l6dsz5a3gw09wjbjl3rnpvzb36pg9-python3.13-fastai-2.8.6 \
  /nix/store/ycrknqq49ga69lj0zrh8j8cwzk1g11w1-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/l1acz4yd27d0rihlbf4xq2nn9ghw8108-coqui-tts-0.26.2 \
  /nix/store/8m6s4g8nis8ffxby8qjklryv2r96djjj-python3.13-llama-index-readers-json-0.5.0-dist \
  /nix/store/xg5cfwh4m65i300ywpvypkkbc3z7nqqv-python3.13-llama-index-vector-stores-qdrant-0.10.1 \
  /nix/store/k4q5yqw432y0zl8rrp4zmycri2mys6rl-python3.13-llama-index-embeddings-openai-0.6.0-dist \
  /nix/store/0vaazbbpq50vxirg92jscd8dbwpr87qc-python3.13-llama-index-llms-openai-like-0.7.2 \
  /nix/store/50cir1v6mld6mg87zndwm0mqg6v3c9as-python3.13-llama-index-llms-ollama-0.10.1-dist \
  /nix/store/5zx857lapy16s5s49lrdsvy3mq3nijxh-python3.13-llama-index-readers-database-0.6.0-dist \
  /nix/store/3zsi1sk81pbrbww6shlx9pbvn2lpq03x-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/r31qxh2bd2v1g3rs0kklj00ax6s0bwql-python3.13-spacy-3.8.14 \
  /nix/store/yrh8n8spx1zrg3r1y79gy3yjc357i093-python3.13-llama-index-llms-ollama-0.10.1 \
  /nix/store/pk8wnfmb7gixp1qx42r7vlkgz924acgw-python3.13-textacy-0.13.0 \
  /nix/store/9zgciw2xmhq71r689lw8ip16bv13fvf2-git-remote-codecommit-1.17 \
  /nix/store/745l2i3nrfpy79l5g8z0wj7vq4afxfgd-python3.13-llama-index-embeddings-ollama-0.9.0 \
  /nix/store/p4797j55wbdq5ia950iyznv3y70666xr-python3.13-llama-index-readers-s3-0.6.1 \
  /nix/store/fmqg4z9bvca3hqv49xqqyr4spalpq6yb-python3.13-cltk-2.0.4 \
  /nix/store/5cm2q33nmbkb3vypsy2wmcinnswvm1h9-python3.13-llama-cloud-2.9.0-dist \
  /nix/store/m49iizkz0247h5si1548ygy33kkzvq4h-python3.13-llama-index-vector-stores-qdrant-0.10.1-dist \
  /nix/store/ddkb8bin29lphly49gcw003xhnlj5xf1-python3.13-llama-index-llms-openai-0.7.7 \
  /nix/store/jp6z7chzr95lbsvhw2fymk5d7vn9mv8k-python3.13-llama-index-embeddings-openai-0.6.0 \
  /nix/store/0lm80asiydbcp2d2y2ipw7jmz0m60jdv-python3.13-weasel-1.0.0 \
  /nix/store/iazag72bxxj7x16b8p6vc0dp2sa6yh13-python3.13-llama-index-embeddings-google-genai-0.5.1 \
  /nix/store/0xlqvi8q0hkw67b4fy57mvj6q58xiiv8-python3.13-gensim-4.4.0 \
  /nix/store/ymlsrpc4hhh89q7yvcavkgq71gzqj559-python3.13-llama-index-0.14.19-dist \
  /nix/store/iskw84q9b9n567rlf4jha6bld6k76nv0-python3.13-llama-index-embeddings-openai-like-0.3.1-dist \
  /nix/store/0ffqxqv4xw80xrkdd1l3gphyh8in6nyp-python3.13-llama-index-readers-file-0.6.0-dist \
  /nix/store/kmszkaav8v14rx6vrgy5lhzlc7grn1vx-python3.13-textacy-0.13.0-dist \
  /nix/store/0lfa7ks76nbcl75fg5ma4xj91r72fjay-python3.13-argos-translate-files-1.4.4 \
  /nix/store/2q536f50xnvcwn7xmwjp2yn1696mqmj6-python3.13-llama-index-vector-stores-faiss-0.6.0 \
  /nix/store/667z24d0zd7s4v1xbrlj2wgbmwd399nc-python3.13-navec-0.10.0 \
  /nix/store/apgcrjfxwn8m6b6b24cl9gn03hhq3q05-python3.13-smart-open-7.5.0 \
  /nix/store/jb63kxl880q7zv4cyxqzkrvgdmw7c5nw-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/rfi6hx97b5zcnsl8qqrmsx2wc3aghx75-python3.13-llama-index-readers-database-0.6.0 \
  /nix/store/a1pw2kd5nwjknjqmk5aqr7l2da77gd42-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/zad69mgb6g86jcrbd7iry5m3qz8z3376-python3.13-argostranslate-1.11.0-dist \
  /nix/store/ic7311ajp38gban2myamxd30fm5cvsz5-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/7izfb6lvbs3y2ckz7bxmwn31y2jply66-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/y88g5mv5nvz0szrc9li9anvw5vvv8cmw-python3.13-llama-index-core-0.14.19 \
  /nix/store/g8j1032dlnk8alnn1fq4n3p6vx0ggg7j-python3.13-argostranslate-1.11.0 \
  /nix/store/hh7n1j34bwg9l42c60pkbppgff88lcd0-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/mwnb2i04phs54ai6562yd42r3rxcq64a-snakemake-9.23.1
```
---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- python313Packages.kserve
:x: 1 package still failing to build (also failed on master):

- liquidsoap
:white_check_mark: 65 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- awscli2
- bash-my-aws
- git-remote-codecommit
- libretranslate (python313Packages.libretranslate)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel
- tts

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- python313Packages.kserve
:x: 1 package still failing to build (also failed on master):

- liquidsoap
:white_check_mark: 64 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- awscli2
- bash-my-aws
- git-remote-codecommit
- libretranslate (python313Packages.libretranslate)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 16 packages built:

- awscli2
- bash-my-aws
- git-remote-codecommit
- python313Packages.bpemb
- python313Packages.gensim
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.weasel

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 57 packages built:

- awscli2
- bash-my-aws
- git-remote-codecommit
- libretranslate (python313Packages.libretranslate)
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.gensim
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel
- tts
