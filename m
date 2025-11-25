From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphics:_5.1.2_=E2=86=92_5.2.0?=
Date: Tue, 25 Nov 2025 12:29:56 +0000
Message-ID: <464693.c3575421545@nixpkgs.nixlore.dev>
In-Reply-To: <464693@nixpkgs.nixlore.dev>
References: <464693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464693#issuecomment-3575421545
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464693`
Commit: [`7641c499ec84ae2b82a255d47c5bace27714677a`](https://github.com/NixOS/nixpkgs/commit/7641c499ec84ae2b82a255d47c5bace27714677a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7641c499ec84ae2b82a255d47c5bace27714677a..pull/464693/head))
Merge: [`e69a44acd74f6c3862fac936b8c5e169d7b94fc9`](https://github.com/NixOS/nixpkgs/commit/e69a44acd74f6c3862fac936b8c5e169d7b94fc9)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19668813904

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- advi
- glsurf
- liquidsoap
- ocamlPackages.camlimages
- ocamlPackages.graphics
- satysfi

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- advi
- glsurf
- liquidsoap
- ocamlPackages.camlimages
- ocamlPackages.graphics
- satysfi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- advi
- satysfi

  :white_check_mark: 3 packages built:

- glsurf
- ocamlPackages.camlimages
- ocamlPackages.graphics

---

Error logs: `x86_64-darwin`

satysfi
<pre>Done: 99% (1353/1364, 11 left) (jobs: 1)

Done: 99% (1355/1364, 9 left) (jobs: 2)

Done: 99% (1358/1364, 6 left) (jobs: 2)

Done: 99% (1359/1364, 5 left) (jobs: 2)

Done: 99% (1361/1364, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 2, characters 7-14:
2 |  (name satysfi)
           ^^^^^^^
(cd _build/default &amp;&amp; /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/bin/ocamlopt.opt -w -40 -g -o bin/satysfi.exe /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml/str.cmxa -I /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml /nix/store/0kixs9cfm8j2xs3fxsda70g1iny0ghnm-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num/nums.cmxa -I /nix/store/0kixs9cfm8j2xs3fxsda70g1iny0ghnm-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num -I /nix/store/0kixs9cfm8j2xs3fxsda70g1iny0ghnm-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num /nix/store/7srcdnnzs0msf5pcvdwkc10j8zygdm8g-ocaml4.14.2-camlp-streams-5.0.1/lib/ocaml/4.14.2/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml/unix.cmxa -I /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml/bigarray.cmxa -I /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml /nix/store/9k4g1xnsra5b1ds0f5lgazfvwdr5nkkf-ocaml4.14.2-batteries-3.10.0/lib/ocaml/4.14.2/site-lib/batteries/unthreaded/batteries_unthreaded.cmxa /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml/threads/threads.cmxa -I /nix/store/2agmi5zvp032acpnyrw2jp9r4z0paf69-ocaml-4.14.2/lib/ocaml /nix/store/9k4g1xnsra5b1ds0f5lgazfvwdr5nkkf-ocaml4.14.2-batteries-3.10.0/lib/ocaml/4.14.2/site-lib/batteries/batteries.cmxa /nix/store/g645irymyih6lf82yxz3f876zsrzqvn9-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/core/camlimages.cmxa /nix/store/g645irymyih6lf82yxz3f876zsrzqvn9-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/jpeg/camlimages_jpeg.cmxa -I /nix/store/g645irymyih6lf82yxz3f876zsrzqvn9-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/jpeg /nix/store/g645irymyih6lf82yxz3f876zsrzqvn9-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/png/camlimages_png.cmxa -I /nix/store/g645irymyih6lf82yxz3f876zsrzqvn9-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/png /nix/store/58yyg681jrnna1aqa66fbxdc105a1knc-ocaml4.14.2-camlpdf-2.8/lib/ocaml/4.14.2/site-lib/camlpdf/camlpdf.cmxa -I /nix/store/58yyg681jrnna1aqa66fbxdc105a1knc-ocaml4.14.2-camlpdf-2.8/lib/ocaml/4.14.2/site-lib/camlpdf /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base_internalhash_types/base_internalhash_types.cmxa -I /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base_internalhash_types /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/caml/caml.cmxa /nix/store/70dwpyj9f1a7sxj2ah3gih94yxgnkcdr-ocaml4.14.2-sexplib0-0.16.0/lib/ocaml/4.14.2/site-lib/sexplib0/sexplib0.cmxa /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/shadow_stdlib/shadow_stdlib.cmxa /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base.cmxa -I /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base /nix/store/lrli8g69p0fhxq97k7bn31qx2yhwh1mn-ocaml4.14.2-ppx_sexp_conv-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/y5qq9lip1mf4csyblgabk7pl9d170mak-ocaml4.14.2-ppx_compare-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_compare/runtime-lib/ppx_compare_lib.cmxa /nix/store/bvwgivkkk1kiyn76l4j27wfynw0qqnnd-ocaml4.14.2-ppx_enumerate-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_enumerate/runtime-lib/ppx_enumerate_lib.cmxa /nix/store/aw3a0jry39gxpsiif2iy4xqdwfs5qxsm-ocaml4.14.2-ppx_hash-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_hash/runtime-lib/ppx_hash_lib.cmxa /nix/store/dck6cp4h4vhlvl4c57f6cdr69db0bh1q-ocaml4.14.2-ppx_here-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_here/runtime-lib/ppx_here_lib.cmxa /nix/store/nkls9rjxmhpd5hj871qyliy2mcwv05gl-ocaml4.14.2-ppx_assert-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_assert/runtime-lib/ppx_assert_lib.cmxa /nix/store/i29ma80kiin6pfl0vn0rl9lsjk05ga9f-ocaml4.14.2-ppx_bench-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_bench/runtime-lib/ppx_bench_lib.cmxa /nix/store/z62vh5dbcyb8k1pk1ywkz21l8v6fzkbm-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/md5/md5_lib.cmxa /nix/store/vk6c7ni0rg10xd1yg5mpidihp3maj6fy-ocaml4.14.2-fieldslib-0.16.0/lib/ocaml/4.14.2/site-lib/fieldslib/fieldslib.cmxa /nix/store/q0v3a2k9062ikfnjwbw3ix9m4im9i5pm-ocaml4.14.2-variantslib-0.16.0/lib/ocaml/4.14.2/site-lib/variantslib/variantslib.cmxa /nix/store/gdm5yn9ccyd02cjx76jcj7zk67vzr0wb-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot/shape/bin_shape.cmxa /nix/store/pmrpfcilqg34yxvgwcv69b942jq5kzz6-ocaml4.14.2-ppx_stable_witness-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_stable_witness/stable_witness/stable_witness.cmxa /nix/store/gdm5yn9ccyd02cjx76jcj7zk67vzr0wb-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot/bin_prot.cmxa -I /nix/store/gdm5yn9ccyd02cjx76jcj7zk67vzr0wb-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot /nix/store/8r2k9bdsbrks0mk984lbw7qfn974b564-ocaml4.14.2-ppx_inline_test-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_inline_test/config/inline_test_config.cmxa /nix/store/hbazdhcp26h0aqj30s1s2v0kvb2cdw7k-ocaml4.14.2-jane-street-headers-0.16.0/lib/ocaml/4.14.2/site-lib/jane-street-headers/jane_street_headers.cmxa /nix/store/mrcrhs1f3cyi80281ic5xyx10lcqa9my-ocaml4.14.2-time_now-0.16.0/lib/ocaml/4.14.2/site-lib/time_now/time_now.cmxa -I /nix/store/mrcrhs1f3cyi80281ic5xyx10lcqa9my-ocaml4.14.2-time_now-0.16.0/lib/ocaml/4.14.2/site-lib/time_now /nix/store/8r2k9bdsbrks0mk984lbw7qfn974b564-ocaml4.14.2-ppx_inline_test-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_inline_test/runtime-lib/ppx_inline_test_lib.cmxa /nix/store/sa7bh2cjyy23in30agkx2c6lca43rp1d-ocaml4.14.2-stdio-0.16.0/lib/ocaml/4.14.2/site-lib/stdio/stdio.cmxa /nix/store/qhd6q3i38askdx2ph7hjgyxw00cqsr9m-ocaml4.14.2-ppx_module_timer-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_module_timer/runtime/ppx_module_timer_runtime.cmxa /nix/store/pmrpfcilqg34yxvgwcv69b942jq5kzz6-ocaml4.14.2-ppx_stable_witness-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_stable_witness/runtime/ppx_stable_witness_runtime.cmxa /nix/store/dqmj1ck8zvlclv3nhz4aw71z2176n0rv-ocaml4.14.2-typerep-0.16.0/lib/ocaml/4.14.2/site-lib/typerep/typerep_lib.cmxa /nix/store/j34hcc287v676wpqljla18xajrryz4ja-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/common/expect_test_common.cmxa /nix/store/j34hcc287v676wpqljla18xajrryz4ja-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/config_types/expect_test_config_types.cmxa /nix/store/j34hcc287v676wpqljla18xajrryz4ja-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/collector/expect_test_collector.cmxa -I /nix/store/j34hcc287v676wpqljla18xajrryz4ja-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/collector /nix/store/j34hcc287v676wpqljla18xajrryz4ja-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/config/expect_test_config.cmxa /nix/store/74rl09rp956f51bjqld1cfasfpshn80j-ocaml4.14.2-parsexp-0.16.0/lib/ocaml/4.14.2/site-lib/parsexp/parsexp.cmxa /nix/store/z9inys7b733fl4b2zkn1s4q5p6war1fw-ocaml4.14.2-sexplib-0.16.0/lib/ocaml/4.14.2/site-lib/sexplib/sexplib.cmxa /nix/store/ww3z6azh436bkfk388hmvjiq98wk4yb1-ocaml4.14.2-ppx_log-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_log/types/ppx_log_types.cmxa /nix/store/s9mmibzvl91narksxga315p39sqw9c2z-ocaml4.14.2-splittable_random-0.16.0/lib/ocaml/4.14.2/site-lib/splittable_random/splittable_random.cmxa /nix/store/0r4f826001xyr5bk8k56a7qy08saw2kj-ocaml4.14.2-base_quickcheck-0.16.0/lib/ocaml/4.14.2/site-lib/base_quickcheck/base_quickcheck.cmxa /nix/store/0r4f826001xyr5bk8k56a7qy08saw2kj-ocaml4.14.2-base_quickcheck-0.16.0/lib/ocaml/4.14.2/site-lib/base_quickcheck/ppx_quickcheck/runtime/ppx_quickcheck_runtime.cmxa /nix/store/1m8v2hbxmr4jnxhhac8isqy9ss5bgffd-ocaml4.14.2-int_repr-0.16.0/lib/ocaml/4.14.2/site-lib/int_repr/int_repr.cmxa /nix/store/jg57xnyiwyh7c69qg7di3g70453d2mnm-ocaml4.14.2-base_bigstring-0.16.0/lib/ocaml/4.14.2/site-lib/base_bigstring/base_bigstring.cmxa -I /nix/store/jg57xnyiwyh7c69qg7di3g70453d2mnm-ocaml4.14.2-base_bigstring-0.16.0/lib/ocaml/4.14.2/site-lib/base_bigstring /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/base_for_tests/base_for_tests.cmxa /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/filename_base/filename_base.cmxa /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/univ_map/univ_map.cmxa /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/command/command.cmxa /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/heap_block/heap_block.cmxa -I /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/heap_block /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/validate/validate.cmxa /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/core.cmxa -I /nix/store/1p558sl2131cld0prjsrlfc7jihhxps2-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core /nix/store/9aggy7qbm9rwrmhhx2sl309ijhm0y57a-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/core_kernel.cmxa /nix/store/9aggy7qbm9rwrmhhx2sl309ijhm0y57a-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/tuple_pool/tuple_pool.cmxa /nix/store/9aggy7qbm9rwrmhhx2sl309ijhm0y57a-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/pairing_heap/pairing_heap.cmxa /nix/store/68scmqlbjw2aaa5ajdg6dkghha5a5gwh-ocaml4.14.2-menhirLib-20250903/lib/ocaml/4.14.2/site-lib/menhirLib/menhirLib.cmxa /nix/store/m2lcczvmy1clilw8lq6qa5yb54k69562-ocaml4.14.2-ppx_deriving-6.0.3/lib/ocaml/4.14.2/site-lib/ppx_deriving/runtime/ppx_deriving_runtime.cmxa /nix/store/hv73shkdlnr6ldwyjmahfa7r2dic4a20-ocaml4.14.2-otfed-0.3.1/lib/ocaml/4.14.2/site-lib/otfed/otfed.cmxa /nix/store/dlqgffmb7cb2mfk12xpw1lhlv1yqg3hp-ocaml4.14.2-uutf-1.0.4/lib/ocaml/4.14.2/site-lib/uutf/uutf.cmxa /nix/store/znhfl9pj2dcbp1b279n8s19p8ypgkszk-ocaml4.14.2-easy-format-1.3.4/lib/ocaml/4.14.2/site-lib/easy-format/easy_format.cmxa /nix/store/w1bqzfq62ddkjhiiy7ynraq1varmkirh-ocaml4.14.2-biniou-1.2.2/lib/ocaml/4.14.2/site-lib/biniou/biniou.cmxa /nix/store/nqrwxzh7acsgr2ibnl7yfh8q401wzsjb-ocaml4.14.2-yojson-with-position-1.4.2/lib/ocaml/4.14.2/site-lib/yojson-with-position/yojson.cmxa /nix/store/h0dyqdpl8yq79ms3pl9ssp3awc7xsb2l-ocaml4.14.2-omd-1.3.2/lib/ocaml/4.14.2/site-lib/omd/omd.cmxa src/main.cmxa bin/.satysfi.eobjs/native/satysfi.cmx)
ld: library not found for -lpng
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (1361/1364, 3 left) (jobs: 1)
                                       </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- satysfi

  :white_check_mark: 4 packages built:

- advi
- glsurf
- ocamlPackages.camlimages
- ocamlPackages.graphics

---

Error logs: `aarch64-darwin`

satysfi
<pre>Done: 99% (1351/1364, 13 left) (jobs: 1)

Done: 99% (1353/1364, 11 left) (jobs: 1)

Done: 99% (1358/1364, 6 left) (jobs: 2)

Done: 99% (1359/1364, 5 left) (jobs: 2)

Done: 99% (1361/1364, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 2, characters 7-14:
2 |  (name satysfi)
           ^^^^^^^
(cd _build/default &amp;&amp; /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/bin/ocamlopt.opt -w -40 -g -o bin/satysfi.exe /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml/str.cmxa -I /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml /nix/store/28p0g9zpyfvr6nmjhr68nfvbj9s3zdxh-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num/nums.cmxa -I /nix/store/28p0g9zpyfvr6nmjhr68nfvbj9s3zdxh-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num -I /nix/store/28p0g9zpyfvr6nmjhr68nfvbj9s3zdxh-ocaml4.14.2-num-1.6/lib/ocaml/4.14.2/site-lib/num /nix/store/8rdwigjb3k78xyav3b8wb6z6a9q81lwc-ocaml4.14.2-camlp-streams-5.0.1/lib/ocaml/4.14.2/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml/unix.cmxa -I /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml/bigarray.cmxa -I /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml /nix/store/fwx7pvx9pwnq8gjm38l2pcjs8z68a7q7-ocaml4.14.2-batteries-3.10.0/lib/ocaml/4.14.2/site-lib/batteries/unthreaded/batteries_unthreaded.cmxa /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml/threads/threads.cmxa -I /nix/store/cf0z1wkz6nwdfjcipxxgyhwbscf6pkyh-ocaml-4.14.2/lib/ocaml /nix/store/fwx7pvx9pwnq8gjm38l2pcjs8z68a7q7-ocaml4.14.2-batteries-3.10.0/lib/ocaml/4.14.2/site-lib/batteries/batteries.cmxa /nix/store/vfcxs53624j1ydkvan2yrxr81q4h6yqi-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/core/camlimages.cmxa /nix/store/vfcxs53624j1ydkvan2yrxr81q4h6yqi-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/jpeg/camlimages_jpeg.cmxa -I /nix/store/vfcxs53624j1ydkvan2yrxr81q4h6yqi-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/jpeg /nix/store/vfcxs53624j1ydkvan2yrxr81q4h6yqi-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/png/camlimages_png.cmxa -I /nix/store/vfcxs53624j1ydkvan2yrxr81q4h6yqi-ocaml4.14.2-camlimages-5.0.5/lib/ocaml/4.14.2/site-lib/camlimages/png /nix/store/w0rpdc34wm96w9qns0380m2xbdm1jx5w-ocaml4.14.2-camlpdf-2.8/lib/ocaml/4.14.2/site-lib/camlpdf/camlpdf.cmxa -I /nix/store/w0rpdc34wm96w9qns0380m2xbdm1jx5w-ocaml4.14.2-camlpdf-2.8/lib/ocaml/4.14.2/site-lib/camlpdf /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base_internalhash_types/base_internalhash_types.cmxa -I /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base_internalhash_types /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/caml/caml.cmxa /nix/store/gr7ivkr5kk7lhf9183zkbysp15d6mlhl-ocaml4.14.2-sexplib0-0.16.0/lib/ocaml/4.14.2/site-lib/sexplib0/sexplib0.cmxa /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/shadow_stdlib/shadow_stdlib.cmxa /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/base.cmxa -I /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base /nix/store/6sv5kcaah6wpc442jpr136pq1fdvg9cx-ocaml4.14.2-ppx_sexp_conv-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/gf46x9wx500h84nva1256g0vnx1shy70-ocaml4.14.2-ppx_compare-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_compare/runtime-lib/ppx_compare_lib.cmxa /nix/store/l47nx7zakbdj7rkq30l0yw297rbyzxxr-ocaml4.14.2-ppx_enumerate-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_enumerate/runtime-lib/ppx_enumerate_lib.cmxa /nix/store/rk1vj7lzq186gwcmr9aj1ydx00wrnjp8-ocaml4.14.2-ppx_hash-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_hash/runtime-lib/ppx_hash_lib.cmxa /nix/store/xd4mrm6k8vp5r268fjrcl7rrb9sm9z2w-ocaml4.14.2-ppx_here-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_here/runtime-lib/ppx_here_lib.cmxa /nix/store/qpc8d3q0j77a6yz2pwmfk715c22w32m2-ocaml4.14.2-ppx_assert-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_assert/runtime-lib/ppx_assert_lib.cmxa /nix/store/jbcamczfszprl569i5i986isx2h7sjrv-ocaml4.14.2-ppx_bench-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_bench/runtime-lib/ppx_bench_lib.cmxa /nix/store/rsl2kb28kqxxk48hwqn0sgw79kfkdyh0-ocaml4.14.2-base-0.16.2/lib/ocaml/4.14.2/site-lib/base/md5/md5_lib.cmxa /nix/store/b6xlc88gd2g2cydj4d5kxjfdhdhzbz28-ocaml4.14.2-fieldslib-0.16.0/lib/ocaml/4.14.2/site-lib/fieldslib/fieldslib.cmxa /nix/store/d9jg3gffgwmjbr8jmm54jmhzmjsz0900-ocaml4.14.2-variantslib-0.16.0/lib/ocaml/4.14.2/site-lib/variantslib/variantslib.cmxa /nix/store/yb5hi3ngmv3n2qp8pxqc26zf3jpykwxq-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot/shape/bin_shape.cmxa /nix/store/p53bawdl872jbdwwdggv2f404x6llkwp-ocaml4.14.2-ppx_stable_witness-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_stable_witness/stable_witness/stable_witness.cmxa /nix/store/yb5hi3ngmv3n2qp8pxqc26zf3jpykwxq-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot/bin_prot.cmxa -I /nix/store/yb5hi3ngmv3n2qp8pxqc26zf3jpykwxq-ocaml4.14.2-bin_prot-0.16.0/lib/ocaml/4.14.2/site-lib/bin_prot /nix/store/d02arm1f7nrzhmsl8w5ahiw8vl5n4fs3-ocaml4.14.2-ppx_inline_test-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_inline_test/config/inline_test_config.cmxa /nix/store/7r8sdx5fm8mb1bl52kvbp6jc2b8mx8jd-ocaml4.14.2-jane-street-headers-0.16.0/lib/ocaml/4.14.2/site-lib/jane-street-headers/jane_street_headers.cmxa /nix/store/9xkx3rqzjghxhr3v4wrrs1a8ldcv6g85-ocaml4.14.2-time_now-0.16.0/lib/ocaml/4.14.2/site-lib/time_now/time_now.cmxa -I /nix/store/9xkx3rqzjghxhr3v4wrrs1a8ldcv6g85-ocaml4.14.2-time_now-0.16.0/lib/ocaml/4.14.2/site-lib/time_now /nix/store/d02arm1f7nrzhmsl8w5ahiw8vl5n4fs3-ocaml4.14.2-ppx_inline_test-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_inline_test/runtime-lib/ppx_inline_test_lib.cmxa /nix/store/niwmzjk173yww5s1sysxxgyvs0f17smk-ocaml4.14.2-stdio-0.16.0/lib/ocaml/4.14.2/site-lib/stdio/stdio.cmxa /nix/store/nsg0wzm0lhr19caiq0ja5giyvnym1997-ocaml4.14.2-ppx_module_timer-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_module_timer/runtime/ppx_module_timer_runtime.cmxa /nix/store/p53bawdl872jbdwwdggv2f404x6llkwp-ocaml4.14.2-ppx_stable_witness-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_stable_witness/runtime/ppx_stable_witness_runtime.cmxa /nix/store/f17yav14agv1a01dcrgcb882lqa6k7wy-ocaml4.14.2-typerep-0.16.0/lib/ocaml/4.14.2/site-lib/typerep/typerep_lib.cmxa /nix/store/h0fvq17l5jib3mvlvmb69a074c0wwf7z-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/common/expect_test_common.cmxa /nix/store/h0fvq17l5jib3mvlvmb69a074c0wwf7z-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/config_types/expect_test_config_types.cmxa /nix/store/h0fvq17l5jib3mvlvmb69a074c0wwf7z-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/collector/expect_test_collector.cmxa -I /nix/store/h0fvq17l5jib3mvlvmb69a074c0wwf7z-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/collector /nix/store/h0fvq17l5jib3mvlvmb69a074c0wwf7z-ocaml4.14.2-ppx_expect-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_expect/config/expect_test_config.cmxa /nix/store/4qcjn797y3f1vd6nqx6rpzh5zw2vi1w4-ocaml4.14.2-parsexp-0.16.0/lib/ocaml/4.14.2/site-lib/parsexp/parsexp.cmxa /nix/store/95l0iypbzw8s8ajl2p9vh9payhrqc87m-ocaml4.14.2-sexplib-0.16.0/lib/ocaml/4.14.2/site-lib/sexplib/sexplib.cmxa /nix/store/gy4zps104riaa3s23yjmy5rj8r41lv68-ocaml4.14.2-ppx_log-0.16.0/lib/ocaml/4.14.2/site-lib/ppx_log/types/ppx_log_types.cmxa /nix/store/1b9jsk4c5h8lmizbfvkbxgcfchp2ms2j-ocaml4.14.2-splittable_random-0.16.0/lib/ocaml/4.14.2/site-lib/splittable_random/splittable_random.cmxa /nix/store/gkn2pjflj5n8gcc7f0w0x481v1930jr3-ocaml4.14.2-base_quickcheck-0.16.0/lib/ocaml/4.14.2/site-lib/base_quickcheck/base_quickcheck.cmxa /nix/store/gkn2pjflj5n8gcc7f0w0x481v1930jr3-ocaml4.14.2-base_quickcheck-0.16.0/lib/ocaml/4.14.2/site-lib/base_quickcheck/ppx_quickcheck/runtime/ppx_quickcheck_runtime.cmxa /nix/store/rxq372zmjq31k8k9hr7nryjqhw9y2j4m-ocaml4.14.2-int_repr-0.16.0/lib/ocaml/4.14.2/site-lib/int_repr/int_repr.cmxa /nix/store/gkq05hb02a8m5x3ymv9j7656gmkssp5l-ocaml4.14.2-base_bigstring-0.16.0/lib/ocaml/4.14.2/site-lib/base_bigstring/base_bigstring.cmxa -I /nix/store/gkq05hb02a8m5x3ymv9j7656gmkssp5l-ocaml4.14.2-base_bigstring-0.16.0/lib/ocaml/4.14.2/site-lib/base_bigstring /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/base_for_tests/base_for_tests.cmxa /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/filename_base/filename_base.cmxa /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/univ_map/univ_map.cmxa /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/command/command.cmxa /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/heap_block/heap_block.cmxa -I /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/heap_block /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/validate/validate.cmxa /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core/core.cmxa -I /nix/store/63klvqbsmmhi38z96m1p1as1zcv78la5-ocaml4.14.2-core-0.16.2/lib/ocaml/4.14.2/site-lib/core /nix/store/jz36ry0kb51rsga9imzfw8wvbzdlk4ml-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/core_kernel.cmxa /nix/store/jz36ry0kb51rsga9imzfw8wvbzdlk4ml-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/tuple_pool/tuple_pool.cmxa /nix/store/jz36ry0kb51rsga9imzfw8wvbzdlk4ml-ocaml4.14.2-core_kernel-0.16.0/lib/ocaml/4.14.2/site-lib/core_kernel/pairing_heap/pairing_heap.cmxa /nix/store/i98ih0vv5sfkgdjq119hg9g6fdpix2xy-ocaml4.14.2-menhirLib-20250903/lib/ocaml/4.14.2/site-lib/menhirLib/menhirLib.cmxa /nix/store/d1ajimv4xq1xaw1dpbvxnp89wmjh11ww-ocaml4.14.2-ppx_deriving-6.0.3/lib/ocaml/4.14.2/site-lib/ppx_deriving/runtime/ppx_deriving_runtime.cmxa /nix/store/5vflh0n6yrzwh9qncadiiwzqbzdgk68f-ocaml4.14.2-otfed-0.3.1/lib/ocaml/4.14.2/site-lib/otfed/otfed.cmxa /nix/store/0j0ldlp61gil92f1h74n3hb3nsvjpris-ocaml4.14.2-uutf-1.0.4/lib/ocaml/4.14.2/site-lib/uutf/uutf.cmxa /nix/store/kv3v16f8n2pb4z8gxvn4mj8vvf43504c-ocaml4.14.2-easy-format-1.3.4/lib/ocaml/4.14.2/site-lib/easy-format/easy_format.cmxa /nix/store/w5lvd029z63z7bkn7g3vi470cklhwxm8-ocaml4.14.2-biniou-1.2.2/lib/ocaml/4.14.2/site-lib/biniou/biniou.cmxa /nix/store/rf7aka3izh3s04hbnjnb3rcg0iirh06q-ocaml4.14.2-yojson-with-position-1.4.2/lib/ocaml/4.14.2/site-lib/yojson-with-position/yojson.cmxa /nix/store/zqn1f63nl5fgsixv3nv0g9wrvriiwbgs-ocaml4.14.2-omd-1.3.2/lib/ocaml/4.14.2/site-lib/omd/omd.cmxa src/main.cmxa bin/.satysfi.eobjs/native/satysfi.cmx)
ld: library not found for -lpng
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (1361/1364, 3 left) (jobs: 1)
                                       </pre>
