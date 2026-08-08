From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.timm: 1.0.27 -> 1.0.28
Date: Sat, 08 Aug 2026 14:09:41 +0000
Message-ID: <540866.c5226464909@nixpkgs.nixlore.dev>
In-Reply-To: <540866@nixpkgs.nixlore.dev>
References: <540866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540866#issuecomment-5226464909
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540866`
Commit: `b802a72e4042335e3c43314bed36e8fe3be93900`

---
### `x86_64-linux`

  :white_check_mark: 48 packages built:

- adscan
- alpaca
- contact
- convertx
- crewai
- markitdown
- markitdown-mcp
- meshtastic
- python313Packages.clu
- python313Packages.crewai
- python313Packages.dm-sonnet
- python313Packages.effdet
- python313Packages.kserve
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.open-clip-torch
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.tensorflow-datasets
- python313Packages.timm
- python313Packages.torchrl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unstructured-inference
- python313Packages.vllm
- python313Packages.xformers
- python314Packages.crewai
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.open-clip-torch
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.timm
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.xformers
- tests.config-nix-unit
- tocpdf
- unstructured-api
- vllm

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- adscan
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 36 packages built:

- alpaca
- contact
- convertx
- crewai
- markitdown
- markitdown-mcp
- meshtastic
- python313Packages.crewai
- python313Packages.effdet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.open-clip-torch
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.timm
- python313Packages.txtai
- python313Packages.xformers
- python314Packages.crewai
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.open-clip-torch
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.timm
- python314Packages.txtai
- python314Packages.xformers
- tests.config-nix-unit
- tocpdf

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 25 packages built:

- markitdown
- markitdown-mcp
- python313Packages.effdet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.open-clip-torch
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.timm
- python313Packages.unstructured-inference
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.open-clip-torch
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.timm
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

python313Packages.vllm
<pre>83.0.0/lib/python3.13/site-packages:/nix/store/0q51385yv3ksfsc0la957k3nhqspb4s3-python3.13-grpcio-tools-1.82.1/lib/python3.13/site-packages:/nix/store/dkzns37yaprc4yw2lqgaajgrffmjqrb0-python3.13-jinja2-3.1.6/lib/python3.13/site-packages:/nix/store/49yyh4pdxia679avz1bql7iidq46db43-python3.13-markupsafe-3.0.3/lib/python3.13/site-packages:/nix/store/iraskpxm686z2c3q3ihdgw5w0zj04psg-python3.13-ninja-1.13.2/lib/python3.13/site-packages:/nix/store/3pwm2b4w2fj9jigjvz882dfdbq4xn6gk-python3.13-setuptools-scm-10.0.5/lib/python3.13/site-packages:/nix/store/nsa9wzxjzpmyparjvjgiwc7fv5as0ws7-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages:/nix/store/3fczbfi5zbk1kd02f9bcwhzvh64jdjg0-python3.13-setuptools-rust-1.13.0/lib/python3.13/site-packages:/nix/store/8c7vjvnqw7cq5xx6r65jz483pd049ah7-python3.13-semantic-version-2.10.0/lib/python3.13/site-packages:/nix/store/bwgigvkyal7vg9x24hlrl3wg67jg7yms-python3.13-filelock-3.29.7/lib/python3.13/site-packages:/nix/store/q2mxm510ay8y8hf8kqfx6si4i5sasjwi-python3.13-fsspec-2026.6.0/lib/python3.13/site-packages:/nix/store/akjmbld5fpdh8gpkldsv893k4psf26qi-python3.13-networkx-3.6.1/lib/python3.13/site-packages:/nix/store/z0yvsmkv6b7lzyrym1nc5pifckcssm7s-python3.13-sympy-1.14.0/lib/python3.13/site-packages:/nix/store/6ifqhmys2hslg15ss6pm33121w01z3wd-python3.13-mpmath-1.4.1/lib/python3.13/site-packages:/nix/store/bda5f57vf91ajmvkjypd43nl4rlk8gnf-python3.13-pybind11-3.0.4/lib/python3.13/site-packages:/nix/store/0s7b4kcv05skjrw7843zaykrx77p3crp-python3.13-triton-3.7.0/lib/python3.13/site-packages:/nix/store/dk6w0ks9gkv8rggfzinpi7ac4x84d4nj-python3.13-torch-2.12.0/lib/python3.13/site-packages:/nix/store/fj55sg2p083rmf92mm4960drdxds41sn-python3.13-cffi-2.1.0/lib/python3.13/site-packages:/nix/store/ybbd4mxd64jy1645nrln9qppbvbgg59f-python3.13-pycparser-3.00/lib/python3.13/site-packages:/nix/store/f4zi5kr9vr7sxx3plbyld8b86clxfvmr-python3.13-aioprometheus-unstable-2023-03-14/lib/python3.13/site-packages:/nix/store/1k4sgnrd07ny6sprpqmmvc7xxd3g0f4y-python3.13-orjson-3.11.9/lib/python3.13/site-packages:/nix/store/xz85bx3wgndfam9bdbzxi373v9gnplml-python3.13-quantile-python-1.1/lib/python3.13/site-packages:/nix/store/l1l865nqd2mc6qwr1388gjnj7jx2yx3i-python3.13-apache-tvm-ffi-0.1.13-post2/lib/python3.13/site-packages:/nix/store/16a3vfckn4xmpqx9y10s92mnhyfq3pqs-python3.13-amd-quark-0.11.1/lib/python3.13/site-packages:/nix/store/9a37dxwgxg5dryykgz68vkxb74891595-python3.13-evaluate-0.4.6/lib/python3.13/site-packages:/nix/store/2g0qsv0llacv5khkal2n0n6miawpfbxy-python3.13-datasets-4.5.0/lib/python3.13/site-packages:/nix/store/3dq34iif96nnnzzavgdx9cmxvvk65n27-python3.13-dill-0.4.1/lib/python3.13/site-packages:/nix/store/b92d9bilx771lyk3a9gazfjxfpivkcn5-python3.13-httpx-0.28.1/lib/python3.13/site-packages:/nix/store/ind9lawyb8xp7flwaf6rfr9mdcyk5nz4-python3.13-anyio-4.14.2/lib/python3.13/site-packages:/nix/store/pjmbjrdd28mnqqx1irfvbcdxp0zgdb7k-python3.13-idna-3.18/lib/python3.13/site-packages:/nix/store/rf7b69yh96pn1w2achl535mxr7375p81-python3.13-certifi-2026.06.17/lib/python3.13/site-packages:/nix/store/78j5jp68r1vv0zxdwjvy3vgi9jflynb0-python3.13-httpcore-1.0.9/lib/python3.13/site-packages:/nix/store/frm3z607mxcxwirvscv2fjn6r41br5hl-python3.13-h11-0.16.0/lib/python3.13/site-packages:/nix/store/5lj1l16pxfbm8lkrzp1314yiq8yhq41l-python3.13-huggingface-hub-1.26.0/lib/python3.13/site-packages:/nix/store/gvcrdw1bmgyzpp6fh5rjx1m7ynrz8sjj-python3.13-click-8.3.3/lib/python3.13/site-packages:/nix/store/ficnin5608zmdj6g8fwiyqqjgs1gdaw5-python3.13-hf-xet-1.6.0/lib/python3.13/site-packages:/nix/store/13lg5j14gdxn6c86nv2qmy1jdqq5vv12-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/br3529vdj7njvhrgb0jxsa0xfm7v5vjb-python3.13-tqdm-4.68.4/lib/python3.13/site-packages:/nix/store/idam2x0pfbr2frfwnrlqaflipj6pvp0g-python3.13-multiprocess-0.70.19/lib/python3.13/site-packages:/nix/store/9klqjg07ag04slrmhnj3i3sjrdvsmvqp-python3.13-numpy-2.5.1/lib/python3.13/site-packages:/nix/store/d6xm1j5h9pl7dhppq63lx5wm7mc2py1i-python3.13-pandas-3.0.4/lib/python3.13/site-packages:/nix/store/3z9lfrn47dfnvz0ak06dfiqh95bk2wyl-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/78m2kb7lmb7xfs7535ijr4gl8pp4siwq-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/y513x5lasshjg24vxvj8plbbrqwjgl2q-python3.13-pytz-2026.2/lib/python3.13/site-packages:/nix/store/jbafpjmyhpmj13v44jxl3jkkaip27842-python3.13-tzdata-2026.3/lib/python3.13/site-packages:/nix/store/n2bmrfkm5pcv0mcas1g01mwrkkn3xnng-python3.13-pyarrow-24.0.0/lib/python3.13/site-packages:/nix/store/8x218csa7avwywlp9zlbv6yv5q9c9f84-python3.13-requests-2.34.2/lib/python3.13/site-packages:/nix/store/apdwvg8vq2nryxwqr1inmmh9jkp1r0rf-python3.13-charset-normalizer-3.4.9/lib/python3.13/site-packages:/nix/store/w9mnzd2ksr1c05gnzi0gifq1gh3rpv5m-python3.13-urllib3-2.7.0/lib/python3.13/site-packages:/nix/store/a0rw81kb5r67vp1ljd0wz364b9mgy344-python3.13-xxhash-3.8.1/lib/python3.13/site-packages:/nix/store/ws59jy2ijv39hl666ja6lmbnjf8bbghp-python3.13-aiohttp-3.14.3/lib/python3.13/site-packages:/nix/store/v89ahfjbbaiwdmd1sn0macdv169k4ll6-python3.13-aiohappyeyeballs-2.7.1/lib/python3.13/site-packages:/nix/store/mp6nwcwh9bgn8vchp2mqvzqm5zxdmilz-python3.13-aiosignal-1.4.0/lib/python3.13/site-packages:/nix/store/yk15rpz78bphqz9qrxpd3d0vdf6zv8cf-python3.13-frozenlist-1.8.0/lib/python3.13/site-packages:/nix/store/4qv6v1irj54wdn92rj2bd23g5hls34nx-python3.13-attrs-26.1.0/lib/python3.13/site-packages:/nix/store/idlnyxwx0jz0gisa2p5f4fpz5aiv2alx-python3.13-multidict-6.7.1/lib/python3.13/site-packages:/nix/store/fsswv4kzsaw0shpf4jas3sznwcji0450-python3.13-propcache-0.5.2/lib/python3.13/site-packages:/nix/store/9myw15r4c28ifnz0i48973b9f7kwfzhm-python3.13-yarl-1.24.5/lib/python3.13/site-packages:/nix/store/hx1rxcggah6x4bwmkb5hsjvxbnzvxgzr-python3.13-aiodns-4.0.4/lib/python3.13/site-packages:/nix/store/054lvld9s7av5gkqzihxixl0yz75vp96-python3.13-pycares-5.0.1/lib/python3.13/site-packages:/nix/store/cfp3c5j4yfhixah4n1wp8r0539m2sd33-python3.13-brotli-1.2.0/lib/python3.13/site-packages:/nix/store/ds5d1izi1i0qbb8qbzl7nl1w4cpkbskb-python3.13-backports-zstd-1.6.0/lib/python3.13/site-packages:/nix/store/iz5m1zjvrbwnj681zi9pgxxh85wkmg1g-python3.13-joblib-1.5.3/lib/python3.13/site-packages:/nix/store/gfkgjkzrfaad2nl8s31hy6yp3a5zxr66-python3.13-lz4-4.4.5/lib/python3.13/site-packages:/nix/store/x223wmj37a65imcqksy8dw9929yyvpqv-python3.13-psutil-7.2.2/lib/python3.13/site-packages:/nix/store/5lg32krvbfc9y4z42cq9zw49cc5x7l8f-python3.13-onnx-1.21.0/lib/python3.13/site-packages:/nix/store/mjx5aaj3pxq65infz4h854h0r10336j8-python3.13-ml-dtypes-0.5.4/lib/python3.13/site-packages:/nix/store/9pc4f0br8x152s80zhsa59fakid668yh-python3.13-onnxscript-0.7.1/lib/python3.13/site-packages:/nix/store/1c28p9yrj2dkdgsi9d1rcr121ad2v3cd-python3.13-onnx-ir-0.2.1/lib/python3.13/site-packages:/nix/store/klax4qbc1vxa8zbkp6l7jz4bg4vkblig-python3.13-onnxslim-0.1.93/lib/python3.13/site-packages:/nix/store/p3rr5p50zd1schk4fkg5sk8qnlq7kmdh-python3.13-colorama-0.4.6/lib/python3.13/site-packages:/nix/store/1rval0jpnvp3hzmm17s8ml47ixyh1jmm-python3.13-plotly-6.8.0/lib/python3.13/site-packages:/nix/store/03sjqzmrbcn7m5njfr6i6klyakgn0xzx-python3.13-narwhals-2.23.0/lib/python3.13/site-packages:/nix/store/3xxjqqqcxg1mxfq16rs9gx2zf2dvs8fc-python3.13-pydantic-2.13.4/lib/python3.13/site-packages:/nix/store/hh0s85ydkhipz3xyrxrm8rrilph8pgrb-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages:/nix/store/cr5iasprzyvxfg33m1ppyqynaqjxwgn5-python3.13-pydantic-core-2.46.4/lib/python3.13/site-packages:/nix/store/hgqaagg0iia12jbkbxka9vb9d52ncicm-python3.13-typing-inspection-0.4.2/lib/python3.13/site-packages:/nix/store/v1kfawjigmr2kzqhlhbsp0f8hl4ilb84-python3.13-rich-15.0.0/lib/python3.13/site-packages:/nix/store/zaj0jvakap0n8yv14rzg8zwbrylyzmb6-python3.13-markdown-it-py-4.2.0/lib/python3.13/site-packages:/nix/store/3ql4mx4xj5qjwjjwm42s0mx9w8v554i7-python3.13-mdurl-0.1.2/lib/python3.13/site-packages:/nix/store/dhc6mhaay5iggmz7w5rkkk1z7slnh80s-python3.13-pygments-2.20.0/lib/python3.13/site-packages:/nix/store/5wfypks43mgjngqbg273cqfcml51n2zc-python3.13-scipy-1.18.0/lib/python3.13/site-packages:/nix/store/ns93akappwqadi30n1n0vgmvlrkvnwl8-python3.13-sentencepiece-0.2.1/lib/python3.13/site-packages:/nix/store/07rcc3ha7a02v110s9i3mg6bgwm2jpvp-python3.13-zstandard-0.25.0/lib/python3.13/site-packages:/nix/store/6cgmg6pbj1m7rqc6ikr7ys9zd5wy8cvm-python3.13-anthropic-0.109.1/lib/python3.13/site-packages:/nix/store/ml9r95vfv6rhslnmkxkapjfj34mrxj48-python3.13-distro-1.9.0/lib/python3.13/site-packages:/nix/store/7fgbsy40vbwr5y4kvxcczk9ijdigyh4m-python3.13-docstring-parser-0.17.0/lib/python3.13/site-packages:/nix/store/jnlqaj7q6s73zv6x43wh49xwwldg4d2y-python3.13-jiter-0.12.0/lib/python3.13/site-packages:/nix/store/cml70hs5324civvqjlx535jac5l9zhli-python3.13-sniffio-1.3.1/lib/python3.13/site-packages:/nix/store/qgnlkg9zdxfcssyx0ivjlwm72ng8kd52-python3.13-bitsandbytes-0.49.2/lib/python3.13/site-packages:/nix/store/60cn5j1cz2pnkkn3x05i2c3i77l7p4ch-python3.13-trove-classifiers-2026.6.1.19/lib/python3.13/site-packages:/nix/store/rrgiv34w30yya9z2c5r706qlpv1dghs4-python3.13-blake3-1.0.8/lib/python3.13/site-packages:/nix/store/vp3i43bp3chfpln7k57a4jn2w6fbpyss-python3.13-cachetools-7.1.4/lib/python3.13/site-packages:/nix/store/5r2l9rh6zhn4y85anh7nlbflal13s0qq-python3.13-cbor2-6.1.3/lib/python3.13/site-packages:/nix/store/b8jnsg1f01qzniphdmc24d3whnz3w6si-python3.13-compressed-tensors-0.17.1/lib/python3.13/site-packages:/nix/store/32zfm7lllar0442grd760289yxgpdxla-python3.13-frozendict-2.4.7/lib/python3.13/site-packages:/nix/store/m8pa4xcmcl0sz4xq738f72qllivir0b8-python3.13-loguru-0.7.3/lib/python3.13/site-packages:/nix/store/ha3yra5ic73bpq3fr4fb192hm50ps49y-python3.13-transformers-5.14.1/lib/python3.13/site-packages:/nix/store/nl58281mnym179577pf4a8j590gsq6i7-python3.13-regex-2026.7.11/lib/python3.13/site-packages:/nix/store/kmc38hrhdfbnv8vn1zysqpz87hkmranh-python3.13-safetensors-0.8.0/lib/python3.13/site-packages:/nix/store/579sn88h670h1n70z943dkbfr6i3b8an-python3.13-tokenizers-0.22.2/lib/python3.13/site-packages:/nix/store/8ajksjbdpy4binlxi36574x7qz008mcz-python3.13-typer-0.25.1/lib/python3.13/site-packages:/nix/store/cp86m1glwwis3mr3wfn5xakhmz9vhygg-python3.13-annotated-doc-0.0.4/lib/python3.13/site-packages:/nix/store/x4rhncvmmzkgimv9jqhmk87pm49ca01w-python3.13-shellingham-1.5.4/lib/python3.13/site-packages:/nix/store/qr4bcjp3kvq64b6jjw9a7c0k8jf916lf-python3.13-depyf-0.20.0/lib/python3.13/site-packages:/nix/store/v8hk6n4f0q792628s1nrrcfkmqmwsxr2-python3.13-astor-0.8.1-unstable-2024-03-30/lib/python3.13/site-packages:/nix/store/46chml7jiqv262kwzdlq1gabcjhgzl50-python3.13-einops-0.8.2/lib/python3.13/site-packages:/nix/store/znfygid4fwrm86xp6kgl3qqg7nivrjk8-python3.13-fastapi-0.139.0/lib/python3.13/site-packages:/nix/store/vrsgv7dc54xzj6fqkb0fs8lnv6fl7xfj-python3.13-starlette-1.3.1/lib/python3.13/site-packages:/nix/store/lj7zmg4fxkmvkldaw71wyxdapcy6k0rr-python3.13-gguf-9967/lib/python3.13/site-packages:/nix/store/5mbz6ci8p4hahplhf83rnkag0rsvp6i9-python3.13-grpcio-reflection-1.82.1/lib/python3.13/site-packages:/nix/store/hfiwshw6irqr4gdq6cr839ci81msbd0y-python3.13-ijson-3.5.1/lib/python3.13/site-packages:/nix/store/l8cqkwwnx7sz1ybyq5impnks0rsgc4yg-python3.13-importlib-metadata-9.0.0/lib/python3.13/site-packages:/nix/store/acjg0rhikwgzyj1s54rlcf5rzbz02y7g-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/cd7w70ccdl1bbdq25k66z5z60xpkh375-python3.13-zipp-4.1.0/lib/python3.13/site-packages:/nix/store/ks1wwy0d840vf0cf6l1vz7h2mpscgkda-python3.13-kaldi-native-fbank-1.22.3/lib/python3.13/site-packages:/nix/store/czcm2z6rjgdcl1igvhvdjy5x1bd4ff89-python3.13-llguidance-1.7.6/lib/python3.13/site-packages:/nix/store/rwqwrzdfh0xk947ih9ipqm4w4c4g3l6v-python3.13-lm-format-enforcer-0.11.3/lib/python3.13/site-packages:/nix/store/xsqpgkbv7zav3hb9q4iwjk0fm73qs0x1-python3.13-interegular-0.3.3/lib/python3.13/site-packages:/nix/store/8n926w1w6a2jjy2kl31ljaxpz6q2dh6j-python3.13-mcp-1.29.0/lib/python3.13/site-packages:/nix/store/rxg9xm6izvf2p949rp2v234src4hi59z-python3.13-httpx-sse-0.4.3/lib/python3.13/site-packages:/nix/store/y0n9fl0rk8f711z4j85jgv4nd3bj1z8q-python3.13-jsonschema-4.26.0/lib/python3.13/site-packages:/nix/store/nf8y5nv270g6mlg3piwb5qiz1xq88bif-python3.13-jsonpath-ng-1.8.0/lib/python3.13/site-packages:/nix/store/cz6m7bl9a877i0k1a05hrbhpffyckz32-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/zcbbrkpyh3059qgvpr3m95fbd5xqq9yn-python3.13-jsonschema-specifications-2025.9.1/lib/python3.13/site-packages:/nix/store/zmr2lg852c1n86jwq5bmgrk94891g7vq-python3.13-referencing-0.37.0/lib/python3.13/site-packages:/nix/store/114yzznqdqp8q10wbk78rhsf5hbxj4dd-python3.13-rpds-py-2026.6.3/lib/python3.13/site-packages:/nix/store/7sjw5rffqd77vlqkk5fk30w3lnhklfb8-python3.13-pydantic-settings-2.12.0/lib/python3.13/site-packages:/nix/store/78li3vs46chixdy6svlwwx97dwgvvqy9-python3.13-python-dotenv-1.2.2/lib/python3.13/site-packages:/nix/store/b1r8zshp3hgwpmjj8d9c19msnvbrfvfz-python3.13-pyjwt-2.13.0/lib/python3.13/site-packages:/nix/store/1nyzrzn9422941kas32ppzl9sjk57sms-python3.13-python-multipart-0.0.32/lib/python3.13/site-packages:/nix/store/c3mhq6m2my6qwc9nbgirk599a0d9nl6l-python3.13-sse-starlette-3.2.0/lib/python3.13/site-packages:/nix/store/i3r5m3y401h8jjprngszcblh9agjm9ag-python3.13-uvicorn-0.51.0/lib/python3.13/site-packages:/nix/store/3m26qjg12l3bw8fiq3hskpdzg7skxvi2-python3.13-mistral-common-1.11.7/lib/python3.13/site-packages:/nix/store/9v4a2z6yag6rvx436w77ic404smiq6hc-python3.13-pillow-12.3.0/lib/python3.13/site-packages:/nix/store/z8hq00nf9a36gdnprbhl9yd8cjjmrh2a-python3.13-pydantic-extra-types-2.11.0/lib/python3.13/site-packages:/nix/store/vpc138xaxxg76n0rs58pbhcin7r2xwnj-python3.13-tiktoken-0.12.0/lib/python3.13/site-packages:/nix/store/4q0gal3mb127qgyidlnrn2hgna98f889-python3.13-blobfile-3.2.0/lib/python3.13/site-packages:/nix/store/g2fpkmh9l473n914q20w1f8qn9yn8jf8-python3.13-pycryptodomex-3.23.0/lib/python3.13/site-packages:/nix/store/c5swzlxdjapldxqqm9h02b8p2w763vlf-python3.13-lxml-6.1.1/lib/python3.13/site-packages:/nix/store/x5fvs30qm0pp0rixarwmyj90s9m3w0ml-python3.13-model-hosting-container-standards-0.1.16/lib/python3.13/site-packages:/nix/store/b96inf956mfnnsda4ap3cwgv9w8vjakg-python3.13-jmespath-1.1.0/lib/python3.13/site-packages:/nix/store/27dq8q7bqdizn7xhd4g4b48wawyrgii7-python3.13-supervisor-4.3.0/lib/python3.13/site-packages:/nix/store/n5snl1x85p50rxmn9cfkgrcwnc0pi501-python3.13-msgspec-0.21.1/lib/python3.13/site-packages:/nix/store/41liic32nj1r4wgylvns6pjw0xnc98ln-python3.13-numba-0.66.0/lib/python3.13/site-packages:/nix/store/2n1jg7n6wmhlzskq4lv18mbc9pggvm10-python3.13-llvmlite-0.48.0/lib/python3.13/site-packages:/nix/store/plz88j123kjmj3hmdv2x74y73s98bl3n-python3.13-openai-2.41.1/lib/python3.13/site-packages:/nix/store/dnqqg01dawjfilr00jh437hkkmdak2kr-python3.13-httpx-aiohttp-0.1.12/lib/python3.13/site-packages:/nix/store/bd5nxx5mpcq29xbdxf7h8ma1yk7six74-python3.13-websockets-16.1/lib/python3.13/site-packages:/nix/store/xg7dmv84xiba7vx1dypgp4f3r2f4yv22-python3.13-sounddevice-0.5.5/lib/python3.13/site-packages:/nix/store/kvl6y8spcn9nqdrl5aj6wkq6pm8djiyk-python3.13-openai-harmony-0.0.8/lib/python3.13/site-packages:/nix/store/6svkj010l74wiawgflg17fw5jah3sv3s-python3.13-opencv-python-headless-4.13.0/lib/python3.13/site-packages:/nix/store/jqxpwilkkz8ihkxf8g6jdjygzv297nsb-opencv-4.13.0/lib/python3.13/site-packages:/nix/store/fhcgnw8cj444fw90p2nw69hgja6qr07y-python3.13-opentelemetry-api-1.43.0/lib/python3.13/site-packages:/nix/store/bs9cnvm1krsq4w2irjrf6rhd7zy8nwhv-python3.13-deprecated-1.3.1/lib/python3.13/site-packages:/nix/store/yfhijb3nnx93x6z7682vdc0sj8m27rlh-python3.13-wrapt-2.2.2/lib/python3.13/site-packages:/nix/store/8f30ja68rjc6010hk1f8adj9wyvj5ipa-python3.13-opentelemetry-exporter-otlp-1.43.0/lib/python3.13/site-packages:/nix/store/jc4pqhh4m49vx88d073liqk0vxkarxh4-python3.13-opentelemetry-exporter-otlp-proto-grpc-1.43.0/lib/python3.13/site-packages:/nix/store/0fqqvvdpv85vnqmq2s19qwcn7k7sdrzp-python3.13-googleapis-common-protos-1.73.0/lib/python3.13/site-packages:/nix/store/z94zk5zxpnpbzkcnksks4lgkwrgs4mjb-python3.13-opentelemetry-exporter-otlp-proto-common-1.43.0/lib/python3.13/site-packages:/nix/store/rzvvgjshrarn3s1vb7a0imd09xszx2ck-python3.13-opentelemetry-proto-1.43.0/lib/python3.13/site-packages:/nix/store/ws7v0igpnjs30a8sca0k4bjggc2xkxrw-python3.13-opentelemetry-exporter-otlp-proto-http-1.43.0/lib/python3.13/site-packages:/nix/store/hcx96f5j0svq6rl81p88rgwk6s5js3k9-python3.13-opentelemetry-sdk-1.43.0/lib/python3.13/site-packages:/nix/store/kil4bjfffly8z865lfyvrkqi6kkv6yy7-python3.13-opentelemetry-semantic-conventions-0.64b0/lib/python3.13/site-packages:/nix/store/nz8c44148yfxnvvgcs921rr1qridwzmz-python3.13-opentelemetry-semantic-conventions-ai-0.5.1/lib/python3.13/site-packages:/nix/store/6qz9an50zxas5pfiid166slmm5ix01ri-python3.13-outlines-1.2.12/lib/python3.13/site-packages:/nix/store/irb43v0kjrcgybh1wgihigvhvbjk88xx-python3.13-cloudpickle-3.1.2/lib/python3.13/site-packages:/nix/store/0vvlzkbm193dn9m7h4j48zdldyyxrjim-python3.13-diskcache-5.6.3/lib/python3.13/site-packages:/nix/store/cb9z3jc14qmb9l8smw6h2zav5bcykw36-python3.13-genson-1.3.0/lib/python3.13/site-packages:/nix/store/3xr4148s5vvd8xca805cqpwc47cvdzis-python3.13-lark-1.3.1/lib/python3.13/site-packages:/nix/store/fcr7x014qbf7hdy4yjcc4h02syjphm13-python3.13-nest-asyncio-1.6.0/lib/python3.13/site-packages:/nix/store/ndp17cmgf8xh4sjn694mhl5hcdw720sj-python3.13-outlines-core-0.2.14/lib/python3.13/site-packages:/nix/store/l32nsfj0riagqv7v2zqp7c7aqdmgdxja-python3.13-pycountry-26.2.16/lib/python3.13/site-packages:/nix/store/101a077drx1p8qb48isrv3zldvsg7sz9-python3.13-partial-json-parser-0.2.1.1.post7/lib/python3.13/site-packages:/nix/store/krlgrk233sq14fc3f45mrqp39jb8p0x8-python3.13-prometheus-fastapi-instrumentator-8.0.2/lib/python3.13/site-packages:/nix/store/b9aqy5ib755m56bh5zz2kr35qpv2nhwf-python3.13-prometheus-client-0.25.0/lib/python3.13/site-packages:/nix/store/fbmz0xr8spmv6p6z35x0a5v2alzqknq3-python3.13-asgiref-3.11.1/lib/python3.13/site-packages:/nix/store/1iaisxar1ssd59vn5s16qbkhcak0ziwk-python3.13-py-cpuinfo-9.0.0-unstable-2022-11-20/lib/python3.13/site-packages:/nix/store/hxxmdz47sq81hi75qazc7kpid4s684p8-python3.13-pybase64-1.4.3/lib/python3.13/site-packages:/nix/store/8pgvpsg60xrdmrybpiwr24w2g0na6rg5-python3.13-python-json-logger-4.0.0/lib/python3.13/site-packages:/nix/store/mnfv9i471q36j83w1kh5c7jnq49k3460-python3.13-pyzmq-27.1.0/lib/python3.13/site-packages:/nix/store/1iq4blgkalxji36gv6sdliidd2m1fj3h-python3.13-ray-2.56.1/lib/python3.13/site-packages:/nix/store/2j8fd91d5xql93qrl2pr2gx1039gnvw2-python3.13-msgpack-1.2.1/lib/python3.13/site-packages:/nix/store/j2yw9hsczmps821417xip3jfx1rgqgc4-python3.13-setproctitle-1.3.7/lib/python3.13/site-packages:/nix/store/sc5s5kpsdhsh9kjfwrgnidffpyiz7n06-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages:/nix/store/19dnh445cp1lpxhymi130mphh4w8h3lx-python3.13-torchcodec-0.14.0/lib/python3.13/site-packages:/nix/store/av5ns8m0lzbmh8jkicwnfhqg7qhbbhlb-python3.13-torchvision-0.27.0/lib/python3.13/site-packages:/nix/store/b0ph40bphm4lynih2w7igih44x3iqh2v-python3.13-xformers-0.0.35/lib/python3.13/site-packages:/nix/store/l8cfj6c73psrclb4bcm58zqh0zhc56nw-python3.13-xgrammar-0.1.33/lib/python3.13/site-packages:/nix/store/vsdvs6jjmg5ck075wjahmgybdmkdbyxa-python3.13-httptools-0.8.0/lib/python3.13/site-packages:/nix/store/xfgpa4p81dqxjm8rfprbslnk6k0vi8hi-python3.13-uvloop-0.22.1/lib/python3.13/site-packages:/nix/store/0qnz8jcxydlgdzh6j6613cdpaqza3xv7-python3.13-watchfiles-1.2.0/lib/python3.13/site-packages:/nix/store/f0rlcva8iyx41ldqfr5l555inlhiyj6b-python3.13-py-libnuma-1.2/lib/python3.13/site-packages:/nix/store/aihp1b5bb49f4xwy1pzy4ms435ansvvs-python3-3.13.14/lib/python313.zip:/nix/store/aihp1b5bb49f4xwy1pzy4ms435ansvvs-python3-3.13.14/lib/python3.13:/nix/store/aihp1b5bb49f4xwy1pzy4ms435ansvvs-python3-3.13.14/lib/python3.13/lib-dynload:/nix/store/ij9gl9ihpv8w1mbj8lrvx90ybm3dvj34-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_vendor&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/build/source/.deps&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=20&#x27;]&#x27; returned non-zero exit status 1.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
