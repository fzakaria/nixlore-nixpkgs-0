From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-pathfinder: 1.4.0 -> 1.5.3; python3Packages.cuda-bindings: 12.8.0 -> 12.9.6
Date: Mon, 20 Apr 2026 16:10:37 +0000
Message-ID: <511746.c4282433585@nixpkgs.nixlore.dev>
In-Reply-To: <511746@nixpkgs.nixlore.dev>
References: <511746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511746#issuecomment-4282433585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511746 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `b618c222a23fd78289a17c6d7f6acb276a4b6a48`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- tebreak
- tebreak.dist

  :x: 16 packages failed to build:

- python313Packages.torch-bin
- python313Packages.torch-bin.dist
- python313Packages.torchaudio-bin
- python313Packages.torchaudio-bin.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchvision-bin
- python313Packages.torchvision-bin.dist
- python314Packages.torch-bin
- python314Packages.torch-bin.dist
- python314Packages.torchaudio-bin
- python314Packages.torchaudio-bin.dist
- python314Packages.torchvision-bin
- python314Packages.torchvision-bin.dist
- python314Packages.vllm
- python314Packages.vllm.dist

  :white_check_mark: 66 packages built:

- alpaca
- backgroundremover
- backgroundremover.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.cuda-bindings
- python313Packages.cuda-bindings.dist
- python313Packages.cuda-pathfinder
- python313Packages.cuda-pathfinder.dist
- python313Packages.cupy
- python313Packages.cupy.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.cuda-bindings
- python314Packages.cuda-bindings.dist
- python314Packages.cuda-pathfinder
- python314Packages.cuda-pathfinder.dist
- python314Packages.cupy
- python314Packages.cupy.dist
- python314Packages.pymatting
- python314Packages.pymatting.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- rembg
- rembg.dist

---

Error logs: `x86_64-linux`

python313Packages.torch-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch-2.10.0-cp313-cp313-linux_x86_64.whl
  - fsspec not installed
  - cuda-bindings==12.9.4 not satisfied by version 12.9.6
  - nvidia-cuda-nvrtc-cu12 not installed
  - nvidia-cuda-runtime-cu12 not installed
  - nvidia-cuda-cupti-cu12 not installed
  - nvidia-cudnn-cu12 not installed
  - nvidia-cublas-cu12 not installed
  - nvidia-cufft-cu12 not installed
  - nvidia-curand-cu12 not installed
  - nvidia-cusolver-cu12 not installed
  - nvidia-cusparse-cu12 not installed
  - nvidia-cusparselt-cu12 not installed
  - nvidia-nccl-cu12 not installed
  - nvidia-nvshmem-cu12 not installed
  - nvidia-nvtx-cu12 not installed
  - nvidia-nvjitlink-cu12 not installed
  - nvidia-cufile-cu12 not installed</pre>

python313Packages.torchrl
<pre>adding &#x27;torchrl/weight_update/utils.py&#x27;
adding &#x27;torchrl/weight_update/weight_sync_schemes.py&#x27;
adding &#x27;torchrl/weight_update/llm/__init__.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_double_buffer.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_nccl.py&#x27;
adding &#x27;torchrl-0.11.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;torchrl-0.11.1.dist-info/METADATA&#x27;
adding &#x27;torchrl-0.11.1.dist-info/WHEEL&#x27;
adding &#x27;torchrl-0.11.1.dist-info/entry_points.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/top_level.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
  - tensordict&lt;0.12.0,&gt;=0.11.0 not satisfied by version 0.12.1</pre>

python314Packages.torch-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch-2.10.0-cp314-cp314-linux_x86_64.whl
  - fsspec not installed
  - cuda-bindings==12.9.4 not satisfied by version 12.9.6
  - nvidia-cuda-nvrtc-cu12 not installed
  - nvidia-cuda-runtime-cu12 not installed
  - nvidia-cuda-cupti-cu12 not installed
  - nvidia-cudnn-cu12 not installed
  - nvidia-cublas-cu12 not installed
  - nvidia-cufft-cu12 not installed
  - nvidia-curand-cu12 not installed
  - nvidia-cusolver-cu12 not installed
  - nvidia-cusparse-cu12 not installed
  - nvidia-cusparselt-cu12 not installed
  - nvidia-nccl-cu12 not installed
  - nvidia-nvshmem-cu12 not installed
  - nvidia-nvtx-cu12 not installed
  - nvidia-nvjitlink-cu12 not installed
  - nvidia-cufile-cu12 not installed</pre>

