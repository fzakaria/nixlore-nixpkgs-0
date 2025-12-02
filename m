From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxpython: 4.2.3 -> 4.2.4
Date: Tue, 02 Dec 2025 13:21:35 +0000
Message-ID: <465935.c3602031210@nixpkgs.nixlore.dev>
In-Reply-To: <465935@nixpkgs.nixlore.dev>
References: <465935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465935#issuecomment-3602031210
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465935`
Commit: [`ebbdb1b6cf159ee8085f4953a36c30d643fae4c6`](https://github.com/NixOS/nixpkgs/commit/ebbdb1b6cf159ee8085f4953a36c30d643fae4c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebbdb1b6cf159ee8085f4953a36c30d643fae4c6..pull/465935/head))
Merge: [`fa53091f89566ac264419be8731fefefae76f6a8`](https://github.com/NixOS/nixpkgs/commit/fa53091f89566ac264419be8731fefefae76f6a8)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19857931883

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465935-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/5032flc8xyfndq8a1lkcy2fdd665ls3w-asn1editor-0.8.0 \
  /nix/store/5j3x5a8zbz08vzimsf5ygaz626l70hw7-asn1editor-0.8.0-dist \
  /nix/store/iqg8zp9wip3zs4jvbqq1nsdzy82jnlif-python3.13-atopile-0.12.4 \
  /nix/store/1s0c29ixb9hcml0iyi0mss0hvfs5jqhs-python3.13-atopile-0.12.4-dist \
  /nix/store/aic4jgcgrr6sn62mi3rxfdpd4bd0i2bp-chirp-0.4.0-unstable-2025-11-20 \
  /nix/store/3d2rm3gx4jkkqax7yi214kygsggy8bii-chirp-0.4.0-unstable-2025-11-20-dist \
  /nix/store/q2p50ghnr8rnylwkgf1qplvcw0dl7hqz-displaycal-3.9.17 \
  /nix/store/sqndln317ywxcyblqhvvnb4k1fy6d5f2-displaycal-3.9.17-dist \
  /nix/store/bndn5zd6c43dygb2a2mjsb2v79rdgr2r-easyabc-1.3.8.7-unstable-2025-01-12 \
  /nix/store/liki0ggmvcrk2vyqx53drr4d92lc8zdj-grass-8.4.2 \
  /nix/store/pbckgx1fs7vnwymd5dvwv1aml956sfxa-inkstitch-3.2.2 \
  /nix/store/jqw7mz690lf9lmvmshzilfskq01rklxb-inkscape-silhouette-1.29 \
  /nix/store/qzxp95gcachdb0scfbr5wg8kzm8b88zp-inkscape-silhouette-1.29-dist \
  /nix/store/nin40yklzc323jy8z67pa77qf63ai53s-interactive-html-bom-2.10.0 \
  /nix/store/335sad732wisr787z1mdcbkcdy060s57-interactive-html-bom-2.10.0-dist \
  /nix/store/y73446r6caq7yv26hqggarxq5k8bq6s7-kicad-9.0.5 \
  /nix/store/rdnbbhpgpmrkpbpww3xlj3v3gdfh43kd-kicad-small-9.0.5 \
  /nix/store/gyxkc0wpmyh2sj5434zvx34crv5xijbi-kicad-testing-9.0-2025-02-21 \
  /nix/store/666lyz5b83rzrfn07jxgvvq1fqg0gnyq-kicad-testing-small-9.0-2025-02-21 \
  /nix/store/qbywkqdqwhasvnlf46mkii7b1r0pjm1y-kicad-unstable-878cf768d6 \
  /nix/store/wnjkqqmvi06lz94xf1f5rq0y0iydqyx4-kicad-unstable-small-878cf768d6 \
  /nix/store/9db2mj20h1yxqbwrwhxb0h3xhws6462w-kicadaddon-kikit-1.7.2 \
  /nix/store/96ldmfwpgp4l94hcx2xshn0hb25b12sd-kicadaddon-kikit-library-1.7.2 \
  /nix/store/akh74yr4j4jlbsal121qy7r27hqgwhwg-kikit-1.7.2 \
  /nix/store/4n0yfr02xalikys3a20xlh3si78rqqls-kikit-1.7.2-dist \
  /nix/store/s4pqan1413nw8d644rrr004c6b89lmdl-loxodo-0-unstable-2021-02-08 \
  /nix/store/1zkkar8zwv41qq1d30fxa8xw4a99gwjd-loxodo-0-unstable-2021-02-08-dist \
  /nix/store/b2chyynq61wsskbnx7fa4lwx6csr6fnn-MAVProxy-1.8.74 \
  /nix/store/bx5jqmbc2rjhn2r56hp6jxr4jy50kdh3-MAVProxy-1.8.74-dist \
  /nix/store/ld7xri16x3xs5qr62vcv8pjl7hsicwg7-MeerK40t-0.9.8000 \
  /nix/store/m9r39v685bl6fmhb49wcj68v8s78h8s0-MeerK40t-0.9.8000-dist \
  /nix/store/ivyhimk4hx2i9m5vlb28bm9zg84r67r6-metamorphose2-0.10.0beta \
  /nix/store/js7lql42cz6mn6fqpr8lx262r9c87mmb-mymcplus-3.0.5 \
  /nix/store/6yigsnjxivlr8ncwj827mb4vd5w63cx2-mymcplus-3.0.5-dist \
  /nix/store/a1cfysrbbdagh0wmmbsnc1mnxg6bwi6y-pixelflasher-8.9.1.0 \
  /nix/store/y76z62pw7y1fh1j07xb3k0fz45zsjj5y-printrun-2.2.0 \
  /nix/store/hwsixls7v25q7g58y55n786b58l5i5n1-printrun-2.2.0-dist \
  /nix/store/4cvz8bymy9zgw12dkxgq8xbkaaggywm0-pyfa-2.65.0 \
  /nix/store/bq3v361xrrzhsii02b3k5hf9mkycyvm5-python3.12-fslpy-3.23.0 \
  /nix/store/pdblpdk6hjhmyxvcybf8h0sxfnglw8v7-python3.12-fslpy-3.23.0-dist \
  /nix/store/79v0ckzw8xqkj9f2bw20zip6vn48vzyf-python3.12-humblewx-0.2.2 \
  /nix/store/fy28fjp92rkj5hajlrba2npwdyv1www9-python3.12-humblewx-0.2.2-dist \
  /nix/store/cqb72i8malkyp36ns448n5yzjwys1xvj-kicad-base-9.0.5 \
  /nix/store/w9ldajjjd8mb8775lz8b5n0inprz5203-python3.12-kicadcliwrapper-1.1.1 \
  /nix/store/dh83rqkibkbj7803kmn2129k4ldiy0rf-python3.12-kicadcliwrapper-1.1.1-dist \
  /nix/store/gkpvn2xyqiw0v9hc9x4h8yjl0gxl1dgr-python3.12-pcbnewtransition-0.5.2 \
  /nix/store/ihrjj4dzc7rv8krjn48lg7lhp7b2ybmr-python3.12-pcbnewtransition-0.5.2-dist \
  /nix/store/b7cm7alyrl8f462g8hdfnbx3w9g1fpwc-python3.12-wxpython-4.2.4 \
  /nix/store/48p3iqhm597y10rppw0wm98b32ijyx8w-python3.13-fslpy-3.23.0 \
  /nix/store/zq1irxlja081s510qmwirar2n9ak3m7m-python3.13-fslpy-3.23.0-dist \
  /nix/store/nkjqd3yr57w6x5yw6qm2j1n4y1h2yr69-python3.13-humblewx-0.2.2 \
  /nix/store/8j38110c4n2vcigb7mzzxiid1zhqwrrc-python3.13-humblewx-0.2.2-dist \
  /nix/store/fi1v7bvigkgfr1l41mnjxsbv0fnk683z-kicad-base-9.0.5 \
  /nix/store/y831ab7gcybfgyrbrvrjjv7r6pxbw7yf-python3.13-kicadcliwrapper-1.1.1 \
  /nix/store/pjkaq3nph6shb001z21lzvksy62kbz30-python3.13-kicadcliwrapper-1.1.1-dist \
  /nix/store/3wymcfk4m43p0bxclvviar0m2ax22yma-python3.13-pcbnewtransition-0.5.2 \
  /nix/store/klzm6g0bbh2s6hd3nbpvgqnxz7xhrb4p-python3.13-pcbnewtransition-0.5.2-dist \
  /nix/store/nk090qmmav055dh4n3mz1l5fpv5vmaf5-python3.13-wxpython-4.2.4 \
  /nix/store/zhq9phhh9410aqv4wckrszr4iqq9fhcc-quisk-4.2.48 \
  /nix/store/l1xc7p2spr87izfx2wgww6cqrbasbgzm-quisk-4.2.48-dist \
  /nix/store/f6zh7dp3bgc5izlsxj62x97kcdyfsdp0-timeline-2.11.0 \
  /nix/store/7ncg34r937qcxa3cn3bhxfm7c0y250sq-trelby-2.4.16.2 \
  /nix/store/15f0sk5r3h8zbibzsmlc3w595c84ai9v-trelby-2.4.16.2-dist \
  /nix/store/zanc5qgqf8bg3i8s307hz2gccrhqwf66-woeusb-ng-0.2.12 \
  /nix/store/g9dsm9zyy95k8qlmm9yfv9bafd5fw9hs-woeusb-ng-0.2.12-dist \
  /nix/store/rxy54fl2sp4pbhg656qps89mdkz4wa9v-yt-dlg-1.8.5 \
  /nix/store/y06r61a298fm335s3gjfnvn529qqgayh-yt-dlg-1.8.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465935-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lb71s0x6v3r1i4i5cl97y99i13p9rw6s-asn1editor-0.8.0 \
  /nix/store/nx3fggvilf8ayws6nlzs3l4msfmjjgkd-asn1editor-0.8.0-dist \
  /nix/store/chh0kr3dy72nwyd3shmzncb4slfss0zh-chirp-0.4.0-unstable-2025-11-20 \
  /nix/store/0gm9wzxv7pbjg07bydqs1k3qcmrcviyg-chirp-0.4.0-unstable-2025-11-20-dist \
  /nix/store/as4zlzd58n53xnqhyck9cwflj26fnals-grass-8.4.2 \
  /nix/store/yqash4kbzg2q9xz8cqlcxzlf6lck0j6z-inkstitch-3.2.2 \
  /nix/store/k9h6zh1z02df4g6vz5jckadkbb39ymh3-MAVProxy-1.8.74 \
  /nix/store/qyypnq70xcfdzb16dadh6vhmgmgdsgbk-MAVProxy-1.8.74-dist \
  /nix/store/x1f4cnr6knqcgqwn4kpzpi5s1y1f3482-MeerK40t-0.9.8000 \
  /nix/store/d7lwqw9cl5zd9j2a8fc1ni4cii06h66v-MeerK40t-0.9.8000-dist \
  /nix/store/2ak1shd53lflqn4wsssdpy1va3nlc6p7-mymcplus-3.0.5 \
  /nix/store/8cih8pix7aqyx17ra0b3bmdciq3qkipf-mymcplus-3.0.5-dist \
  /nix/store/fr982p8mdq7365y8aplkidzv6g8qyw3b-printrun-2.2.0 \
  /nix/store/69fxr0j781v7w5m8bi3wpqiw55j5wacg-printrun-2.2.0-dist \
  /nix/store/qjjnhch5xjdgcx4633q35ihdjxs8lv4j-python3.12-humblewx-0.2.2 \
  /nix/store/0h71fv6klyhsxnn8gxr9jhww7zm87c31-python3.12-humblewx-0.2.2-dist \
  /nix/store/sax37a9lhyy4dvp720wljlzpcd8n3m7a-python3.12-wxpython-4.2.4 \
  /nix/store/fp08wc8x0li7dasji4v00w6nr8pc1zsj-python3.13-humblewx-0.2.2 \
  /nix/store/y18gyfcccy4dwcac10q2dvz9av5lj3lr-python3.13-humblewx-0.2.2-dist \
  /nix/store/ijb5ppnnj2k4m360qbdpay6vyr7fa7c9-python3.13-wxpython-4.2.4 \
  /nix/store/zrym51ms21y6iv4gqs2mxcnj4b94r8zg-timeline-2.11.0 \
  /nix/store/71j2wyd2vh44859al61g9inf8k9ffzm3-yt-dlg-1.8.5 \
  /nix/store/d9hnhnjpry7yp6p7c4qm3gjlcg1nswz5-yt-dlg-1.8.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465935-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qcl2sgic1dzlcq13rscj9gk78a0rv4yz-asn1editor-0.8.0 \
  /nix/store/4bi9w45dk8jfbma847srld69w8lvaiz3-asn1editor-0.8.0-dist \
  /nix/store/m029nc4wid1sgf2a0ms7w6pm1s24cpvz-chirp-0.4.0-unstable-2025-11-20 \
  /nix/store/8m7s5f625szfaq4x3p5jhsgd66a3glya-chirp-0.4.0-unstable-2025-11-20-dist \
  /nix/store/hba3r8jf32r5c61jq27kwy93p57fa8if-grass-8.4.2 \
  /nix/store/1msrs74aynbh0bqkry84jkvwlwxb9xn1-inkstitch-3.2.2 \
  /nix/store/qq9ril782pnh632vdk5y7j5klwvg5p19-MAVProxy-1.8.74 \
  /nix/store/5rxsli9z3aw0cjrpfn6xz4iqbsxzq0h7-MAVProxy-1.8.74-dist \
  /nix/store/yfb5b516fh6a7nzkmp137iz5903kflpv-MeerK40t-0.9.8000 \
  /nix/store/ld4lwcdhjlqgdsg13zqwc2islzy0gag8-MeerK40t-0.9.8000-dist \
  /nix/store/00ryz9jhf52fnpq5qjpzp3psn3gvdz8l-mymcplus-3.0.5 \
  /nix/store/i7y1wq38pa4z3mhk6d3aa9ci7qdz7anm-mymcplus-3.0.5-dist \
  /nix/store/y3fwmfkzr2yal1j8kj4kvvv5vc9qlpb2-printrun-2.2.0 \
  /nix/store/rpvbdb0n0kz3qb2d3k75533mkccqbmrs-printrun-2.2.0-dist \
  /nix/store/1p6dk8czbi2iyl1bblmijpqhdi7g13dx-python3.12-humblewx-0.2.2 \
  /nix/store/58xg7ygnd6yr0cwbyzydggcv5gkvp3fq-python3.12-humblewx-0.2.2-dist \
  /nix/store/cyk5ij10i9jqh2ki4bp5vm1xvl9xzlvb-python3.12-wxpython-4.2.4 \
  /nix/store/iys6mxh8anbzaqsa5rgki7j6calcavmm-python3.13-humblewx-0.2.2 \
  /nix/store/3f2fmlz19mpfn8w3c108xs3jg41pagya-python3.13-humblewx-0.2.2-dist \
  /nix/store/d8bf6hnl8vzgyyhgk6n67sk2j9hfd6ym-python3.13-wxpython-4.2.4 \
  /nix/store/0c5mizr74s6zjapjmdh5x8vv3bad93lj-timeline-2.11.0 \
  /nix/store/zn37ajznydm03r7byp7igzc9qqh2cwbr-yt-dlg-1.8.5 \
  /nix/store/hq2iaz5q4x0y1g8nwkx9x6k8znc6hrlr-yt-dlg-1.8.5-dist
```
---
### `x86_64-linux`

  :x: 68 packages failed to build:

