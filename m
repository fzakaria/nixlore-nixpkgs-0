From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ollama: 0.6.1 -> 0.6.2
Date: Tue, 19 May 2026 22:50:14 +0000
Message-ID: <517750.c4492733447@nixpkgs.nixlore.dev>
In-Reply-To: <517750@nixpkgs.nixlore.dev>
References: <517750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517750#issuecomment-4492733447
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517750`
Commit: [`29eba5a0a882a0678d5783d3e6266bcf804d32e3`](https://github.com/NixOS/nixpkgs/commit/29eba5a0a882a0678d5783d3e6266bcf804d32e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29eba5a0a882a0678d5783d3e6266bcf804d32e3..pull/517750/head))
Merge: [`612ef1d9666d38a5cc2983461a8ac00b65d2a23d`](https://github.com/NixOS/nixpkgs/commit/612ef1d9666d38a5cc2983461a8ac00b65d2a23d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26128360691

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 56 packages built:

- alpaca
- beanhub-cli (python313Packages.beanhub-cli)
- beanhub-cli.dist (python313Packages.beanhub-cli.dist)
- frigate
- newelle
- oterm
- oterm.dist
- python313Packages.beanhub-inbox
- python313Packages.beanhub-inbox.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.ollama
- python313Packages.ollama.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.beanhub-cli
- python314Packages.beanhub-cli.dist
- python314Packages.beanhub-inbox
- python314Packages.beanhub-inbox.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.llm-ollama
- python314Packages.llm-ollama.dist
- python314Packages.ollama
- python314Packages.ollama.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- seagoat
- seagoat.dist
- tests.home-assistant-components.ollama
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=4&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 56 packages built:

- alpaca
- beanhub-cli (python313Packages.beanhub-cli)
- beanhub-cli.dist (python313Packages.beanhub-cli.dist)
- frigate
- newelle
- oterm
- oterm.dist
- python313Packages.beanhub-inbox
- python313Packages.beanhub-inbox.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.ollama
- python313Packages.ollama.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.beanhub-cli
- python314Packages.beanhub-cli.dist
- python314Packages.beanhub-inbox
- python314Packages.beanhub-inbox.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.llm-ollama
- python314Packages.llm-ollama.dist
- python314Packages.ollama
- python314Packages.ollama.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- seagoat
- seagoat.dist
- tests.home-assistant-components.ollama
- textlsp
- textlsp.dist

---

Error logs: `aarch64-linux`

vllm
<pre>13&#x27;, &#x27;-DVLLM_PYTHON_PATH=/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python3.13/site-packages:/nix/store/adqjgpk7p69vlvrj86lssyghkblp45zb-python3.13-wheel-0.46.1/lib/python3.13/site-packages:/nix/store/x9a0hvz3gjvmiv1zffmvjmibpv0zs6px-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/2rsbwpn13i3x1xqwwhxisch99pj2n2lf-python3.13-installer-1.0.0/lib/python3.13/site-packages:/nix/store/1vmgifnr4x1m2x5knlk6s46mpx3d9mcq-python3.13-cmake-4.1.2/lib/python3.13/site-packages:/nix/store/jw62fajqlx28h8rc6c9x960688jvf32b-python3.13-protobuf-7.34.1/lib/python3.13/site-packages:/nix/store/3w5wcn0bjii89bs61zfw5zj1l3m6qaww-python3.13-typing-extensions-4.15.0/lib/python3.13/site-packages:/nix/store/8f51j3lmcjphkzqdrnbnnd88mbs51dz4-python3.13-grpcio-1.80.0/lib/python3.13/site-packages:/nix/store/5jvj8wbpxbbykmri9g2hzwgnbhsyrwpl-python3.13-setuptools-80.10.1/lib/python3.13/site-packages:/nix/store/frcsa2i514dp54vpwlqa9kzq5bs9c0pi-python3.13-grpcio-tools-1.80.0/lib/python3.13/site-packages:/nix/store/9bf44cglpwsjl97j85mnf1pq9q6n0d24-python3.13-jinja2-3.1.6/lib/python3.13/site-packages:/nix/store/1wy09k8frkdz97s5bssyjg8zdscgmrda-python3.13-markupsafe-3.0.3/lib/python3.13/site-packages:/nix/store/dsbnvsajd7166vnfsnqi16ckr1iw3xl2-python3.13-ninja-1.13.2/lib/python3.13/site-packages:/nix/store/hnyn9jc1mchqiyrddgj5nlb19dvp5099-python3.13-setuptools-scm-9.2.2/lib/python3.13/site-packages:/nix/store/1pdp0cczbjmyv98k7migh556zcdfjs82-python3.13-astunparse-1.6.3/lib/python3.13/site-packages:/nix/store/6pv6p4zxgj05iylvh3clp5j0yijjz63w-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/ij7whkv0kqsyi84gm32vl8amarl5fc0h-python3.13-expecttest-0.3.0/lib/python3.13/site-packages:/nix/store/h98dj52qdgcnhny1qkszhwxxlmyqzl71-python3.13-filelock-3.20.3/lib/python3.13/site-packages:/nix/store/8x94mk0fddrqs0lhk0l3jsmjyz1pj9rv-python3.13-fsspec-2026.3.0/lib/python3.13/site-packages:/nix/store/254d03c2hvd0jjap4igvlvrbbh99cz07-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages:/nix/store/vdq5i06zj64ks1xmzgki8mil27wqh9r8-python3.13-attrs-25.4.0/lib/python3.13/site-packages:/nix/store/c1qlx2ylqa2hxiwgv4s9mn3hvxq5djp9-python3.13-sortedcontainers-2.4.0/lib/python3.13/site-packages:/nix/store/zxag6p2jwhj1rx4yc4r2m0q97ls91m4q-python3.13-networkx-3.6.1/lib/python3.13/site-packages:/nix/store/jch5ai3vfmgdis2c8ism9c7mavqdadvg-python3.13-psutil-7.2.2/lib/python3.13/site-packages:/nix/store/p8sajismwcq0jc23g6jmbablbwj22hzj-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/7scgpzymw3hvb9hsbsjq8pvj7anzb446-python3.13-requests-2.33.1/lib/python3.13/site-packages:/nix/store/5mg1z2nvarlac2gw9rhmnwsqcwgpxxsl-python3.13-certifi-2026.01.04/lib/python3.13/site-packages:/nix/store/6216c8xaxbljnds9pg4x1zkpk3qg47yd-python3.13-charset-normalizer-3.4.4/lib/python3.13/site-packages:/nix/store/l0wcsfrzpzjimrv53pp3l52zxaj60gv4-python3.13-idna-3.11/lib/python3.13/site-packages:/nix/store/2zlinqx4l8prssk1bfjqf98hhg75rg0c-python3.13-urllib3-2.6.3/lib/python3.13/site-packages:/nix/store/7402g0rsncaqayf6jbiwxvickz37xhq5-python3.13-sympy-1.14.0/lib/python3.13/site-packages:/nix/store/fkijmfwlp9l5nqn97hq3s48vsji4zfsb-python3.13-mpmath-1.3.0/lib/python3.13/site-packages:/nix/store/qn23fk3fmnh4hypyg9cibmvcjajihc75-python3.13-types-dataclasses-0.6.6/lib/python3.13/site-packages:/nix/store/sj47s88i0z9vdlg2pnpv2jk4xkk4s1wv-python3.13-pillow-12.2.0/lib/python3.13/site-packages:/nix/store/v2v4ygwbgisc7kw1sls9965k8lw168jq-python3.13-tensorboard-2.20.0/lib/python3.13/site-packages:/nix/store/4lvm03i8z29l9ndqshxkvfwf983rcc1f-python3.13-absl-py-2.3.1/lib/python3.13/site-packages:/nix/store/6cx8g71l4q77xz0i03i7dgl9ywcdxnra-python3.13-markdown-3.10.2/lib/python3.13/site-packages:/nix/store/8snds5z8nmy2adzcfglahkh44ak86mj5-python3.13-numpy-2.4.4/lib/python3.13/site-packages:/nix/store/4q2594qjmg9c1xwd659pvpqwfdg1h3wd-python3.13-tensorboard-data-server-0.7.2/lib/python3.13/site-packages:/nix/store/bm9vnzax5gs2q3wccl2jjf1zh3mcr8b1-python3.13-werkzeug-3.1.6/lib/python3.13/site-packages:/nix/store/mqgikcmr5xcc56pi9lglk129gi360yyh-python3.13-standard-imghdr-3.13.0/lib/python3.13/site-packages:/nix/store/mqp8pr49022808rv6svqwlvpk46c4aym-python3.13-pybind11-3.0.3/lib/python3.13/site-packages:/nix/store/sk3vms5mhd34n6jia6wkw0v3snp0ga6b-python3.13-triton-3.6.0/lib/python3.13/site-packages:/nix/store/iayf6jrh2fri24x7v5nlyc4x2xksfyqv-python3.13-torch-2.11.0/lib/python3.13/site-packages:/nix/store/vbw4sc3aqqss025crfdg6na13qgy6q8v-python3.13-cffi-2.0.0/lib/python3.13/site-packages:/nix/store/zw9ys1n9mynhnmm3qn1ai83jw9rzj56f-python3.13-pycparser-3.00/lib/python3.13/site-packages:/nix/store/38ryncyfb04bhdrv8bq7wh00jf4xsqjq-python3.13-aioprometheus-unstable-2023-03-14/lib/python3.13/site-packages:/nix/store/h3d7vfsy8i82kqi2alj5k8kqq8cc2aks-python3.13-orjson-3.11.7/lib/python3.13/site-packages:/nix/store/w7mzdly3638s60ipwyiqybf8mki83djf-python3.13-quantile-python-1.1/lib/python3.13/site-packages:/nix/store/fhrjyalabf38yar46fkv11pn0d8czb5j-python3.13-anthropic-0.97.0/lib/python3.13/site-packages:/nix/store/y1zbv29vsb46nc1cdigkx35zwr0vw476-python3.13-anyio-4.13.0/lib/python3.13/site-packages:/nix/store/mmq8g97nkxszlywnf9bcag7d9fkqzl50-python3.13-distro-1.9.0/lib/python3.13/site-packages:/nix/store/kqxvym01vvagw1k160kj4ygh15im8jpb-python3.13-docstring-parser-0.17.0/lib/python3.13/site-packages:/nix/store/2a3acdqyxsd2ay0j0655m6ddlxnpfpmk-python3.13-httpx-0.28.1/lib/python3.13/site-packages:/nix/store/xkz8840l9mxzcdyxm0szxilvrlv84ga7-python3.13-httpcore-1.0.9/lib/python3.13/site-packages:/nix/store/6sb263c00r922v8k1bxkhyc40d0qg2by-python3.13-h11-0.16.0/lib/python3.13/site-packages:/nix/store/49q8y7mqjvar0z5fjnns4imyy0161r35-python3.13-jiter-0.12.0/lib/python3.13/site-packages:/nix/store/s92zcyzr7z50mxawqy61q9f2avk4cm6c-python3.13-pydantic-2.12.5/lib/python3.13/site-packages:/nix/store/ym1l40908gdqg0k7mvhlzgz7xm7hrfij-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages:/nix/store/mpcxj3bdybldfps0sp0bf4aqvwsf8kgf-python3.13-pydantic-core-2.41.5/lib/python3.13/site-packages:/nix/store/nhm23rbc3f9118k0qf6xb02y866m9nds-python3.13-typing-inspection-0.4.2/lib/python3.13/site-packages:/nix/store/bjvs3bq7f9cb9gwak5h05h1hfp8zzgzv-python3.13-sniffio-1.3.1/lib/python3.13/site-packages:/nix/store/s4a2qni26sf3gpwbq7h857xbym2awr2r-python3.13-bitsandbytes-0.49.2/lib/python3.13/site-packages:/nix/store/fvriqf0s1rxx8kncg6nzcf3wa88lq7f1-python3.13-scipy-1.17.1/lib/python3.13/site-packages:/nix/store/x02ykw2wzp7wzccwr501l79yy37sw1kb-python3.13-trove-classifiers-2026.1.14.14/lib/python3.13/site-packages:/nix/store/lf8g876y6fb6wcdfq98y01dkrbi31sl1-python3.13-blake3-1.0.8/lib/python3.13/site-packages:/nix/store/c1grcx0vqf2api532h6sj3zqa9k3qky3-python3.13-cachetools-6.2.4/lib/python3.13/site-packages:/nix/store/6ghfxcnwnj2gy43cxchb3s64fzgkpc9b-python3.13-cbor2-5.8.0/lib/python3.13/site-packages:/nix/store/82ld5k9w09fgnjj111s0skl2h0zri2bg-python3.13-compressed-tensors-0.15.0.1/lib/python3.13/site-packages:/nix/store/9jgxn98bs8bq54xw5spxr1rgw309qxql-python3.13-frozendict-2.4.7/lib/python3.13/site-packages:/nix/store/lvr480bqal747gbisj30pcvfyd7f3y50-python3.13-loguru-0.7.3/lib/python3.13/site-packages:/nix/store/imz6hp8bjxq69ipda8v9vg21fsrga8db-python3.13-transformers-5.5.4/lib/python3.13/site-packages:/nix/store/ili05j2i7xxwx210vfr8gbw3v5hacc6a-python3.13-huggingface-hub-1.10.2/lib/python3.13/site-packages:/nix/store/d79jqzy3vbm7y132andlwxf0wm1nhbky-python3.13-hf-xet-1.4.3/lib/python3.13/site-packages:/nix/store/p76ngsymkbj5gnqvqhgl6q30l2mbsl6f-python3.13-tqdm-4.67.1/lib/python3.13/site-packages:/nix/store/vf2fcdmizi8wqh098d3v0lwiwavpq63c-python3.13-typer-0.24.0/lib/python3.13/site-packages:/nix/store/mb1k3jz2xdki8mryiwlwkz83c6idpylx-python3.13-annotated-doc-0.0.4/lib/python3.13/site-packages:/nix/store/z1pdwppy9nxf120i26mcm6x4hdz5ig8w-python3.13-click-8.3.1/lib/python3.13/site-packages:/nix/store/x4rai0cn2l9izvd78r7z9nb0gcpi2mqx-python3.13-rich-14.3.3/lib/python3.13/site-packages:/nix/store/l1x8086qkk9pkh5afa8f862z5d975v4s-python3.13-markdown-it-py-4.0.0/lib/python3.13/site-packages:/nix/store/macp6ff4il51gh4yq4yav21kang9j9vq-python3.13-mdurl-0.1.2/lib/python3.13/site-packages:/nix/store/jbdvw6amh550rpdc7bi7i9ghbpj8pd78-python3.13-pygments-2.20.0/lib/python3.13/site-packages:/nix/store/k1b3ralp9ap5539cv0ahgppwgp57lksy-python3.13-shellingham-1.5.4/lib/python3.13/site-packages:/nix/store/nc8akb67jr3gpkwjvw6rdz8c0bk6jdj3-python3.13-regex-2026.2.19/lib/python3.13/site-packages:/nix/store/lvzi91jwjif8i22k9nfp2fakn9vgn83b-python3.13-safetensors-0.7.0/lib/python3.13/site-packages:/nix/store/n1hvzb3rnnqfnqwpdwmbcdy6z0z2mixw-python3.13-tokenizers-0.22.2/lib/python3.13/site-packages:/nix/store/zz4n18jgdgj56iwl15bfh2gq7kr849ih-python3.13-depyf-0.20.0/lib/python3.13/site-packages:/nix/store/zgm3g3l2rv9rsjlfz3113qiwlrl60ax4-python3.13-astor-0.8.1-unstable-2024-03-30/lib/python3.13/site-packages:/nix/store/s4qdnapdbp8kc1ys5v6viwgy6zkcjr7l-python3.13-dill-0.4.1/lib/python3.13/site-packages:/nix/store/kkirh778mz9fkkm41bn3wqpjcdyj3lix-python3.13-einops-0.8.1/lib/python3.13/site-packages:/nix/store/dklmb03q4sp39nwaxpy4bj8pn9x4yvcj-python3.13-fastapi-0.128.0/lib/python3.13/site-packages:/nix/store/cdqd6r55s0xnl79wwdpgrhxd8l6x23r1-python3.13-starlette-0.52.1/lib/python3.13/site-packages:/nix/store/j3mdv9pzfzflqr5rhjlddf66igs16zkv-python3.13-gguf-9101/lib/python3.13/site-packages:/nix/store/807anck6ccilph08n714ihssy5wz9hi9-python3.13-grpcio-reflection-1.80.0/lib/python3.13/site-packages:/nix/store/b5938xwjpr9fr0gqb28h3qn811s91d6q-python3.13-ijson-3.5.0/lib/python3.13/site-packages:/nix/store/7q3j4x2aszkmniwlpjh1qanrgx35yi58-python3.13-importlib-metadata-9.0.0/lib/python3.13/site-packages:/nix/store/3v4jpxpdha0vahyz1pvd2nq5dvyj4w5i-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/i96dnkal40ywkvf8ya9qixv5zrvyz17b-python3.13-zipp-3.23.1/lib/python3.13/site-packages:/nix/store/yys6w0iikgzm2xyjwrm1ygxlja1rrfp5-python3.13-llguidance-1.7.5/lib/python3.13/site-packages:/nix/store/7y8f5rnkc6vhrai6qvysk5bd63v5v71k-python3.13-lm-format-enforcer-0.11.3/lib/python3.13/site-packages:/nix/store/9y2ip9vjfxsmgxyksqihlzga8sap6573-python3.13-interegular-0.3.3/lib/python3.13/site-packages:/nix/store/bv3bnvi05idi2hlbr91ja5n71ny7ca4v-python3.13-mcp-1.26.0/lib/python3.13/site-packages:/nix/store/y73p2bpva1x62a08inyqahz4a3vba99r-python3.13-httpx-sse-0.4.3/lib/python3.13/site-packages:/nix/store/c7q33sqpzvws26y7nvfkpy5hds7yha78-python3.13-jsonschema-4.26.0/lib/python3.13/site-packages:/nix/store/brpyvajffns6603982jwx1vd5kfq0plh-python3.13-jsonpath-ng-1.7.0/lib/python3.13/site-packages:/nix/store/b62rc7l5sbl07nc6h1fm5533axwp6mr9-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/7xib1gh01400ji1bcbdnxq9n6am8nd8i-python3.13-jsonschema-specifications-2025.9.1/lib/python3.13/site-packages:/nix/store/04xzvkihv2khs5bwrb3adraxnkzzi5r3-python3.13-referencing-0.37.0/lib/python3.13/site-packages:/nix/store/x5pnxwfgkjip1qklhgilc3r9rxa7bcv7-python3.13-rpds-py-0.30.0/lib/python3.13/site-packages:/nix/store/aisz3i143yrilkz69dicls8ir4wl3530-python3.13-pydantic-settings-2.12.0/lib/python3.13/site-packages:/nix/store/7g61gnzfkhsccap1k0qabqpwdsl1a6vs-python3.13-python-dotenv-1.2.1/lib/python3.13/site-packages:/nix/store/2gn0w4nxhbakqx53fscrx9j0rg1kj6j7-python3.13-pyjwt-2.12.1/lib/python3.13/site-packages:/nix/store/nfjnxf5kmcn0d3s5z8g78c6ksscr5syp-python3.13-python-multipart-0.0.22/lib/python3.13/site-packages:/nix/store/s7m7q4zyfzc724mza4yi2vifwagjd6n7-python3.13-sse-starlette-3.2.0/lib/python3.13/site-packages:/nix/store/mxd5j19dld3rjpfw4p18plb376cq7s30-python3.13-uvicorn-0.40.0/lib/python3.13/site-packages:/nix/store/9fv2qh3jin2iyljfpy1xbanx3kagkpaw-python3.13-mistral-common-1.8.8/lib/python3.13/site-packages:/nix/store/7rql2zbhibi4pjpx6cnl0nfxx7h4mv0l-python3.13-opencv-python-headless-4.13.0/lib/python3.13/site-packages:/nix/store/6llg4r9sadz9y2vmlj6zbiyd66i75b8v-opencv-4.13.0/lib/python3.13/site-packages:/nix/store/4njqfddwhmn9wl512p6spbz3s1am24mj-python3.13-pydantic-extra-types-2.11.0/lib/python3.13/site-packages:/nix/store/avxdvvwi6kbgk6zdlg1yw7f2b6dlls0k-python3.13-sentencepiece-0.2.1/lib/python3.13/site-packages:/nix/store/2a7x2qis6bl3crs3k2wlsxhmr7mqbvfy-python3.13-tiktoken-0.12.0/lib/python3.13/site-packages:/nix/store/78rpfry3zc5jirg4gn4k2r69pkg1jn6d-python3.13-blobfile-3.1.0/lib/python3.13/site-packages:/nix/store/jzisvq1ghfwhqgnpcrzhl52d515dqn6k-python3.13-pycryptodomex-3.23.0/lib/python3.13/site-packages:/nix/store/izw9v90niav9g55nz048jx1gp28lg6r7-python3.13-lxml-6.0.2/lib/python3.13/site-packages:/nix/store/1b0hvcrmq7xkab6khcqfhd50bp0lhyax-python3.13-model-hosting-container-standards-0.1.14/lib/python3.13/site-packages:/nix/store/wd2m3ciakgivi2iapjka0xs2p1viapcn-python3.13-jmespath-1.0.1/lib/python3.13/site-packages:/nix/store/y1kxmil1g2cz6z83iyr9qihnrbbpj2in-python3.13-supervisor-4.3.0/lib/python3.13/site-packages:/nix/store/x7iw0ymf1bcj23qbpnrp60fxzrarkjbk-python3.13-msgspec-0.20.0/lib/python3.13/site-packages:/nix/store/vbq6hvvgfsrvsvslb8h7bphazccxng02-python3.13-numba-0.63.1/lib/python3.13/site-packages:/nix/store/735ny8dpz2y581zfs58kkda7cxkl3fi1-python3.13-llvmlite-0.46.0/lib/python3.13/site-packages:/nix/store/c1zkzj1ll29wzswmm861ml02b6fzzy5d-python3.13-openai-2.31.0/lib/python3.13/site-packages:/nix/store/828x6n9sk3wqp6l1301s1v74fqr97bxp-python3.13-aiohttp-3.13.4/lib/python3.13/site-packages:/nix/store/m09w3y0p2j0i0p696iy45hd51g1ih15j-python3.13-aiohappyeyeballs-2.6.1/lib/python3.13/site-packages:/nix/store/wnhdy6nnq3dn8nfi16h6pkkk41fd7bym-python3.13-aiosignal-1.4.0/lib/python3.13/site-packages:/nix/store/gp4yscidn3rqx566d0xxbw7p4dx8x80d-python3.13-frozenlist-1.8.0/lib/python3.13/site-packages:/nix/store/698kmbwnxc8llz7baszacxvfmxj60lvr-python3.13-multidict-6.7.1/lib/python3.13/site-packages:/nix/store/3nqbfjw1jcw6qyjikm1viwza16zsnakk-python3.13-propcache-0.4.1/lib/python3.13/site-packages:/nix/store/id80yx3rfhr7jsv16fbxlkjb8s7w06ix-python3.13-yarl-1.23.0/lib/python3.13/site-packages:/nix/store/j861cn0z01fdcvvmhjw8zy1l9rbjbj5z-python3.13-aiodns-4.0.0/lib/python3.13/site-packages:/nix/store/ijb4xzmhqz908i2qxihqyja6anph2yb5-python3.13-pycares-5.0.1/lib/python3.13/site-packages:/nix/store/z26nrx48d5970xq2nrxmq78cma2givwm-python3.13-brotli-1.2.0/lib/python3.13/site-packages:/nix/store/d2006k05px9jrbhdi3ivvhi7r2gmvw6k-python3.13-backports-zstd-1.3.0/lib/python3.13/site-packages:/nix/store/ynpm2jggxl06rhn62q4bdwqd1dppaqkn-python3.13-httpx-aiohttp-0.1.12/lib/python3.13/site-packages:/nix/store/42922nz3jal210ckn1f46swdm17sq7sl-python3.13-websockets-16.0/lib/python3.13/site-packages:/nix/store/ii13zbh3mcx1985qznj093ajbk2n2c7v-python3.13-sounddevice-0.5.3/lib/python3.13/site-packages:/nix/store/qzw9cwpv8c0icx8z7f83m6gq7jwdf69c-python3.13-openai-harmony-0.0.8/lib/python3.13/site-packages:/nix/store/cxkyr8c9n4fsv9d79gm9dk8rdxwvwiif-python3.13-opentelemetry-api-1.34.0/lib/python3.13/site-packages:/nix/store/76jnlvk4gh8linjkr2r7ki7ab4kfgimi-python3.13-deprecated-1.3.1/lib/python3.13/site-packages:/nix/store/qal6wbvw9xd721shc0an2vsvaq5jhf8s-python3.13-wrapt-1.17.2/lib/python3.13/site-packages:/nix/store/d83rj2xm8gmdyw8r8rx30m7l0s4nlbv1-python3.13-opentelemetry-exporter-otlp-1.34.0/lib/python3.13/site-packages:/nix/store/j795lbf2h34qdvzn7ckz55b6jbpfpdrq-python3.13-opentelemetry-exporter-otlp-proto-grpc-1.34.0/lib/python3.13/site-packages:/nix/store/4ch1sg4g76ndm1nsbigc7b8a8q276gr6-python3.13-googleapis-common-protos-1.73.0/lib/python3.13/site-packages:/nix/store/wp8cdlakkjcv9mns02rfizddbmy52095-python3.13-opentelemetry-exporter-otlp-proto-common-1.34.0/lib/python3.13/site-packages:/nix/store/7y1cnapvwarq9xph1p884qchy8fjkk7q-python3.13-opentelemetry-proto-1.34.0/lib/python3.13/site-packages:/nix/store/4xz0a3kdw2y8mj217z7ydzk400flxhxp-python3.13-opentelemetry-exporter-otlp-proto-http-1.34.0/lib/python3.13/site-packages:/nix/store/9gvf9ivlqx4wk1mxzrcs8syqbjxl2myg-python3.13-opentelemetry-sdk-1.34.0/lib/python3.13/site-packages:/nix/store/n84pwvbh7s6m8zapi40qwxdp4jgybc8x-python3.13-opentelemetry-semantic-conventions-0.55b0/lib/python3.13/site-packages:/nix/store/azakis0r8csl80d65p30js7d8fsgd4vm-python3.13-outlines-1.2.12/lib/python3.13/site-packages:/nix/store/grg5bgkydzdbkr1wq0za9db66hrallmf-python3.13-cloudpickle-3.1.2/lib/python3.13/site-packages:/nix/store/1585v2wiwqy3rcl1bwjzkgqfy3lpmr7m-python3.13-datasets-4.5.0/lib/python3.13/site-packages:/nix/store/zh87w031hq2ldq3i409di8m86di13p9j-python3.13-multiprocess-0.70.19/lib/python3.13/site-packages:/nix/store/csn5gdbxwsf7l88higgxx5p1hdsaiggh-python3.13-pandas-2.3.3/lib/python3.13/site-packages:/nix/store/c5g228w4cc7klqhjxcx4c2ihwaydpadf-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/24v1989q3q5cd0ywadnpdq7jp3p08bvh-python3.13-pytz-2026.1.post1/lib/python3.13/site-packages:/nix/store/gy39rzykpqj25w2d16pgkmmc1wb7wcks-python3.13-tzdata-2026.1/lib/python3.13/site-packages:/nix/store/f0pi8nipzjdg2q6ngg4r8bz9mgrvj4ga-python3.13-pyarrow-23.0.0/lib/python3.13/site-packages:/nix/store/fsmkl83c4igihixqd2dw8d9shyh0d06w-python3.13-xxhash-3.6.0/lib/python3.13/site-packages:/nix/store/acpnwqwcg8h9456yfp2vmwm221g10faq-python3.13-diskcache-5.6.3/lib/python3.13/site-packages:/nix/store/k6q8w3qmxdsz1952r4drwqvjq5by86fn-python3.13-genson-1.3.0/lib/python3.13/site-packages:/nix/store/hh439xvyflmg1ydycx9viqds4a7mq508-python3.13-lark-1.3.1/lib/python3.13/site-packages:/nix/store/9mdhwh1irjrj0iy01njpvjhc0xlm58nd-python3.13-nest-asyncio-1.6.0/lib/python3.13/site-packages:/nix/store/z3ix2dmcpcrybbfzzw374wspr4l49sni-python3.13-outlines-core-0.2.14/lib/python3.13/site-packages:/nix/store/ylqgy6j491w511xj3xm7f6kkfvy52r9z-python3.13-pycountry-26.2.16/lib/python3.13/site-packages:/nix/store/5y0ydwxky9h4jzm9s0kn3dl1qylc2fbx-python3.13-partial-json-parser-0.2.1.1.post7/lib/python3.13/site-packages:/nix/store/kxdyr1jc87m8qhh8ajn7w7vb412wp0wc-python3.13-prometheus-fastapi-instrumentator-7.1.0/lib/python3.13/site-packages:/nix/store/qym4f9225qjizalv1x4y6708f0mva6qz-python3.13-prometheus-client-0.24.1/lib/python3.13/site-packages:/nix/store/m6xfa489a85v6wg5zink16wjnfjijx2k-python3.13-asgiref-3.11.0/lib/python3.13/site-packages:/nix/store/h68mysmzp655gbpjqfngv6fj6nlc2q1i-python3.13-py-cpuinfo-9.0.0-unstable-2022-11-20/lib/python3.13/site-packages:/nix/store/bblaz4q17i49fikx9jq39n35kg4ffsa2-python3.13-pybase64-1.4.3/lib/python3.13/site-packages:/nix/store/yklmh3ji5jdqav6rr5p4y45rjzb02pcr-python3.13-python-json-logger-4.0.0/lib/python3.13/site-packages:/nix/store/c5ahy2fwgfgzwamwcyvx580lci158084-python3.13-pyzmq-27.1.0/lib/python3.13/site-packages:/nix/store/ki6nd7f6dsncz68j4zkk8nh3sii6wqmz-python3.13-ray-2.55.1/lib/python3.13/site-packages:/nix/store/xjya64vbmws7l10s80iglv2kc8j08fm7-python3.13-msgpack-1.1.2/lib/python3.13/site-packages:/nix/store/dy2spbldm8k6a0f4vb2g7pcabz1v4f3l-python3.13-setproctitle-1.3.7/lib/python3.13/site-packages:/nix/store/z7pqdpqd5vvgvfmdpnprp28xi5a9ff35-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages:/nix/store/ijpcsm7kivmhcc8ikp45rh6dp2r81sln-python3.13-torchcodec-0.11.1/lib/python3.13/site-packages:/nix/store/zqrgkzfmqvv2cn771fjg76xfbpngf9jy-python3.13-torchvision-0.26.0/lib/python3.13/site-packages:/nix/store/xbipbisqgdbbv8ksgxjl25ylhsw0wzli-python3.13-xformers-0.0.35/lib/python3.13/site-packages:/nix/store/9fis6s5nqigrjfjyd82mx48fpj35jiaz-python3.13-xgrammar-0.1.33/lib/python3.13/site-packages:/nix/store/v7dhmw4hmg99nqcx5is90fr6a0bycw6c-python3.13-httptools-0.7.1/lib/python3.13/site-packages:/nix/store/8xf574lx3vnpnhpni5pf7n63shmi1gsw-python3.13-uvloop-0.22.1/lib/python3.13/site-packages:/nix/store/c208v2wsc8qhg8g8qh2b8s2cm35x32m4-python3.13-watchfiles-1.1.1/lib/python3.13/site-packages:/nix/store/ywr2fz9gb6h52051dzi0qsnls76rmgfx-python3.13-py-libnuma-1.2/lib/python3.13/site-packages:/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python313.zip:/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python3.13:/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python3.13/lib-dynload:/nix/store/5jvj8wbpxbbykmri9g2hzwgnbhsyrwpl-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_vendor:/nix/store/frcsa2i514dp54vpwlqa9kzq5bs9c0pi-python3.13-grpcio-tools-1.80.0/lib/python3.13/site-packages/grpc_tools/_proto&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/build/source/.deps&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=4&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- oterm
- oterm.dist

  :white_check_mark: 50 packages built:

- beanhub-cli (python313Packages.beanhub-cli)
- beanhub-cli.dist (python313Packages.beanhub-cli.dist)
- python313Packages.beanhub-inbox
- python313Packages.beanhub-inbox.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.ollama
- python313Packages.ollama.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.beanhub-cli
- python314Packages.beanhub-cli.dist
- python314Packages.beanhub-inbox
- python314Packages.beanhub-inbox.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.llm-ollama
- python314Packages.llm-ollama.dist
- python314Packages.ollama
- python314Packages.ollama.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- seagoat
- seagoat.dist
- textlsp
- textlsp.dist
