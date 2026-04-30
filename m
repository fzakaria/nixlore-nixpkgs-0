From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.omd: 1.3.2 -> 2.0.0.alpha4
Date: Thu, 30 Apr 2026 09:40:03 +0000
Message-ID: <515015.c4351360990@nixpkgs.nixlore.dev>
In-Reply-To: <515015@nixpkgs.nixlore.dev>
References: <515015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515015#issuecomment-4351360990
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515015`
Commit: [`d80b27ea67280812d62e3ac0bb1bdfefbaa5c6a4`](https://github.com/NixOS/nixpkgs/commit/d80b27ea67280812d62e3ac0bb1bdfefbaa5c6a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d80b27ea67280812d62e3ac0bb1bdfefbaa5c6a4..pull/515015/head))
Merge: [`1a8078f2e8038ff8929f6e455ea8baf6013d374e`](https://github.com/NixOS/nixpkgs/commit/1a8078f2e8038ff8929f6e455ea8baf6013d374e)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/25158143296

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ocamlPackages.sail (ocamlPackages_latest.sail)
- sail-riscv
- satysfi

  :white_check_mark: 9 packages built:

- beluga
- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- ocamlPackages.cow (ocamlPackages_latest.cow)
- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.lsp (ocamlPackages_latest.lsp)
- ocamlPackages.ocaml-lsp (ocamlPackages_latest.ocaml-lsp)
- ocamlPackages.omd (ocamlPackages_latest.omd)
- ocamlPackages.stog_markdown (ocamlPackages_latest.stog_markdown)

---

Error logs: `x86_64-linux`

ocamlPackages.sail
<pre>Done: 98% (2223/2260, 37 left, 3 failed) (jobs: 4)

Done: 98% (2224/2260, 36 left, 3 failed) (jobs: 4)

Done: 98% (2227/2260, 33 left, 3 failed) (jobs: 3)

Done: 98% (2228/2260, 32 left, 3 failed) (jobs: 3)

Done: 98% (2229/2260, 31 left, 3 failed) (jobs: 3)

Done: 98% (2230/2260, 30 left, 3 failed) (jobs: 3)

Done: 98% (2233/2260, 27 left, 3 failed) (jobs: 2)

Done: 98% (2234/2260, 26 left, 3 failed) (jobs: 2)

Done: 98% (2237/2260, 23 left, 3 failed) (jobs: 1)

Done: 99% (2238/2260, 22 left, 3 failed) (jobs: 1)
                                                  </pre>

satysfi
<pre>
Done: 97% (1333/1364, 31 left, 1 failed) (jobs: 3)

Done: 97% (1335/1364, 29 left, 1 failed) (jobs: 3)

Done: 98% (1337/1364, 27 left, 1 failed) (jobs: 3)

Done: 98% (1339/1364, 25 left, 1 failed) (jobs: 3)

(cd _build/default &amp;&amp; /nix/store/pb7f0bi4j58nfh74qpv1l1zhfxh9kcpd-ocaml-4.14.3/bin/ocamlopt.opt -w -3 -bin-annot -thread -safe-string -g -I src/.main.objs/byte -I src/.main.objs/native -I /nix/store/0l40ylj5yk5h7z5rvgxfiwld16v5b5n9-ocaml4.14.3-parsexp-0.16.0/lib/ocaml/4.14.3/site-lib/parsexp -I /nix/store/20l5vhah5rz2f523y0svjd1smy40pyha-ocaml4.14.3-biniou-1.2.2/lib/ocaml/4.14.3/site-lib/biniou -I /nix/store/2gbz6ry7n162q78ffs1298s01mr3yq67-ocaml4.14.3-sexplib-0.16.0/lib/ocaml/4.14.3/site-lib/sexplib -I /nix/store/2nishb76xqh6dmj60r0i6lfkk0a8g71i-ocaml4.14.3-ppx_deriving-6.0.3/lib/ocaml/4.14.3/site-lib/ppx_deriving/runtime -I /nix/store/2ydm7a08h9dfmg9x4ixij1k0ifg1ly0q-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base -I /nix/store/2ydm7a08h9dfmg9x4ixij1k0ifg1ly0q-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/base_internalhash_types -I /nix/store/2ydm7a08h9dfmg9x4ixij1k0ifg1ly0q-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/caml -I /nix/store/2ydm7a08h9dfmg9x4ixij1k0ifg1ly0q-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/md5 -I /nix/store/2ydm7a08h9dfmg9x4ixij1k0ifg1ly0q-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/shadow_stdlib -I /nix/store/3js6zfbg0ys6xwfxp0v5y8rb781wc1rs-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/core -I /nix/store/3js6zfbg0ys6xwfxp0v5y8rb781wc1rs-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/jpeg -I /nix/store/3js6zfbg0ys6xwfxp0v5y8rb781wc1rs-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/png -I /nix/store/44gzks5vjfr2pzm4xfb0fxapscw3jy53-ocaml4.14.3-time_now-0.16.0/lib/ocaml/4.14.3/site-lib/time_now -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/base_for_tests -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/command -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/filename_base -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/heap_block -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/univ_map -I /nix/store/47bz1hvqf2lmiszic7q9i2rvyfw68pn3-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/validate -I /nix/store/4jgjj3mgkq54r5874q2y3r3519dg3jna-ocaml4.14.3-otfed-0.3.1/lib/ocaml/4.14.3/site-lib/otfed -I /nix/store/4nxv9l8rss0qf6wb1i81m3wa3fljhnxm-ocaml4.14.3-jane-street-headers-0.16.0/lib/ocaml/4.14.3/site-lib/jane-street-headers -I /nix/store/4rbd5zfj9xvp48cfjckdwnfp3r0mjrbr-ocaml4.14.3-ppx_assert-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_assert/runtime-lib -I /nix/store/5zlb96hkfvvrn9sgjnyjjb2hiff1lfdv-ocaml4.14.3-camlp-streams-5.0.1/lib/ocaml/4.14.3/site-lib/camlp-streams -I /nix/store/6qy1bvxabjdlyb2sa4ai8sc3x93381j5-ocaml4.14.3-ppx_inline_test-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_inline_test/config -I /nix/store/6qy1bvxabjdlyb2sa4ai8sc3x93381j5-ocaml4.14.3-ppx_inline_test-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_inline_test/runtime-lib -I /nix/store/6zkzipvp8vwrz9bb3lap1rgphsga3b0x-ocaml4.14.3-splittable_random-0.16.0/lib/ocaml/4.14.3/site-lib/splittable_random -I /nix/store/7pc5dljdff6avw8l93lvrx1si19s7afm-ocaml4.14.3-stdio-0.16.0/lib/ocaml/4.14.3/site-lib/stdio -I /nix/store/7wwzq4k86saxszhkv46yp6hrn6kq19q5-ocaml4.14.3-uucp-17.0.0/lib/ocaml/4.14.3/site-lib/uucp -I /nix/store/8jh52vjgl9h1wh2ga69xp3iwi9brq42a-ocaml4.14.3-batteries-3.10.0/lib/ocaml/4.14.3/site-lib/batteries -I /nix/store/8jh52vjgl9h1wh2ga69xp3iwi9brq42a-ocaml4.14.3-batteries-3.10.0/lib/ocaml/4.14.3/site-lib/batteries/unthreaded -I /nix/store/a3fpfxljrad20a3ig86kjzv9zayvp70c-ocaml4.14.3-menhirLib-20260203/lib/ocaml/4.14.3/site-lib/menhirLib -I /nix/store/b6q0czmvz1v8r8p1n54i1rpnkkgnznz6-ocaml4.14.3-int_repr-0.16.0/lib/ocaml/4.14.3/site-lib/int_repr -I /nix/store/bbyzy623fa6i57652zqwfxw0s8hibj58-ocaml4.14.3-ppx_log-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_log/types -I /nix/store/bjqf4hcfzs8rm4c7kg9v89b5138mix4a-ocaml4.14.3-yojson-with-position-1.4.2/lib/ocaml/4.14.3/site-lib/yojson-with-position -I /nix/store/f0idpmp8bpq2l0hxpm33i1dfzszswwqh-ocaml4.14.3-bin_prot-0.16.0/lib/ocaml/4.14.3/site-lib/bin_prot -I /nix/store/f0idpmp8bpq2l0hxpm33i1dfzszswwqh-ocaml4.14.3-bin_prot-0.16.0/lib/ocaml/4.14.3/site-lib/bin_prot/shape -I /nix/store/ghj5mrnm0zwbrw8f5ncag6xvvgb5svjw-ocaml4.14.3-ppx_stable_witness-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_stable_witness/runtime -I /nix/store/ghj5mrnm0zwbrw8f5ncag6xvvgb5svjw-ocaml4.14.3-ppx_stable_witness-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_stable_witness/stable_witness -I /nix/store/h7nxk8y40bdv6ip13nw8ikz85qacgn11-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/collector -I /nix/store/h7nxk8y40bdv6ip13nw8ikz85qacgn11-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/common -I /nix/store/h7nxk8y40bdv6ip13nw8ikz85qacgn11-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/config -I /nix/store/h7nxk8y40bdv6ip13nw8ikz85qacgn11-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/config_types -I /nix/store/hajp3fx8zdmzjqj3z183hqgn11c6qw7h-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel -I /nix/store/hajp3fx8zdmzjqj3z183hqgn11c6qw7h-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel/pairing_heap -I /nix/store/hajp3fx8zdmzjqj3z183hqgn11c6qw7h-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel/tuple_pool -I /nix/store/ijf5db6cwbjqilv2idyn4fmlpwigsyl6-ocaml4.14.3-ppx_bench-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_bench/runtime-lib -I /nix/store/ja31rvf63yl25qasadl84szp38wkqj3k-ocaml4.14.3-uunf-17.0.0/lib/ocaml/4.14.3/site-lib/uunf -I /nix/store/kahrs1rz3kapn4j96wz2fj1w5c0n9nsd-ocaml4.14.3-base_quickcheck-0.16.0/lib/ocaml/4.14.3/site-lib/base_quickcheck -I /nix/store/kahrs1rz3kapn4j96wz2fj1w5c0n9nsd-ocaml4.14.3-base_quickcheck-0.16.0/lib/ocaml/4.14.3/site-lib/base_quickcheck/ppx_quickcheck/runtime -I /nix/store/krg5cy6jyy8a3jypc0g27fknk7p3i6js-ocaml4.14.3-ppx_compare-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_compare/runtime-lib -I /nix/store/llf06cpz4ha3g86dq4py582p6bfl0hb5-ocaml4.14.3-typerep-0.16.0/lib/ocaml/4.14.3/site-lib/typerep -I /nix/store/mvimh2hk5zqn85wlz4871f50c1j2vl2f-ocaml4.14.3-ppx_here-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_here/runtime-lib -I /nix/store/pb7f0bi4j58nfh74qpv1l1zhfxh9kcpd-ocaml-4.14.3/lib/ocaml/threads -I /nix/store/plyxr1r1h309gd3yywgbyqs12237ka3m-ocaml4.14.3-ppx_hash-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_hash/runtime-lib -I /nix/store/q9ckzbas4abni928hcf5l100m5cgw7ya-ocaml4.14.3-uutf-1.0.4/lib/ocaml/4.14.3/site-lib/uutf -I /nix/store/qlz824rwilcvgy572icni9b7829z1ay6-ocaml4.14.3-sexplib0-0.16.0/lib/ocaml/4.14.3/site-lib/sexplib0 -I /nix/store/rmijrl1bd6x6cda4dgrhwxvihwzrrz5m-ocaml4.14.3-num-1.6/lib/ocaml/4.14.3/site-lib/num -I /nix/store/sf2ffh6dbqnb44dkc7g1q2898n1a829b-ocaml4.14.3-ppx_enumerate-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_enumerate/runtime-lib -I /nix/store/skpmymqlbpgqfz1ny4x6zw58snwcbwla-ocaml4.14.3-base_bigstring-0.16.0/lib/ocaml/4.14.3/site-lib/base_bigstring -I /nix/store/vg33q99z5qgxarb4fdkxpinsizkjqxp4-ocaml4.14.3-fieldslib-0.16.0/lib/ocaml/4.14.3/site-lib/fieldslib -I /nix/store/wavy51kp066j2cna7x3mgq3rccvf5071-ocaml4.14.3-omd-2.0.0.alpha4/lib/ocaml/4.14.3/site-lib/omd -I /nix/store/wykp7if4hbygsfswm8nyirxlrrncailh-ocaml4.14.3-easy-format-1.3.4/lib/ocaml/4.14.3/site-lib/easy-format -I /nix/store/xp81nv2gg2ifa7jk4b6hfc8fw4gx4n8f-ocaml4.14.3-camlpdf-2.9/lib/ocaml/4.14.3/site-lib/camlpdf -I /nix/store/xrvsqw1yaj39yvgiwaxp5vzwpqcrz6k9-ocaml4.14.3-variantslib-0.16.0/lib/ocaml/4.14.3/site-lib/variantslib -I /nix/store/xvig3fbczrm238qlhbrzsyvb5l545hai-ocaml4.14.3-ppx_module_timer-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_module_timer/runtime -I /nix/store/xxq7nhp8153y8hvyy3saacg7g6r8p3df-ocaml4.14.3-ppx_sexp_conv-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_sexp_conv/runtime-lib -intf-suffix .ml -no-alias-deps -open Main__ -o src/.main.objs/native/main__DecodeMD.cmx -c -impl src/decodeMD.pp.ml)
File &quot;src/md/decodeMD.ml&quot;, line 17, characters 17-25:
Error: Unbound type constructor Omd.name
Done: 98% (1339/1364, 25 left, 1 failed) (jobs: 3)

Done: 98% (1339/1364, 25 left, 2 failed) (jobs: 2)

Done: 98% (1341/1364, 23 left, 2 failed) (jobs: 1)

Done: 98% (1343/1364, 21 left, 2 failed) (jobs: 1)
                                                  </pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ocamlPackages.sail (ocamlPackages_latest.sail)
- sail-riscv
- satysfi

  :white_check_mark: 9 packages built:

- beluga
- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- ocamlPackages.cow (ocamlPackages_latest.cow)
- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.lsp (ocamlPackages_latest.lsp)
- ocamlPackages.ocaml-lsp (ocamlPackages_latest.ocaml-lsp)
- ocamlPackages.omd (ocamlPackages_latest.omd)
- ocamlPackages.stog_markdown (ocamlPackages_latest.stog_markdown)

---

Error logs: `aarch64-linux`

ocamlPackages.sail
<pre>Done: 98% (2219/2260, 41 left, 3 failed) (jobs: 4)

Done: 98% (2220/2260, 40 left, 3 failed) (jobs: 4)

Done: 98% (2223/2260, 37 left, 3 failed) (jobs: 4)

Done: 98% (2227/2260, 33 left, 3 failed) (jobs: 3)

Done: 98% (2228/2260, 32 left, 3 failed) (jobs: 3)

Done: 98% (2229/2260, 31 left, 3 failed) (jobs: 3)

Done: 98% (2230/2260, 30 left, 3 failed) (jobs: 3)

Done: 98% (2233/2260, 27 left, 3 failed) (jobs: 2)

Done: 98% (2237/2260, 23 left, 3 failed) (jobs: 1)

Done: 99% (2238/2260, 22 left, 3 failed) (jobs: 1)
                                                  </pre>

satysfi
<pre>
Done: 97% (1333/1364, 31 left, 1 failed) (jobs: 4)

Done: 97% (1335/1364, 29 left, 1 failed) (jobs: 3)

Done: 98% (1337/1364, 27 left, 1 failed) (jobs: 3)

Done: 98% (1339/1364, 25 left, 1 failed) (jobs: 3)

(cd _build/default &amp;&amp; /nix/store/avl9np5jc7050gsp65bpay51f7bbfkgf-ocaml-4.14.3/bin/ocamlopt.opt -w -3 -bin-annot -thread -safe-string -g -I src/.main.objs/byte -I src/.main.objs/native -I /nix/store/078qck17a6zkfl23gnzq5rhxlysq2cps-ocaml4.14.3-yojson-with-position-1.4.2/lib/ocaml/4.14.3/site-lib/yojson-with-position -I /nix/store/0f5iry087cfx0ijg3nyh5xlijs4f7k8x-ocaml4.14.3-ppx_deriving-6.0.3/lib/ocaml/4.14.3/site-lib/ppx_deriving/runtime -I /nix/store/0lxi90lzh0dgsaqsjp3s1vdhmj66bkwn-ocaml4.14.3-stdio-0.16.0/lib/ocaml/4.14.3/site-lib/stdio -I /nix/store/19pvs53c81874xdz3phmf4kcsgpnad2d-ocaml4.14.3-ppx_here-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_here/runtime-lib -I /nix/store/3mwfr4wadkh3v6j8igaw9ld8mzr32dr4-ocaml4.14.3-base_bigstring-0.16.0/lib/ocaml/4.14.3/site-lib/base_bigstring -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/base_for_tests -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/command -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/filename_base -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/heap_block -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/univ_map -I /nix/store/5fqnicl5q69jlpr56i5w38f8lwgfl76k-ocaml4.14.3-core-0.16.2/lib/ocaml/4.14.3/site-lib/core/validate -I /nix/store/5sxbi4pbp7225jvdcc7brdmrw617bp4r-ocaml4.14.3-otfed-0.3.1/lib/ocaml/4.14.3/site-lib/otfed -I /nix/store/61p0a9sris1cxajxf2czq1sg0dgcadwd-ocaml4.14.3-variantslib-0.16.0/lib/ocaml/4.14.3/site-lib/variantslib -I /nix/store/75b69sb781yacarkl9dk4wgls2lz0z77-ocaml4.14.3-uutf-1.0.4/lib/ocaml/4.14.3/site-lib/uutf -I /nix/store/8jzrmbndxyf2wvsr5i878drvw8v59ppm-ocaml4.14.3-base_quickcheck-0.16.0/lib/ocaml/4.14.3/site-lib/base_quickcheck -I /nix/store/8jzrmbndxyf2wvsr5i878drvw8v59ppm-ocaml4.14.3-base_quickcheck-0.16.0/lib/ocaml/4.14.3/site-lib/base_quickcheck/ppx_quickcheck/runtime -I /nix/store/8qlqpv9c3h31mn9dda21vr2gxr0ai3wc-ocaml4.14.3-ppx_hash-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_hash/runtime-lib -I /nix/store/972d6911zqkhaqh01j0njq8m0rnfvq8w-ocaml4.14.3-time_now-0.16.0/lib/ocaml/4.14.3/site-lib/time_now -I /nix/store/9c7vcz82aydyg9f0rv2gn5l6819c3wmb-ocaml4.14.3-num-1.6/lib/ocaml/4.14.3/site-lib/num -I /nix/store/a20cqnfv84sgsfpvy33kr3ifskv9kx7y-ocaml4.14.3-ppx_assert-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_assert/runtime-lib -I /nix/store/a48vqg49nxndlxg8ygjndrs1whl3sx87-ocaml4.14.3-omd-2.0.0.alpha4/lib/ocaml/4.14.3/site-lib/omd -I /nix/store/a8md8bh8dwxykhakly5ma3k13q85f2z0-ocaml4.14.3-ppx_module_timer-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_module_timer/runtime -I /nix/store/avl9np5jc7050gsp65bpay51f7bbfkgf-ocaml-4.14.3/lib/ocaml/threads -I /nix/store/ba5pl16cx1vaxqan2kss6lzr6qnwp027-ocaml4.14.3-int_repr-0.16.0/lib/ocaml/4.14.3/site-lib/int_repr -I /nix/store/bkvyc14wysdp04a9zgdh2ad78cgg7zi8-ocaml4.14.3-sexplib0-0.16.0/lib/ocaml/4.14.3/site-lib/sexplib0 -I /nix/store/c0f4ifxsgp388b75gccnrwlbsjhkgbrl-ocaml4.14.3-batteries-3.10.0/lib/ocaml/4.14.3/site-lib/batteries -I /nix/store/c0f4ifxsgp388b75gccnrwlbsjhkgbrl-ocaml4.14.3-batteries-3.10.0/lib/ocaml/4.14.3/site-lib/batteries/unthreaded -I /nix/store/did99x3jm8kmnhh62q5zxg6rdrg281ra-ocaml4.14.3-ppx_sexp_conv-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_sexp_conv/runtime-lib -I /nix/store/fw2x00bjvcpspa7m0h6c7y1cr1pa6hsi-ocaml4.14.3-ppx_enumerate-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_enumerate/runtime-lib -I /nix/store/fw5cr1ydhx9s4s1k95fdi70x4s6zddr1-ocaml4.14.3-sexplib-0.16.0/lib/ocaml/4.14.3/site-lib/sexplib -I /nix/store/fw841dv5wijcg42d3y7s71j63jf003f1-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel -I /nix/store/fw841dv5wijcg42d3y7s71j63jf003f1-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel/pairing_heap -I /nix/store/fw841dv5wijcg42d3y7s71j63jf003f1-ocaml4.14.3-core_kernel-0.16.0/lib/ocaml/4.14.3/site-lib/core_kernel/tuple_pool -I /nix/store/ghz60zm17z3cjy939j093pvlhrvvkv3w-ocaml4.14.3-parsexp-0.16.0/lib/ocaml/4.14.3/site-lib/parsexp -I /nix/store/gjgasg24r87083i8ff9q8f6dclpk0y92-ocaml4.14.3-ppx_stable_witness-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_stable_witness/runtime -I /nix/store/gjgasg24r87083i8ff9q8f6dclpk0y92-ocaml4.14.3-ppx_stable_witness-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_stable_witness/stable_witness -I /nix/store/hiwmha8i0ri6ds08lgfl4yr51sg8qgl9-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base -I /nix/store/hiwmha8i0ri6ds08lgfl4yr51sg8qgl9-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/base_internalhash_types -I /nix/store/hiwmha8i0ri6ds08lgfl4yr51sg8qgl9-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/caml -I /nix/store/hiwmha8i0ri6ds08lgfl4yr51sg8qgl9-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/md5 -I /nix/store/hiwmha8i0ri6ds08lgfl4yr51sg8qgl9-ocaml4.14.3-base-0.16.2/lib/ocaml/4.14.3/site-lib/base/shadow_stdlib -I /nix/store/hkz4xb73mgai4kl5vs0i0br412lklfib-ocaml4.14.3-splittable_random-0.16.0/lib/ocaml/4.14.3/site-lib/splittable_random -I /nix/store/ibdxl17pvhyam2svacjynvjj5icg47vv-ocaml4.14.3-uucp-17.0.0/lib/ocaml/4.14.3/site-lib/uucp -I /nix/store/j34h4ymvlgcimy9621ab9mw97kaxcxiy-ocaml4.14.3-uunf-17.0.0/lib/ocaml/4.14.3/site-lib/uunf -I /nix/store/kl3fbcypdydck3yd4mfvyn49qvp5wndb-ocaml4.14.3-bin_prot-0.16.0/lib/ocaml/4.14.3/site-lib/bin_prot -I /nix/store/kl3fbcypdydck3yd4mfvyn49qvp5wndb-ocaml4.14.3-bin_prot-0.16.0/lib/ocaml/4.14.3/site-lib/bin_prot/shape -I /nix/store/mjsa36g0qwj7hqc6mryzyp15ih3h08jx-ocaml4.14.3-ppx_bench-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_bench/runtime-lib -I /nix/store/q3vbgmhs0wmfy3v1g98b6rn3pd2h8a5d-ocaml4.14.3-typerep-0.16.0/lib/ocaml/4.14.3/site-lib/typerep -I /nix/store/qd3csim0rs06xkiwlpw55rfj1za72gny-ocaml4.14.3-biniou-1.2.2/lib/ocaml/4.14.3/site-lib/biniou -I /nix/store/qi6z1mlvyhxwjbdxcsh5wlqhva5yky8m-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/collector -I /nix/store/qi6z1mlvyhxwjbdxcsh5wlqhva5yky8m-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/common -I /nix/store/qi6z1mlvyhxwjbdxcsh5wlqhva5yky8m-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/config -I /nix/store/qi6z1mlvyhxwjbdxcsh5wlqhva5yky8m-ocaml4.14.3-ppx_expect-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_expect/config_types -I /nix/store/rv8k2aj17cq44sw43w3kzdjszhnwyahj-ocaml4.14.3-camlpdf-2.9/lib/ocaml/4.14.3/site-lib/camlpdf -I /nix/store/sinzvgc4wjj43m8mkk3pp7hv4padi683-ocaml4.14.3-ppx_compare-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_compare/runtime-lib -I /nix/store/slfzzdjhygm8abj2gxins3pzj5w82dcx-ocaml4.14.3-camlp-streams-5.0.1/lib/ocaml/4.14.3/site-lib/camlp-streams -I /nix/store/sn42v1w7g7aav47svr9smlcindcd1p0c-ocaml4.14.3-ppx_inline_test-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_inline_test/config -I /nix/store/sn42v1w7g7aav47svr9smlcindcd1p0c-ocaml4.14.3-ppx_inline_test-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_inline_test/runtime-lib -I /nix/store/wnck21pj4494qa0v44qxgwr9wrxv1jai-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/core -I /nix/store/wnck21pj4494qa0v44qxgwr9wrxv1jai-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/jpeg -I /nix/store/wnck21pj4494qa0v44qxgwr9wrxv1jai-ocaml4.14.3-camlimages-5.0.5/lib/ocaml/4.14.3/site-lib/camlimages/png -I /nix/store/xn84s0h1sijc9js96yaa3vvk9przqpra-ocaml4.14.3-easy-format-1.3.4/lib/ocaml/4.14.3/site-lib/easy-format -I /nix/store/ym2fpcbrfdc9iqip6r34pw07ayb50gg4-ocaml4.14.3-fieldslib-0.16.0/lib/ocaml/4.14.3/site-lib/fieldslib -I /nix/store/yrhwrk1hxagncgsgrr6dqil4bwwsp9d6-ocaml4.14.3-ppx_log-0.16.0/lib/ocaml/4.14.3/site-lib/ppx_log/types -I /nix/store/z74f1wvplv83rxkfhf3c9khz4pzx81dg-ocaml4.14.3-jane-street-headers-0.16.0/lib/ocaml/4.14.3/site-lib/jane-street-headers -I /nix/store/zh7z4nr20hlllg72hz1kfg2vh03gfwq7-ocaml4.14.3-menhirLib-20260203/lib/ocaml/4.14.3/site-lib/menhirLib -intf-suffix .ml -no-alias-deps -open Main__ -o src/.main.objs/native/main__DecodeMD.cmx -c -impl src/decodeMD.pp.ml)
File &quot;src/md/decodeMD.ml&quot;, line 17, characters 17-25:
Error: Unbound type constructor Omd.name
Done: 98% (1339/1364, 25 left, 1 failed) (jobs: 3)

Done: 98% (1339/1364, 25 left, 2 failed) (jobs: 2)

Done: 98% (1341/1364, 23 left, 2 failed) (jobs: 1)

Done: 98% (1343/1364, 21 left, 2 failed) (jobs: 1)
                                                  </pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- ocamlPackages.sail (ocamlPackages_latest.sail)
- ocamlPackages.stog_markdown (ocamlPackages_latest.stog_markdown)
- sail-riscv
- satysfi

  :white_check_mark: 8 packages built:

- beluga
- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- ocamlPackages.cow (ocamlPackages_latest.cow)
- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)
- ocamlPackages.lsp (ocamlPackages_latest.lsp)
- ocamlPackages.ocaml-lsp (ocamlPackages_latest.ocaml-lsp)
- ocamlPackages.omd (ocamlPackages_latest.omd)

---

Error logs: `aarch64-darwin`

ocamlPackages.sail
<pre>Done: 98% (2217/2260, 43 left, 3 failed) (jobs: 3)

Done: 98% (2218/2260, 42 left, 3 failed) (jobs: 3)

Done: 98% (2223/2260, 37 left, 3 failed) (jobs: 3)

Done: 98% (2227/2260, 33 left, 3 failed) (jobs: 3)

Done: 98% (2228/2260, 32 left, 3 failed) (jobs: 3)

Done: 98% (2229/2260, 31 left, 3 failed) (jobs: 3)

Done: 98% (2233/2260, 27 left, 3 failed) (jobs: 2)

Done: 98% (2236/2260, 24 left, 3 failed) (jobs: 1)

Done: 98% (2237/2260, 23 left, 3 failed) (jobs: 1)

Done: 99% (2238/2260, 22 left, 3 failed) (jobs: 1)
                                                  </pre>