- asn1editor
- asn1editor.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- chirp
- chirp.dist
- displaycal
- displaycal.dist
- easyabc
- grass
- inkscape-extensions.inkstitch
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- loxodo
- loxodo.dist
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- metamorphose2
- mymcplus
- mymcplus.dist
- pixelflasher
- playonlinux
- printrun
- printrun.dist
- pyfa
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.wxpython
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.wxpython
- quisk
- quisk.dist
- timeline
- trelby
- trelby.dist
- woeusb-ng
- woeusb-ng.dist
- yt-dlg
- yt-dlg.dist

---

Error logs: `x86_64-linux`

python312Packages.wxpython
<pre>unittests/test_apptrait.py: 1 warning
unittests/test_arrayint.py: 2 warnings
unittests/test_arraystring.py: 2 warnings
unittests/test_artprov.py: 2 warnings
unittests/test_asserts.py: 3 warnings
unittests/test_auibar.py: 8 warnings
unittests/test_auibook.py: 11 warnings
unittests/test_auidockart.py: 3 warnings
unittests/test_auiframemanager.py: 4 warnings
  /nix/store/gk3ynvxzjpd1wwhqng09gy8dprnpsk22-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=6490) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED unittests/test_image.py::image_Tests::test_imageCtor9
FAILED unittests/test_vscroll.py::vscroll_Tests::test_vscroll_HVScrolledWindow2
FAILED unittests/test_window.py::WindowTests::test_windowCoordConvFunctions
= 3 failed, 1689 passed, 32 skipped, 4 xfailed, 57 warnings in 350.87s (0:05:50) =
Command &#x27;&quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/bin/python3.12&quot; -m pytest -v --forked   --ignore unittests/test_dirdlg.py --ignore unittests/test_display.py --ignore unittests/test_filectrl.py --ignore unittests/test_filedlg.py --ignore unittests/test_filedlgcustomize.py --ignore unittests/test_frame.py --ignore unittests/test_glcanvas.py --ignore unittests/test_pickers.py --ignore unittests/test_windowid.py unittests&#x27; failed with exit code 1.
Finished command: test (5m51.515s)</pre>

