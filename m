From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lue: init at 0.3.1
Date: Sun, 09 Nov 2025 21:13:48 +0000
Message-ID: <434726.c3508842848@nixpkgs.nixlore.dev>
In-Reply-To: <434726@nixpkgs.nixlore.dev>
References: <434726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434726#issuecomment-3508842848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434726`
Commit: [`0fb05d2a3f1c5df7031ecf4710dea6aace00733a`](https://github.com/NixOS/nixpkgs/commit/0fb05d2a3f1c5df7031ecf4710dea6aace00733a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fb05d2a3f1c5df7031ecf4710dea6aace00733a..pull/434726/head))
Merge: [`d160fe9f3ed776355428e100cdc7f7f00d57f37c`](https://github.com/NixOS/nixpkgs/commit/d160fe9f3ed776355428e100cdc7f7f00d57f37c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19213615246

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434726-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkqrbq8ssfp12gwgdijcpbl2ny5c3xvg-codechecker-6.24.0 \
  /nix/store/qgcyv5k6n0casp1xrxi2b71m3yq18hjh-codechecker-6.24.0-dist \
  /nix/store/dsa37y4035sy3m8vvyp8ydk4jl4irvr6-lue-0.3.1 \
  /nix/store/nlmxpgnn97q6vdc56c5zalgb24wgjlqg-lue-0.3.1-dist \
  /nix/store/qbbl5g6dciai984wdqrzawar84isg0ix-python3.12-edge-tts-7.2.3 \
  /nix/store/rl2b3h73pzxjhx6a2hdxdmmj4nkfsj3v-python3.12-edge-tts-7.2.3-dist \
  /nix/store/nil07njfy73njghk8l2hbdkzxvym2aya-python3.12-paddleocr-3.3.1 \
  /nix/store/7hrh16fqlwkdg7acpgsaffxvkqsafkcc-python3.12-paddleocr-3.3.1-dist \
  /nix/store/gpgmgdr6n346pxw6qh62x8yx6f4brw0y-python3.12-pdf2docx-0.5.8 \
  /nix/store/26z20nfhs4y99lj2gnwz5a24l2qv7rl2-python3.12-pdf2docx-0.5.8-dist \
  /nix/store/3ij5vayiyrk7q6z2jnr9czxcskbii38p-python3.12-python-docx-1.2.0 \
  /nix/store/n32xm0rjssmhc86592jkga58v52qf2nr-python3.12-python-docx-1.2.0-dist \
  /nix/store/2yr6diqdnyylg3izs8sj99mqy230wb5z-python3.12-sarif-tools-3.0.5 \
  /nix/store/xjn8lq157w6ldwklyclmr6g9xywdnfvs-python3.12-sarif-tools-3.0.5-dist \
  /nix/store/6di61ylf9g59vw2hzj1p2qijiykp9v0f-python3.13-edge-tts-7.2.3 \
  /nix/store/nbab1lmrz18j518ybrs2ml42kh3yp04w-python3.13-edge-tts-7.2.3-dist \
  /nix/store/5s0k0wrjpgxzpbrmbyc8m36r45g3j5dj-python3.13-paddleocr-3.3.1 \
  /nix/store/gpcy3qbx7az97y65rmab1f9s8d318ijx-python3.13-paddleocr-3.3.1-dist \
  /nix/store/mq3sscsgig2r2jwnli2k037ghivnv8k5-python3.13-pdf2docx-0.5.8 \
  /nix/store/q5cd8vyq7fridwa8ihx0hv350cxd22p6-python3.13-pdf2docx-0.5.8-dist \
  /nix/store/0wlpihyxdxklxmwr5v6340q9al4nyizp-python3.13-python-docx-1.2.0 \
  /nix/store/f9g4x5a07wqynbcfx5xk7dlmw45mgfqj-python3.13-python-docx-1.2.0-dist \
  /nix/store/6qzmbkzam8zaxhhgvsc706yl3ln760k2-python3.13-sarif-tools-3.0.5 \
  /nix/store/3z9z3rpyn208jjw4bbmh5zdwazz81i27-python3.13-sarif-tools-3.0.5-dist \
  /nix/store/250r45ssjqrpgsx5vzbscq1j9bv6ypr9-unstructured-api-0.0.89
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434726-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44zl7i74vzl65zi0nsn450ljmg14mwp5-codechecker-6.24.0 \
  /nix/store/8g3nq6y0cylqlgmq00k2ylyyp2s7xbr3-codechecker-6.24.0-dist \
  /nix/store/m9vzi3c6craxdkfmw9j5hgd3fgy6g9pl-lue-0.3.1 \
  /nix/store/8g77b92sjhp20akw89vlv5yr951y7qwf-lue-0.3.1-dist \
  /nix/store/j947jhg00msh1dic53j89vr6855warxj-python3.12-edge-tts-7.2.3 \
  /nix/store/xfw0wqffivznaaf6nslipzp1vqbdwy18-python3.12-edge-tts-7.2.3-dist \
  /nix/store/higmnr81vmr8w5m5k1g3svsrvf05fhpf-python3.12-pdf2docx-0.5.8 \
  /nix/store/xz07jzjz5c6snxnda78xs36y13iac2f1-python3.12-pdf2docx-0.5.8-dist \
  /nix/store/racgngpwy7q1d7xdhly2i5fxv2hp31a7-python3.12-python-docx-1.2.0 \
  /nix/store/qaxmc9crzy85pb4jcwfqbrp7i35zmsgr-python3.12-python-docx-1.2.0-dist \
  /nix/store/238895lga9r2fbdb8nwmw0yi9rcx8p2k-python3.12-sarif-tools-3.0.5 \
  /nix/store/plc4j9qai37sxnj31a730vflp224dbgz-python3.12-sarif-tools-3.0.5-dist \
  /nix/store/5rlg7dyjavl0vwbglrmkrfl2ldx21sbc-python3.13-edge-tts-7.2.3 \
  /nix/store/zwj6k9s06mhv34d40n37jsnki4k6a746-python3.13-edge-tts-7.2.3-dist \
  /nix/store/5x1755q2195m5gdkmc72b95ijv6m1sf7-python3.13-pdf2docx-0.5.8 \
  /nix/store/3mrnax5sdn6ranljdlihmg5ps8lbyhn4-python3.13-pdf2docx-0.5.8-dist \
  /nix/store/8jb78vybr8c2yzw4cf3fm0jrxynpbc69-python3.13-python-docx-1.2.0 \
  /nix/store/hwqh84k7539d13gc3v6njggsy879grzj-python3.13-python-docx-1.2.0-dist \
  /nix/store/1cyzki7ni6da659k26vqhmns7n7ig9qw-python3.13-sarif-tools-3.0.5 \
  /nix/store/aclpq03ykxywi32p4sns3kpzrix5d30q-python3.13-sarif-tools-3.0.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434726-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41zs65dm665hgr4zsn8zxkqmlgar8l8m-lue-0.3.1 \
  /nix/store/hg0bd6ylh1sp3vgg8f66vqj35s4gp7pq-lue-0.3.1-dist \
  /nix/store/a184fd5jwzfgmvajm610jhbmvaby1jxg-python3.12-edge-tts-7.2.3 \
  /nix/store/ri2gcxnsnm477rb9wz7nc25c99b5kws6-python3.12-edge-tts-7.2.3-dist \
  /nix/store/1frs4m6wfgja75vvasywqhvrxlb2cfjv-python3.12-paddleocr-3.3.1 \
  /nix/store/v8zd9nj9z7zwqm4916iijqb37p5s8qy1-python3.12-paddleocr-3.3.1-dist \
  /nix/store/ry1qxddnj6lp7f081ivcwgkl1k2j9k7c-python3.12-pdf2docx-0.5.8 \
  /nix/store/z0gpp1mfh4fx7qbz7rl2szmbhh8d4izw-python3.12-pdf2docx-0.5.8-dist \
  /nix/store/4adl7fk9friap5mgddbsjn3lf7hqyj29-python3.12-python-docx-1.2.0 \
  /nix/store/41fyvlnqzrc4x5p2nh0y3v1mgsh3rs02-python3.12-python-docx-1.2.0-dist \
  /nix/store/lrw9zv0vmd9vcj71kdppjpnd23qfklbb-python3.13-edge-tts-7.2.3 \
  /nix/store/qb922i80w9jhldr7ad3v9cc4l1j09qdv-python3.13-edge-tts-7.2.3-dist \
  /nix/store/0pngw115w9gmg9kbb3603a6xvkhr3xd8-python3.13-paddleocr-3.3.1 \
  /nix/store/j5zk0blacg7vyk93pplm3i3mfjpvrfbz-python3.13-paddleocr-3.3.1-dist \
  /nix/store/9h42sfgl2q7hfz3jw1ai5jqxfx34yf29-python3.13-pdf2docx-0.5.8 \
  /nix/store/h8gcw69d03xq4iz242h46a7wd4fxy0y0-python3.13-pdf2docx-0.5.8-dist \
  /nix/store/94x2mdfzr7l7hijv6qmyjjidmlx38xli-python3.13-python-docx-1.2.0 \
  /nix/store/7xz5ahj52zvri737xswanbk0sn4l576f-python3.13-python-docx-1.2.0-dist \
  /nix/store/cs5g8fwq38wmrahgnzfqaj5igc68s6r8-unstructured-api-0.0.89
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434726-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hw58m7dpk1s3p7z91608cbngc0sici1-lue-0.3.1 \
  /nix/store/2mc66xx9m09swvam4d7vb0p8d1lbqdnk-lue-0.3.1-dist \
  /nix/store/g81k5zmq00lnfw4b542gizkiz23ssy1z-python3.12-edge-tts-7.2.3 \
  /nix/store/w4gslq0kpy7czfb07agz45bca2scv5ms-python3.12-edge-tts-7.2.3-dist \
  /nix/store/rfs3qykpj51hjdhi94dlcqz6ysjj1wfp-python3.12-paddleocr-3.3.1 \
  /nix/store/7x963v851758as0ab5vaczvk9hn1n229-python3.12-paddleocr-3.3.1-dist \
  /nix/store/hq0bb8msdyijd66pmhvigc2f6iacn65f-python3.12-pdf2docx-0.5.8 \
  /nix/store/bh9nfgrxxblsldpmalrl6dss43i9wpv6-python3.12-pdf2docx-0.5.8-dist \
  /nix/store/372pd660fm08giqincxkc4dj9fyid796-python3.12-python-docx-1.2.0 \
  /nix/store/gffpj9zqs4zhabvq9m53i920kslgvvvh-python3.12-python-docx-1.2.0-dist \
  /nix/store/w98bzws6dfzv0myb55dwr0i9pa8x7k97-python3.13-edge-tts-7.2.3 \
  /nix/store/ij5mhcwd0g12yqd54ziv9z64czgckkn3-python3.13-edge-tts-7.2.3-dist \
  /nix/store/x4vrx5pq0dpyq27ijlg57ddb0gw9kqpf-python3.13-paddleocr-3.3.1 \
  /nix/store/2v9b92lnqpk3bml7002zw4adbn1ca8m6-python3.13-paddleocr-3.3.1-dist \
  /nix/store/vsf8cfy6h73h0jimdvsvnhpqydk7g9kl-python3.13-pdf2docx-0.5.8 \
  /nix/store/0zmz0knp8apy79vxakb9vp2xs01zw6d3-python3.13-pdf2docx-0.5.8-dist \
  /nix/store/6628pdl1i2gmnkyg1xkw699n329mrrmm-python3.13-python-docx-1.2.0 \
  /nix/store/8xdr08xhjm35kxjd9bdisxanvlbxb46h-python3.13-python-docx-1.2.0-dist \
  /nix/store/hm4y0yacyymd4042758i0bkk51gzgpix-unstructured-api-0.0.89
```
---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- codechecker
- codechecker.dist
- lue
- lue.dist
- python312Packages.edge-tts
- python312Packages.edge-tts.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.python-docx
- python312Packages.python-docx.dist
- python312Packages.sarif-tools
- python312Packages.sarif-tools.dist
- python313Packages.edge-tts
- python313Packages.edge-tts.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- unstructured-api

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- codechecker
- codechecker.dist
- lue
- lue.dist
- python312Packages.edge-tts
- python312Packages.edge-tts.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.python-docx
- python312Packages.python-docx.dist
- python312Packages.sarif-tools
- python312Packages.sarif-tools.dist
- python313Packages.edge-tts
- python313Packages.edge-tts.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- codechecker
- codechecker.dist
- python312Packages.sarif-tools
- python312Packages.sarif-tools.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)

  :white_check_mark: 19 packages built:

- lue
- lue.dist
- python312Packages.edge-tts
- python312Packages.edge-tts.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.python-docx
- python312Packages.python-docx.dist
- python313Packages.edge-tts
- python313Packages.edge-tts.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- unstructured-api

---

Error logs: `x86_64-darwin`

python312Packages.sarif-tools
<pre>  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3r49yigpjd26jcm0mchh94kg1iybrdxj-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/l0bf118njchc76qmi52269wj6vq8qs9a-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/prlxa75dn473lv0a9hiil7qbrk4jyydi-pytest-check-hook/nix-support/setup-hook: line 23: 21869 Segmentation fault: 11     /nix/store/fnada02q7c39gk1xjxz6kza4ayzaq0p1-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

sarif-tools
<pre>  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/m1f4xhj1r6d7bxdq8qcx581makpwms3c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/9an1c3wxp0a47c3ffmisa8w8fw1x52xq-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/7ri5vbvaicdk0r90crd334cw5jj8ylpn-pytest-check-hook/nix-support/setup-hook: line 23: 30733 Segmentation fault: 11     /nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- codechecker
- codechecker.dist
- python312Packages.sarif-tools
- python312Packages.sarif-tools.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)

  :white_check_mark: 19 packages built:

- lue
- lue.dist
- python312Packages.edge-tts
- python312Packages.edge-tts.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.python-docx
- python312Packages.python-docx.dist
- python313Packages.edge-tts
- python313Packages.edge-tts.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

python312Packages.sarif-tools
<pre>  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n518hczmr1ld3xivml7phmdwyjnk3l7x-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/p6jqlafmsiy21m6wv5r6wkmbh9znhwj6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/ckxyzx7c3syrv84w58mrm0n1r5m94vih-pytest-check-hook/nix-support/setup-hook: line 23: 25823 Abort trap: 6              /nix/store/amnm5l9wmqkzk2paibhy81vp690dhrdk-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

sarif-tools
<pre>  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/p76ryjf8clq853b9fa5h3pdh3kz71bc4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/blcd81czyr4r6yjgpaky6h7vic2zfijm-pytest-check-hook/nix-support/setup-hook: line 23: 29279 Abort trap: 6              /nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