python314Packages.vllm
<pre>sjznv36f65l8gsw4wn5x96fh-python3.14-typing-extensions-4.15.0/lib/python3.14/site-packages:/nix/store/avk0axh04azlfdlz9kvafivh0w7mkkyb-python3.14-grpcio-1.78.0/lib/python3.14/site-packages:/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages:/nix/store/dk6f3ah2c269il6vkw4jb66mf1gkxhgl-python3.14-grpcio-tools-1.78.0/lib/python3.14/site-packages:/nix/store/630snikaqwp0nya9dnx0hafj25wsxwvi-python3.14-jinja2-3.1.6/lib/python3.14/site-packages:/nix/store/z96sajz43s2sj2rs17dgqlakai183zzq-python3.14-markupsafe-3.0.3/lib/python3.14/site-packages:/nix/store/sflraj1rszx6bm9sk7bajfvzvvq948jk-python3.14-ninja-1.13.2/lib/python3.14/site-packages:/nix/store/7crsafgibf5f66999d16mjg14xrjicj1-python3.14-setuptools-scm-9.2.2/lib/python3.14/site-packages:/nix/store/g98lz6phwpn1rrgqc02y5mscpgwx5488-python3.14-astunparse-1.6.3/lib/python3.14/site-packages:/nix/store/jp30nvmiphmpjj7s774v7hwvqvdcbq1n-python3.14-six-1.17.0/lib/python3.14/site-packages:/nix/store/jbi49p46vj68fzmhd34plc2y1h7d5qvn-python3.14-expecttest-0.3.0/lib/python3.14/site-packages:/nix/store/kpj8yjq68ycyphhg44cr9w2rrgilggpz-python3.14-filelock-3.20.3/lib/python3.14/site-packages:/nix/store/qdd64rsnssa8mlhk605k4fsffhychhcw-python3.14-fsspec-2026.1.0/lib/python3.14/site-packages:/nix/store/hzzrbpv1m46yfznxqf538bp6blac20qf-python3.14-hypothesis-6.150.2/lib/python3.14/site-packages:/nix/store/gg1h2wl1bvqc4hx7vdhb9spib9akwyy6-python3.14-attrs-25.4.0/lib/python3.14/site-packages:/nix/store/3j92ggrj0qwvpminz3zz4wxf42rm8xmc-python3.14-sortedcontainers-2.4.0/lib/python3.14/site-packages:/nix/store/jp2bylwblcs6ljfw2v1sqqi9kxwpk99q-python3.14-networkx-3.6.1/lib/python3.14/site-packages:/nix/store/i36mwg7gc8cya6jg9fbicrycdgfa6y54-python3.14-psutil-7.2.1/lib/python3.14/site-packages:/nix/store/252p55a9h58cia498q19whs8r9n780w2-python3.14-pyyaml-6.0.3/lib/python3.14/site-packages:/nix/store/24h0xbm8lycdcdvmjidhxx8nhr2sv093-python3.14-requests-2.32.5/lib/python3.14/site-packages:/nix/store/cm3gi78p1hphcjygi0gn5bpdzsxxjmah-python3.14-certifi-2026.01.04/lib/python3.14/site-packages:/nix/store/ksyx53jicx50b8sgp9wkyrfnl14qsh91-python3.14-charset-normalizer-3.4.4/lib/python3.14/site-packages:/nix/store/24r73j944ng0cnrhc45ymkjb01xxbkfs-python3.14-idna-3.11/lib/python3.14/site-packages:/nix/store/kv1fc75qb5cnpydmxwvlbc9mabak980f-python3.14-urllib3-2.6.3/lib/python3.14/site-packages:/nix/store/hmkpaqib3r1vbavgi4q6x8w8n41sn501-python3.14-sympy-1.14.0/lib/python3.14/site-packages:/nix/store/czpl6frdjhq2g6xkl0sd6c582506q9kp-python3.14-mpmath-1.3.0/lib/python3.14/site-packages:/nix/store/7h35z902xn1dyk5gkph3k3swr4b836a0-python3.14-types-dataclasses-0.6.6/lib/python3.14/site-packages:/nix/store/49d1pxb1951x6s520h94x9zkz4mxx3sm-python3.14-pillow-12.1.1/lib/python3.14/site-packages:/nix/store/8mvjp1z2akaaf5a5szj12dnkziy1i0vz-python3.14-tensorboard-2.20.0/lib/python3.14/site-packages:/nix/store/kxp5q82559wwqjghq0445rrb829abb4d-python3.14-absl-py-2.3.1/lib/python3.14/site-packages:/nix/store/mg5247h0bsqlqg2sxdjqydr3zf7wv451-python3.14-markdown-3.10.2/lib/python3.14/site-packages:/nix/store/x11f1y1m99220h6dd58sbfc6pf2izn5r-python3.14-numpy-2.4.2/lib/python3.14/site-packages:/nix/store/q7jz7mnyviw7c0fcc1k37cdrwxyg2z7d-python3.14-tensorboard-data-server-0.7.2/lib/python3.14/site-packages:/nix/store/66z001zbr22k6hw4zn2i9i5qy480vq21-python3.14-werkzeug-3.1.6/lib/python3.14/site-packages:/nix/store/w0cwar5yiqvknyim0j8jq1hm2kaavwd1-python3.14-standard-imghdr-3.13.0/lib/python3.14/site-packages:/nix/store/javsrdffa1jdwqkf8cryj2wmcr5mnsc7-python3.14-pybind11-3.0.1/lib/python3.14/site-packages:/nix/store/mrx6cflh7wiq0hjvxr1d6kssrkggxaqz-python3.14-triton-3.6.0/lib/python3.14/site-packages:/nix/store/c1k84l4v9njp9l1j0b3j2azpp00p4acr-python3.14-torch-2.11.0/lib/python3.14/site-packages:/nix/store/n1afb44fwh7z550vvchnzqgin36p3fzm-python3.14-cffi-2.0.0/lib/python3.14/site-packages:/nix/store/b94s2bb5rp0i28bar3bl1mf85q1b8mdj-python3.14-pycparser-3.00/lib/python3.14/site-packages:/nix/store/w4rkwf0k439vydbn7s6ywv3xp5gssyz3-python3.14-aioprometheus-unstable-2023-03-14/lib/python3.14/site-packages:/nix/store/s84wl93br387g2girv73dfs5551h7p6q-python3.14-orjson-3.11.5/lib/python3.14/site-packages:/nix/store/q90rvnnclgy3n769c2bkqszsbblm58sq-python3.14-quantile-python-1.1/lib/python3.14/site-packages:/nix/store/90g18f5a01g713x8fagp280wm8hvmh3c-python3.14-anthropic-0.94.0/lib/python3.14/site-packages:/nix/store/2g1s5hf455j5qghhdznw3q71q5cfwx5x-python3.14-anyio-4.12.1/lib/python3.14/site-packages:/nix/store/ry6h6dkqr6jc7k2f05cxb19m1pk0vzad-python3.14-distro-1.9.0/lib/python3.14/site-packages:/nix/store/5av5ws2w65ysw1syjsmybji426ky7lic-python3.14-docstring-parser-0.17.0/lib/python3.14/site-packages:/nix/store/6dhmrzfg0j7xfykc39g5jl95zylbifmk-python3.14-httpx-0.28.1/lib/python3.14/site-packages:/nix/store/80sr3narb5vgjvl6qavijjyj5zhbyanm-python3.14-httpcore-1.0.9/lib/python3.14/site-packages:/nix/store/ad879hq25fvrrbl3dr68vdjxy0919708-python3.14-h11-0.16.0/lib/python3.14/site-packages:/nix/store/gy431bfq3rh0v95zw8r07n5sr26mck3r-python3.14-jiter-0.12.0/lib/python3.14/site-packages:/nix/store/a9pz1c8ychxi07nwl15by4ic77fdnwwv-python3.14-pydantic-2.12.5/lib/python3.14/site-packages:/nix/store/cm3gnbgi21iva4i30l8xqlwfprxnig5z-python3.14-annotated-types-0.7.0/lib/python3.14/site-packages:/nix/store/xpvrsf1psfq5zvkmgd5xcl16nv5f60lp-python3.14-pydantic-core-2.41.5/lib/python3.14/site-packages:/nix/store/ix2k2b568mhdssw8pra8vxmljqh9cwxg-python3.14-typing-inspection-0.4.2/lib/python3.14/site-packages:/nix/store/w2z9f3yd0glflg2hrii6h5k3ypgl54bp-python3.14-sniffio-1.3.1/lib/python3.14/site-packages:/nix/store/ing99ywlgl7jc3gc6ynlbrl7mzjq9zbc-python3.14-bitsandbytes-0.49.2/lib/python3.14/site-packages:/nix/store/xxswsw9nn7v8j2ib1z1vlkazsil8gip1-python3.14-scipy-1.17.1/lib/python3.14/site-packages:/nix/store/yhxwy9xbr3m2w110bcwmpyqchi1fp80a-python3.14-trove-classifiers-2026.1.14.14/lib/python3.14/site-packages:/nix/store/x45wdrd2bs2cr9kg44mpl0rfg77fkvjz-python3.14-blake3-1.0.8/lib/python3.14/site-packages:/nix/store/kbjxba11xdncifwm94bga3qfm59w70wk-python3.14-cachetools-6.2.4/lib/python3.14/site-packages:/nix/store/qjkvsxcjpncw7q7j94ivp0isx4jvvzi8-python3.14-cbor2-5.8.0/lib/python3.14/site-packages:/nix/store/6pbpl23l6l4djsgipciy2m0m61cx8izn-python3.14-compressed-tensors-0.15.0.1/lib/python3.14/site-packages:/nix/store/fb3qvarcd9j9gpj689iy8qld705dkdqw-python3.14-frozendict-2.4.7/lib/python3.14/site-packages:/nix/store/hb1f05p48p2zf9vhs3jmqppi5xn3qpjz-python3.14-loguru-0.7.3/lib/python3.14/site-packages:/nix/store/ks9zwzb2vpfqmvk9nkxbrrschv6jq4ma-python3.14-transformers-5.5.4/lib/python3.14/site-packages:/nix/store/s6lgabzrzpacwim9p6if18npfv7ah4d6-python3.14-huggingface-hub-1.10.2/lib/python3.14/site-packages:/nix/store/jn3njl7l95z2vg3l4xprb0084pbv0np1-python3.14-hf-xet-1.4.3/lib/python3.14/site-packages:/nix/store/bcxpswhw8wr8ck90mf2qcwxnr4xh515s-python3.14-tqdm-4.67.1/lib/python3.14/site-packages:/nix/store/60cccyqic51x5h92hgvp8p9kcwk5bc3q-python3.14-typer-0.24.0/lib/python3.14/site-packages:/nix/store/fgyq14xwjmhpxhrh7h7faqr1ir3yli1s-python3.14-annotated-doc-0.0.4/lib/python3.14/site-packages:/nix/store/pbk0wr9jcvzpqwr861j1qdmr5n8ih2cb-python3.14-click-8.3.1/lib/python3.14/site-packages:/nix/store/zlwq9w8nk96z3dkwmbw4b1n5ggag7hgv-python3.14-rich-14.3.3/lib/python3.14/site-packages:/nix/store/hyw5vzmcy3q1l5q2d16d6l2hm1xs3xk2-python3.14-markdown-it-py-4.0.0/lib/python3.14/site-packages:/nix/store/grx7anx3k8083phh9szgl2hpdhhxd1pq-python3.14-mdurl-0.1.2/lib/python3.14/site-packages:/nix/store/d9f0xb8dz6yq86f80xhwc56cam21r6g5-python3.14-pygments-2.19.2/lib/python3.14/site-packages:/nix/store/9sd6ga611bgx0s436mn1nrk5ih3b88w7-python3.14-shellingham-1.5.4/lib/python3.14/site-packages:/nix/store/7gdchsl78cm0wfnkk6bk6kxm6yqn4qsg-python3.14-regex-2026.2.19/lib/python3.14/site-packages:/nix/store/gbwmmmdn59rp5pz78jdxsy2aryazlyzb-python3.14-safetensors-0.7.0/lib/python3.14/site-packages:/nix/store/imh372qs8jd82bwb7y8nni6bs7r5ifha-python3.14-tokenizers-0.22.2/lib/python3.14/site-packages:/nix/store/glbx6kszfwy1svjb03xn9hph4pylrz4v-python3.14-depyf-0.20.0/lib/python3.14/site-packages:/nix/store/f2jr56clhnf4wjk32plwid5cz6hmzhck-python3.14-astor-0.8.1-unstable-2024-03-30/lib/python3.14/site-packages:/nix/store/9z2l6q6lnrm02zkpn0v0rp5bw29sdc4k-python3.14-dill-0.4.1/lib/python3.14/site-packages:/nix/store/bd28njkgdaya561zl5mspfddjph1k9py-python3.14-einops-0.8.1/lib/python3.14/site-packages:/nix/store/pfj3pa2z515ann269fkgjmswh3nd0v4k-python3.14-fastapi-0.128.0/lib/python3.14/site-packages:/nix/store/fmyhpgxk7960kbh7ab3irvhp0r06yj8q-python3.14-starlette-0.52.1/lib/python3.14/site-packages:/nix/store/6nimy2xlqkls1kdcdyh62sv6s7rsh8n6-python3.14-gguf-8799/lib/python3.14/site-packages:/nix/store/6scjp1529mjjdc8gxr0k6ih51j9l43ai-python3.14-grpcio-reflection-1.78.0/lib/python3.14/site-packages:/nix/store/6ydk3q7c39gwj45pfqrnaah4xra5d497-python3.14-ijson-3.5.0/lib/python3.14/site-packages:/nix/store/rb4s1z3kvab0mhq3bsd2y01cwzigmfwg-python3.14-importlib-metadata-8.7.1/lib/python3.14/site-packages:/nix/store/x3vnlj3apzffa6pc16k4rdnskrll92cy-python3.14-toml-0.10.2/lib/python3.14/site-packages:/nix/store/2n4jf1acwjkwggljziz19gymy5dhq87g-python3.14-zipp-3.23.1/lib/python3.14/site-packages:/nix/store/0j0wryndahkz921wmdpfz5dshihihnfi-python3.14-llguidance-1.7.2/lib/python3.14/site-packages:/nix/store/gjjdb9lp39nw5h09wynljbzcgf6i8s7h-python3.14-lm-format-enforcer-0.11.3/lib/python3.14/site-packages:/nix/store/06hlz2bpn9hn1a1k5bh2bqm0izbzlp7f-python3.14-interegular-0.3.3/lib/python3.14/site-packages:/nix/store/jfcmph87nfrpr65s7rv2w6na09rfdddi-python3.14-mcp-1.26.0/lib/python3.14/site-packages:/nix/store/2hxvxf7jmkjhv6zcaz0fc67hzy7f32bp-python3.14-httpx-sse-0.4.3/lib/python3.14/site-packages:/nix/store/7spp77xjn7bjxjbxwpxz6p0a8ah2ns5n-python3.14-jsonschema-4.26.0/lib/python3.14/site-packages:/nix/store/kp7cbgmli9qlb5x8qnfhzhmpff7ypwix-python3.14-jsonpath-ng-1.7.0/lib/python3.14/site-packages:/nix/store/67aiqdc1lnc0sckv1vp1sgslpq5ri151-python3.14-ply-3.11/lib/python3.14/site-packages:/nix/store/rbldc96sgq5539h4s33cn7c1zzbcmn7x-python3.14-jsonschema-specifications-2025.9.1/lib/python3.14/site-packages:/nix/store/dgv3h2i9bdc3f924q1zfy0ks94pqr8sh-python3.14-referencing-0.37.0/lib/python3.14/site-packages:/nix/store/l9cc8fvl0v0kl3p935z08wxgf8kqa5xj-python3.14-rpds-py-0.30.0/lib/python3.14/site-packages:/nix/store/mx94glzf78jgqz3dms8k46snimrwawxx-python3.14-pydantic-settings-2.12.0/lib/python3.14/site-packages:/nix/store/9h0bnacac5sxicv4b3hcm523mdq5p8s5-python3.14-python-dotenv-1.2.1/lib/python3.14/site-packages:/nix/store/87d82wj0blikl4af80406n5qny3ij18g-python3.14-pyjwt-2.11.0/lib/python3.14/site-packages:/nix/store/q92rfhfckcifjhr2pzvjcxa13d5z49k3-python3.14-python-multipart-0.0.21/lib/python3.14/site-packages:/nix/store/r4jbl916mkv882pgyilf0ayyjr9q1wrz-python3.14-sse-starlette-3.2.0/lib/python3.14/site-packages:/nix/store/zyff61b1j050jjagyil1i2wdbqs6waav-python3.14-uvicorn-0.40.0/lib/python3.14/site-packages:/nix/store/vlf0lla0qsji22rkyhj2zham7l7sc9bi-python3.14-mistral-common-1.8.8/lib/python3.14/site-packages:/nix/store/dqasjzarvqdhcyhg5xb644bzw188rmj2-python3.14-opencv-python-headless-4.13.0/lib/python3.14/site-packages:/nix/store/cjgal89606gaxqlyby83zb0fb4w4hafm-opencv-4.13.0/lib/python3.14/site-packages:/nix/store/qy4rn6g9gw0kbf9qadpqyp1cfffvn0x9-python3.14-pydantic-extra-types-2.11.0/lib/python3.14/site-packages:/nix/store/aalwzqvxi1a0c29dlhcnrymdgwdfh97b-python3.14-sentencepiece-0.2.1/lib/python3.14/site-packages:/nix/store/n179n3wqpv5ni95s6vc1d6vyix2imgv0-python3.14-tiktoken-0.12.0/lib/python3.14/site-packages:/nix/store/2xz10bs251yw7nl45v9qp69qfrqr9wq2-python3.14-blobfile-3.1.0/lib/python3.14/site-packages:/nix/store/bs6gdn49g7p7wq57g1k1jq701ykxx9vc-python3.14-pycryptodomex-3.23.0/lib/python3.14/site-packages:/nix/store/pdw392ljix4kblf22ija9ak6cy1lllxq-python3.14-lxml-6.0.2/lib/python3.14/site-packages:/nix/store/h0akmcc3j7q2k3ayq4wvm1r2jg56y14s-python3.14-model-hosting-container-standards-0.1.14/lib/python3.14/site-packages:/nix/store/bsp4rbnm5m8y4iljk0i6a4qmc2f5fils-python3.14-jmespath-1.0.1/lib/python3.14/site-packages:/nix/store/fzwbqjnrapfvyyqz2lvhsxjplchw48g7-python3.14-supervisor-4.3.0/lib/python3.14/site-packages:/nix/store/3d3lmpkiap6zv54gy1pjgl9kp41237l6-python3.14-msgspec-0.20.0/lib/python3.14/site-packages:/nix/store/42bfz7mrhz8532j2m3vq0vrjykpzy3if-python3.14-numba-0.63.1/lib/python3.14/site-packages:/nix/store/xmw6nzw9ns3s7ir9pmyf25dkrhvd3j9c-python3.14-llvmlite-0.46.0/lib/python3.14/site-packages:/nix/store/pv0ghcjsc55m6bxla1js72v5y0g914k9-python3.14-openai-2.29.0/lib/python3.14/site-packages:/nix/store/0sg5wsf36mz995wl14p6bml81chzyxnz-python3.14-aiohttp-3.13.3/lib/python3.14/site-packages:/nix/store/qp81434mrzimzxf2j8pzcakkaghz2w4g-python3.14-aiohappyeyeballs-2.6.1/lib/python3.14/site-packages:/nix/store/8yw8nr35aic6j1hlq7dfyg08jfaxv58q-python3.14-aiosignal-1.4.0/lib/python3.14/site-packages:/nix/store/r7mrmq2jbb9kxlhd8s7lavc7mf2427g4-python3.14-frozenlist-1.8.0/lib/python3.14/site-packages:/nix/store/j431cap6r913di4yf3qv70rclrga620j-python3.14-multidict-6.7.1/lib/python3.14/site-packages:/nix/store/yncblqyax4hf1v05gs6hp1lif1apiz68-python3.14-propcache-0.4.1/lib/python3.14/site-packages:/nix/store/gqxmwnn2snwrx00vqi7z600zc408lsdj-python3.14-yarl-1.23.0/lib/python3.14/site-packages:/nix/store/6mqz97q96yxpydvlsica8bzfnxf6a1wn-python3.14-aiodns-4.0.0/lib/python3.14/site-packages:/nix/store/n2s3fhzqfaa5bkgd7jfnkyqbh7f18dnl-python3.14-pycares-5.0.1/lib/python3.14/site-packages:/nix/store/qma6bpymzjrv7m0mxzifndska2z7jxp3-python3.14-brotli-1.2.0/lib/python3.14/site-packages:/nix/store/h7b6dz9zccyccy26h1yjw9kp04snndyj-python3.14-httpx-aiohttp-0.1.12/lib/python3.14/site-packages:/nix/store/fb4gdpnf4l0qn4z7ly157xq64w68cmk3-python3.14-websockets-16.0/lib/python3.14/site-packages:/nix/store/a1z4cyr4vc51g81xm0sk0gg0san23x72-python3.14-sounddevice-0.5.3/lib/python3.14/site-packages:/nix/store/7qlsc2mnjn1gi3qkwwvy52hszbi37ki8-python3.14-openai-harmony-0.0.8/lib/python3.14/site-packages:/nix/store/vhbarb9jxbf8ldq23yz5sjrng8c1mm74-python3.14-opentelemetry-api-1.34.0/lib/python3.14/site-packages:/nix/store/ijbjj50i0mcisppxf3iad0vvsx7ydffi-python3.14-deprecated-1.3.1/lib/python3.14/site-packages:/nix/store/50z041l5gmqi3mdj09nnkm5agbyaxk8l-python3.14-wrapt-1.17.2/lib/python3.14/site-packages:/nix/store/63mnl0pk8bdvdlang8vq5m962k28s4kl-python3.14-opentelemetry-exporter-otlp-1.34.0/lib/python3.14/site-packages:/nix/store/8fd775pkwnwyshslzrb7fr2jxfl9pcax-python3.14-opentelemetry-exporter-otlp-proto-grpc-1.34.0/lib/python3.14/site-packages:/nix/store/9ilzzmg94mlr17hv76bnvbl02rvbxr76-python3.14-googleapis-common-protos-1.73.0/lib/python3.14/site-packages:/nix/store/dhp6g8mnfml2s4skpvic6c2jxyzady28-python3.14-opentelemetry-exporter-otlp-proto-common-1.34.0/lib/python3.14/site-packages:/nix/store/0dvq3g7bqz1zdb9cr1511kddbvmp4a76-python3.14-opentelemetry-proto-1.34.0/lib/python3.14/site-packages:/nix/store/2whyslk6f6bddw86iy2axcdfmcgcjgdp-python3.14-opentelemetry-exporter-otlp-proto-http-1.34.0/lib/python3.14/site-packages:/nix/store/cikvqaqa907fgmbpsls7my0dwywp15l0-python3.14-opentelemetry-sdk-1.34.0/lib/python3.14/site-packages:/nix/store/lxmnd8407i85y6fx5x1sw5ndbcq4f94j-python3.14-opentelemetry-semantic-conventions-0.55b0/lib/python3.14/site-packages:/nix/store/426704x9skrgil4vgajykl28q5p0jz48-python3.14-outlines-1.2.12/lib/python3.14/site-packages:/nix/store/gdz0v4485g5m23ngla8v4whrrzzqb3a6-python3.14-cloudpickle-3.1.2/lib/python3.14/site-packages:/nix/store/jhbnz3bvi8d6m8yc82hw59vdh6mrh041-python3.14-datasets-4.5.0/lib/python3.14/site-packages:/nix/store/a8iij7hyyvw6p9zn4dhk74aw4s1x9klj-python3.14-multiprocess-0.70.19/lib/python3.14/site-packages:/nix/store/x8lra3q12l9bq4nqdjhb4qxlap1wnmal-python3.14-pandas-2.3.3/lib/python3.14/site-packages:/nix/store/ah2pl5nzaaba6dj85gd9qkf16kpr404p-python3.14-python-dateutil-2.9.0.post0/lib/python3.14/site-packages:/nix/store/sqp9kqmivij3xnhx4g6jagdfndn8r9nd-python3.14-pytz-2026.1.post1/lib/python3.14/site-packages:/nix/store/gjbynzr038fx4llilg7jdp588vxwp9pn-python3.14-tzdata-2025.3/lib/python3.14/site-packages:/nix/store/scf9551b0lyq1qsszm8jsrf6szfky28z-python3.14-pyarrow-23.0.0/lib/python3.14/site-packages:/nix/store/hglpjp7kfpyg8wbca6qllrajvwv878fy-python3.14-xxhash-3.6.0/lib/python3.14/site-packages:/nix/store/w8awiqv0mzsbrn5dr1kbi256hxh8igfl-python3.14-diskcache-5.6.3/lib/python3.14/site-packages:/nix/store/7d91csiqgabf5c8f0aps4l2icyxagjbd-python3.14-genson-1.3.0/lib/python3.14/site-packages:/nix/store/k6zych333qbas3kn4vvjghj00by676cz-python3.14-lark-1.3.1/lib/python3.14/site-packages:/nix/store/13q0by334ai1qal4in0k0sbylnmpcqgf-python3.14-nest-asyncio-1.6.0/lib/python3.14/site-packages:/nix/store/1192c7x36n2zirwg158hfca7v7drxkzg-python3.14-outlines-core-0.2.14/lib/python3.14/site-packages:/nix/store/nw25kaxzwvzaacdc26gp1zcix4mgag7i-python3.14-pycountry-26.2.16/lib/python3.14/site-packages:/nix/store/35srzr7iyy4x73i29nlcph8xkwi5s378-python3.14-partial-json-parser-0.2.1.1.post7/lib/python3.14/site-packages:/nix/store/far6aib9fxlr8xcrzv5avbsb2wfpg3sz-python3.14-prometheus-fastapi-instrumentator-7.1.0/lib/python3.14/site-packages:/nix/store/rvpx2an6agslg1wb0d1jqka3hdjl0ls1-python3.14-prometheus-client-0.24.1/lib/python3.14/site-packages:/nix/store/ibsck9n63szllcscl5k8lnx8q4xf38aw-python3.14-asgiref-3.11.0/lib/python3.14/site-packages:/nix/store/dp6ynyg7s1j9fvl3rww8v60hghrsginl-python3.14-py-cpuinfo-9.0.0-unstable-2022-11-20/lib/python3.14/site-packages:/nix/store/xf5hd84pm9dn2jca17y814mz0464n1mk-python3.14-pybase64-1.4.3/lib/python3.14/site-packages:/nix/store/0j3rpgsfz50pv7i30vml1mkxm0nj2hzf-python3.14-python-json-logger-4.0.0/lib/python3.14/site-packages:/nix/store/ybvx1a4v304m41f3ddmsp22ghdpjv5sc-python3.14-pyzmq-27.1.0/lib/python3.14/site-packages:/nix/store/p10parxg3jgjmf64a1kwijik289nhap8-python3.14-ray-2.55.0/lib/python3.14/site-packages:/nix/store/wa3xiljlqk0vz1gwgk9ga4p3linbqpd9-python3.14-msgpack-1.1.2/lib/python3.14/site-packages:/nix/store/06j53m527nk0pm7bg6228wgql9xi1gmw-python3.14-setproctitle-1.3.7/lib/python3.14/site-packages:/nix/store/hnr1mn87k8s5nf5gw6iqby349k4q497z-python3.14-torchaudio-2.11.0/lib/python3.14/site-packages:/nix/store/bxblgkdn2dadz1zl9ldq85axv3rji4ff-python3.14-torchcodec-0.11.1/lib/python3.14/site-packages:/nix/store/8hr89k7xic2cvjsm5jqhkjcq65c6jjhy-python3.14-torchvision-0.26.0/lib/python3.14/site-packages:/nix/store/nvhvj2qb7zh3n3hyi9w9fs3i8b717fs1-python3.14-xformers-0.0.35/lib/python3.14/site-packages:/nix/store/zsjal5chakg3faf5nc4q1k61mprxllvy-python3.14-pynvml-13.0.1/lib/python3.14/site-packages:/nix/store/iifkkl52awish3cybd8c70xbmva4b80y-python3.14-nvidia-ml-py-13.595.45/lib/python3.14/site-packages:/nix/store/6zsnc127srl3v7m5n5azjrwy8n4lkb5h-python3.14-xgrammar-0.1.33/lib/python3.14/site-packages:/nix/store/6mnalql6m8f5b9j5md3gpb3xvbp1fpfj-python3.14-httptools-0.7.1/lib/python3.14/site-packages:/nix/store/lfz0cpjflz39gf640is5kzi2vsl13h88-python3.14-uvloop-0.22.1/lib/python3.14/site-packages:/nix/store/zf9bynr2dyqbc3a2gx380yjlxl7qq0r5-python3.14-watchfiles-1.1.1/lib/python3.14/site-packages:/nix/store/3xq6bj2h45fmmmksangql9bkzhngsscd-python3.14-py-libnuma-1.2/lib/python3.14/site-packages:/nix/store/6k96vq67h2gnsvsn7d8lzyji506c58s5-python3.14-cupy-14.0.1/lib/python3.14/site-packages:/nix/store/8nfvb3spamzvybbvh1vsy6q3d1b4fm8y-python3.14-cuda-pathfinder-1.5.3/lib/python3.14/site-packages:/nix/store/xvibvpc1pkjpwy8i4lpsz1l923gg7xy8-python3.14-flashinfer-0.6.4/lib/python3.14/site-packages:/nix/store/bimii5i2lgy7l6y84dkr98aimisa3abd-python3.14-tabulate-0.10.0/lib/python3.14/site-packages:/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python314.zip:/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14:/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/lib-dynload:/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_vendor:/nix/store/dk6f3ah2c269il6vkw4jb66mf1gkxhgl-python3.14-grpcio-tools-1.78.0/lib/python3.14/site-packages/grpc_tools/_proto&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/build/source/.deps&#x27;, &#x27;-DNVCC_THREADS=1&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=40&#x27;, &#x27;-DCMAKE_CUDA_COMPILER=/nix/store/4pfbg0bk025pgdlmgddi78yzjfc6wmdj-cuda12.9-cuda_nvcc-12.9.86/bin/nvcc&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