python313Packages.wxpython
<pre>unittests/test_apptrait.py: 1 warning
unittests/test_arrayint.py: 2 warnings
unittests/test_arraystring.py: 2 warnings
unittests/test_artprov.py: 2 warnings
unittests/test_asserts.py: 3 warnings
unittests/test_auibar.py: 8 warnings
unittests/test_auibook.py: 11 warnings
unittests/test_auidockart.py: 3 warnings
unittests/test_auiframemanager.py: 7 warnings
  /nix/store/cdc9c2yd3dci6fwxg195w4cd6vb8m16h-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=6490) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED unittests/test_auitabmdi.py::auitabmdi_Tests::test_auitabmdi01
FAILED unittests/test_collheaderctrl.py::collheaderctrl_Tests::test_collheaderctrl2
FAILED unittests/test_mdi.py::mdi_Tests::test_mdiChildFrame1
= 3 failed, 1689 passed, 32 skipped, 4 xfailed, 60 warnings in 348.97s (0:05:48) =
Command &#x27;&quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13&quot; -m pytest -v --forked   --ignore unittests/test_dirdlg.py --ignore unittests/test_display.py --ignore unittests/test_filectrl.py --ignore unittests/test_filedlg.py --ignore unittests/test_filedlgcustomize.py --ignore unittests/test_frame.py --ignore unittests/test_glcanvas.py --ignore unittests/test_pickers.py --ignore unittests/test_windowid.py unittests&#x27; failed with exit code 1.
Finished command: test (5m49.583s)</pre>

---
### `aarch64-linux`

  :white_check_mark: 67 packages built:

- asn1editor
- asn1editor.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- chirp
- chirp.dist
- displaycal
- displaycal.dist
- easyabc
- grass
- inkscape-extensions.inkstitch
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- loxodo
- loxodo.dist
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- metamorphose2
- mymcplus
- mymcplus.dist
- pixelflasher
- printrun
- printrun.dist
- pyfa
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.wxpython
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.wxpython
- quisk
- quisk.dist
- timeline
- trelby
- trelby.dist
- woeusb-ng
- woeusb-ng.dist
- yt-dlg
- yt-dlg.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 23 packages built:

- asn1editor
- asn1editor.dist
- chirp
- chirp.dist
- grass
- inkscape-extensions.inkstitch
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- mymcplus
- mymcplus.dist
- printrun
- printrun.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.wxpython
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.wxpython
- timeline
- yt-dlg
- yt-dlg.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 23 packages built:

- asn1editor
- asn1editor.dist
- chirp
- chirp.dist
- grass
- inkscape-extensions.inkstitch
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- mymcplus
- mymcplus.dist
- printrun
- printrun.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.wxpython
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.wxpython
- timeline
- yt-dlg
- yt-dlg.dist
