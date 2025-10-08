From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ppxlib:_0.36.0_=E2=86=92_0.36.2?=
Date: Wed, 08 Oct 2025 18:17:27 +0000
Message-ID: <449576.c3382699918@nixpkgs.nixlore.dev>
In-Reply-To: <449576@nixpkgs.nixlore.dev>
References: <449576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449576#issuecomment-3382699918
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449576`
Commit: [`fe80f1a4eba62da1afe7c5613b16aa3a2b7d3ddd`](https://github.com/NixOS/nixpkgs/commit/fe80f1a4eba62da1afe7c5613b16aa3a2b7d3ddd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe80f1a4eba62da1afe7c5613b16aa3a2b7d3ddd..pull/449576/head))
Merge: [`d90a3596a5c2e26b0402b90b6782dc5e43c31bfe`](https://github.com/NixOS/nixpkgs/commit/d90a3596a5c2e26b0402b90b6782dc5e43c31bfe)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18344961821

---
### `x86_64-linux`

  :white_check_mark: 46 packages built:

- acgtk
- alt-ergo
- alt-ergo.bin
- beluga
- caper
- cerberus
- cmdstan
- docfd
- dune-release
- easycrypt
- framac
- fstar
- google-drive-ocamlfuse
- gradescope-submit
- hol_light
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- ocsigen-i18n
- odig
- opam-publish
- patdiff
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- reason
- rtop
- sail-riscv
- satyrographos
- seppo
- slipshow
- soupault
- spatial-shell
- stanc
- stog
- wasm
- wayland-proxy-virtwl
- why3
- why3.dev
- why3find

---
### `aarch64-linux`

  :white_check_mark: 46 packages built:

- acgtk
- alt-ergo
- alt-ergo.bin
- beluga
- caper
- cerberus
- cmdstan
- docfd
- dune-release
- easycrypt
- framac
- fstar
- google-drive-ocamlfuse
- gradescope-submit
- hol_light
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- ocsigen-i18n
- odig
- opam-publish
- patdiff
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- reason
- rtop
- sail-riscv
- satyrographos
- seppo
- slipshow
- soupault
- spatial-shell
- stanc
- stog
- wasm
- wayland-proxy-virtwl
- why3
- why3.dev
- why3find

---
### `x86_64-darwin` (sandbox = true)

  :x: 11 packages failed to build:

- acgtk
- cmdstan
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- seppo

  :white_check_mark: 32 packages built:

- alt-ergo
- alt-ergo.bin
- beluga
- caper
- cerberus
- docfd
- dune-release
- easycrypt
- framac
- fstar
- gradescope-submit
- hol_light
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- ocsigen-i18n
- odig
- opam-publish
- patdiff
- reason
- rtop
- sail-riscv
- satyrographos
- slipshow
- soupault
- stanc
- stog
- wasm
- why3
- why3.dev
- why3find

---

Error logs: `x86_64-darwin`

acgtk
<pre>Done: 99% (1402/1413, 11 left) (jobs: 3)

Done: 99% (1403/1413, 10 left) (jobs: 3)

Done: 99% (1404/1413, 9 left) (jobs: 3)

Done: 99% (1406/1413, 7 left) (jobs: 2)

Done: 99% (1407/1413, 6 left) (jobs: 2)

Done: 99% (1409/1413, 4 left) (jobs: 1)

File &quot;src/scripting/dune&quot;, lines 29-32, characters 0-67:
29 | (rule
30 |  (action
31 |   (with-stdout-to doc.mld_part
32 |    (run ./doc.exe))))
Fatal error: exception Out of memory
Done: 99% (1409/1413, 4 left) (jobs: 1)
                                       </pre>

cmdstan
<pre>In file included from stan/lib/stan_math/stan/math/prim.hpp:11:
In file included from stan/lib/stan_math/stan/math/prim/constraint.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/fun.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/fun/abs.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/core.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/core/init_threadpool_tbb.hpp:18:
In file included from stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task_arena.h:23:
stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task.h:590:28: error: in-class initializer for static data member is not a constant expression
  590 |     static const kind_type binding_completed = kind_type(bound+1);
      |                            ^                   ~~~~~~~~~~~~~~~~~~
stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task.h:590:48: note: integer value 2 is outside the valid range of values [0, 1] for the enumeration type &#x27;kind_type&#x27;
  590 |     static const kind_type binding_completed = kind_type(bound+1);
      |                                                ^
1 error generated.
make: *** [make/program:30: stan/src/stan/model/model_header.hpp.gch/model_header_21_1.hpp.gch] Error 1
make: *** Waiting for unfinished jobs....
1 error generated.
make: *** [make/command:5: bin/cmdstan/stansummary.o] Error 1
1 error generated.
make: *** [make/program:14: src/cmdstan/main.o] Error 1</pre>

seppo
<pre>Done: 98% (407/414, 7 left) (jobs: 1)

Done: 98% (408/414, 6 left) (jobs: 2)

Done: 98% (409/414, 5 left) (jobs: 1)

Done: 99% (410/414, 4 left) (jobs: 1)

Done: 99% (411/414, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 30, characters 7-16:
30 |  (name seppo_bin)
            ^^^^^^^^^
(cd _build/default &amp;&amp; /nix/store/rmpp43mz7v4l8v1gxmc63lb6kizh675q-ocaml-5.3.0/bin/ocamlopt.opt -safe-string -cclib -g -o bin/seppo_bin.exe /nix/store/8w31hmp36030ypd4hn6zvb56iasdwccy-ocaml5.3.0-stringext-1.6.0/lib/ocaml/5.3.0/site-lib/stringext/stringext.cmxa /nix/store/nfby62dwx5v40cvfq74rfblyih4rbxr1-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf/bigstringaf.cmxa -I /nix/store/nfby62dwx5v40cvfq74rfblyih4rbxr1-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf /nix/store/g7jbcskwylmb7ssg6d0wv5g043h4n323-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom/angstrom.cmxa /nix/store/ygq01q0nrr1yg560l5zxx6jwqyczhz4r-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/uri.cmxa /nix/store/n0by92mqj1kl3dkavvpv1a40g7qaj7n2-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/ptime.cmxa /nix/store/fs07rgn8sfki9dkb28k9q33amqj7b1xb-ocaml5.3.0-decoders-1.0.0/lib/ocaml/5.3.0/site-lib/decoders/decoders.cmxa /nix/store/qnybr92xm8vm99cmwjyri68lhfijfavl-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf/uutf.cmxa /nix/store/1fj5hgp3awa8mipi3ikwvbn8zk451b2j-ocaml5.3.0-jsonm-1.0.2/lib/ocaml/5.3.0/site-lib/jsonm/jsonm.cmxa /nix/store/k8n5dii8fansv35xggw8yawvaf2vgshz-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct/cstruct.cmxa -I /nix/store/k8n5dii8fansv35xggw8yawvaf2vgshz-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct /nix/store/an8901gp8krc2ypk8n1ipcym7rx6h1lh-ocaml5.3.0-hex-1.5.0/lib/ocaml/5.3.0/site-lib/hex/hex.cmxa /nix/store/b6x2b4wyhmwx7fvmdnax9r6h7z3z74zc-ocaml5.3.0-sexplib0-0.17.0/lib/ocaml/5.3.0/site-lib/sexplib0/sexplib0.cmxa /nix/store/g9b3csdjj3bgqyr0q83dsj546clidimv-ocaml5.3.0-ezjsonm-1.3.0/lib/ocaml/5.3.0/site-lib/ezjsonm/ezjsonm.cmxa /nix/store/1al44b5xqsaq9fhgayli2mc39zlm5gsa-ocaml5.3.0-decoders-ezjsonm-1.0.0/lib/ocaml/5.3.0/site-lib/decoders-ezjsonm/decoders_ezjsonm.cmxa /nix/store/rmpp43mz7v4l8v1gxmc63lb6kizh675q-ocaml-5.3.0/lib/ocaml/unix/unix.cmxa /nix/store/xmmi6vdjwmslfp7s9lry5jak8225xccm-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/lwt.cmxa as2_vocab/as2_vocab.cmxa /nix/store/xc3li582vhj0c1bk6ramsr3wfl1grx0m-ocaml5.3.0-fmt-0.11.0/lib/ocaml/5.3.0/site-lib/fmt/fmt.cmxa /nix/store/9snyy7mdq0gk8dm5ydbfzrzw51yqzzbc-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/logs.cmxa /nix/store/9snyy7mdq0gk8dm5ydbfzrzw51yqzzbc-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/lwt/logs_lwt.cmxa /nix/store/2xxms00kq2nwwd97gfiv1cx3irqlpan4-ocaml5.3.0-macaddr-5.6.1/lib/ocaml/5.3.0/site-lib/macaddr/macaddr.cmxa /nix/store/7jr2fgdp3zd0r9ds9v75blayq9zxyx5n-ocaml5.3.0-domain-name-0.4.1/lib/ocaml/5.3.0/site-lib/domain-name/domain_name.cmxa /nix/store/2a4yh2h5in9a0jgw48l39l1gxj8q16g8-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/ipaddr.cmxa /nix/store/6qs9njblb5wdrpxpq415i3f2g8zjybd5-ocaml5.3.0-ppx_sexp_conv-0.17.1/lib/ocaml/5.3.0/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/qvcgnz5gj1zhgjlf9kfzxqwnj7xhb2vz-ocaml5.3.0-ipaddr-sexp-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr-sexp/ipaddr_sexp.cmxa /nix/store/1dy3bb2wv7qjj2x3z0fb1ph9v5rfn8s8-ocaml5.3.0-astring-0.8.5/lib/ocaml/5.3.0/site-lib/astring/astring.cmxa /nix/store/d645drnflnww496nxm0sa4v1daaxbfjm-ocaml5.3.0-conduit-8.0.0/lib/ocaml/5.3.0/site-lib/conduit/conduit.cmxa /nix/store/0b0jqqz2c44wcii8q01gdhwr71x7hcjh-ocaml5.3.0-conduit-lwt-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt/conduit_lwt.cmxa /nix/store/nrblc140s0jxr8g0mhw1f9g4k759m57d-ocaml5.3.0-magic-mime-1.3.1/lib/ocaml/5.3.0/site-lib/magic-mime/magic_mime_library.cmxa /nix/store/nh18ndyvycjxyvaxk9m623ah7vjx1d2l-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/ocplib_endian.cmxa /nix/store/nh18ndyvycjxyvaxk9m623ah7vjx1d2l-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring/ocplib_endian_bigstring.cmxa /nix/store/rmpp43mz7v4l8v1gxmc63lb6kizh675q-ocaml-5.3.0/lib/ocaml/threads/threads.cmxa /nix/store/xmmi6vdjwmslfp7s9lry5jak8225xccm-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix/lwt_unix.cmxa -I /nix/store/xmmi6vdjwmslfp7s9lry5jak8225xccm-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix /nix/store/ygq01q0nrr1yg560l5zxx6jwqyczhz4r-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/services/uri_services.cmxa /nix/store/2a4yh2h5in9a0jgw48l39l1gxj8q16g8-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/unix/ipaddr_unix.cmxa /nix/store/ydqvgip5pp9al1xsshk25x352qirwa5a-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl/ssl.cmxa -I /nix/store/ydqvgip5pp9al1xsshk25x352qirwa5a-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl /nix/store/3xnk2xw5nam3446p7brknwk67hcsic7n-ocaml5.3.0-lwt_ssl-1.2.0/lib/ocaml/5.3.0/site-lib/lwt_ssl/lwt_ssl.cmxa /nix/store/lbcnl22advfwg977gr9lgcx9yxjz6rps-ocaml5.3.0-conduit-lwt-unix-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt-unix/conduit_lwt_unix.cmxa /nix/store/csy43lfr84nzj905wkacim1f0lrpvq99-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re/re.cmxa /nix/store/g7dzk9xjzp7m9w3zkfpvsvw47wnfylk1-ocaml5.3.0-uri-sexp-4.4.0/lib/ocaml/5.3.0/site-lib/uri-sexp/uri_sexp.cmxa /nix/store/ssn487gw31nn1v9jfxyg2z7z2h328jrq-ocaml5.3.0-base64-3.5.1/lib/ocaml/5.3.0/site-lib/base64/base64.cmxa /nix/store/7hmphjkvynlbf5i9zp3n03wwm14jq46c-ocaml5.3.0-cohttp-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp/cohttp.cmxa /nix/store/cnfyvx2ykhwxqgz3aq4j4z75xlaqnm9s-ocaml5.3.0-cohttp-lwt-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt/cohttp_lwt.cmxa /nix/store/9snyy7mdq0gk8dm5ydbfzrzw51yqzzbc-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/fmt/logs_fmt.cmxa /nix/store/xi57y3irprazq59n12812jf4c7l8jmd5-ocaml5.3.0-cohttp-lwt-unix-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxa /nix/store/if4jfxr5rcs4iraflk712mmy4g7yvvvs-ocaml5.3.0-csexp-1.5.2/lib/ocaml/5.3.0/site-lib/csexp/csexp.cmxa /nix/store/ja556y6qmdpi9d09600zybdm3r3iq3pd-ocaml5.3.0-markup-1.0.3/lib/ocaml/5.3.0/site-lib/markup/markup.cmxa /nix/store/fyflsb4f573r5fc5v0gmd6a6s94n371i-ocaml5.3.0-camlp-streams-5.0.1/lib/ocaml/5.3.0/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/lakdwkwgjcs9h6kypm4ljd0cp9hnxwvg-ocaml5.3.0-lambdasoup-1.1.1/lib/ocaml/5.3.0/site-lib/lambdasoup/soup.cmxa /nix/store/n6x8x68qnfsjd7cv32lcd5p3kkya4iq1-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint/optint.cmxa /nix/store/ac08x5c5a504d898p6az6g9p8y4d379g-ocaml5.3.0-mcdb-0-unstable-2025-06-03/lib/ocaml/5.3.0/site-lib/mcdb/mcdb.cmxa /nix/store/jxz2mkyf5qj224yfqzjkd0lnfzrasxx6-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf/eqaf.cmxa /nix/store/xbbyanxljwv129x84jifd81pqp93rkam-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto/mirage_crypto.cmxa -I /nix/store/xbbyanxljwv129x84jifd81pqp93rkam-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto /nix/store/zggi56kc48i8vn7jv642bwji0sprd145-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c/digestif_c.cmxa -I /nix/store/zggi56kc48i8vn7jv642bwji0sprd145-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c /nix/store/zp73dkz7vc11hx5l636l0blxp9khl4q8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/mirage_crypto_rng.cmxa /nix/store/zp73dkz7vc11hx5l636l0blxp9khl4q8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix/mirage_crypto_rng_unix.cmxa -I /nix/store/zp73dkz7vc11hx5l636l0blxp9khl4q8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix /nix/store/n0by92mqj1kl3dkavvpv1a40g7qaj7n2-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock/ptime_clock.cmxa -I /nix/store/n0by92mqj1kl3dkavvpv1a40g7qaj7n2-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock -I /nix/store/n0by92mqj1kl3dkavvpv1a40g7qaj7n2-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock /nix/store/9rjdqvsqqnwy98nd5k8jdbbh9c508mf7-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass/safepass.cmxa -I /nix/store/9rjdqvsqqnwy98nd5k8jdbbh9c508mf7-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass /nix/store/rmpp43mz7v4l8v1gxmc63lb6kizh675q-ocaml-5.3.0/lib/ocaml/str/str.cmxa /nix/store/qk71909h8scagja75gq11mq6chli3ck4-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full/timedesc_tzdb_full.cmxa /nix/store/5cxpz1zc7bgdxz624054grhysbssnzby-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc/timedesc_tzlocal_unix_or_utc.cmxa /nix/store/6f6r5sksxd8zjny8z3wnjbzvq9dxcf84-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc/timedesc.cmxa /nix/store/hi887qsfnlrn2aclnaxrbc7zcnlcxw27-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/hkdf/hkdf.cmxa /nix/store/q2jq0hc5lqiqgp9flw9bs6mvss9pagbi-ocaml5.3.0-ohex-0.2.0/lib/ocaml/5.3.0/site-lib/ohex/ohex.cmxa /nix/store/3k7419vx2jq3msnxc720pzfmfh9588cd-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith/zarith.cmxa -I /nix/store/3k7419vx2jq3msnxc720pzfmfh9588cd-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith /nix/store/2i3ihac5mh9pw33gmvgl8ymjsvx1ylnb-ocaml5.3.0-mirage-crypto-pk-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-pk/mirage_crypto_pk.cmxa /nix/store/69978aahxdyfw0q275rrb83ajqmgql6p-ocaml5.3.0-asn1-combinators-0.3.2/lib/ocaml/5.3.0/site-lib/asn1-combinators/asn1_combinators.cmxa /nix/store/6xwpnksw95f9i817h2l3wvca1wkvagak-ocaml5.3.0-gmap-0.3.0/lib/ocaml/5.3.0/site-lib/gmap/gmap.cmxa /nix/store/asb47s690f6lbk6nfy1j87wxgn7hpwxa-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec/mirage_crypto_ec.cmxa -I /nix/store/asb47s690f6lbk6nfy1j87wxgn7hpwxa-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec /nix/store/hi887qsfnlrn2aclnaxrbc7zcnlcxw27-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/pbkdf/pbkdf.cmxa /nix/store/1ybki9ghsinadvsv444pz7cajqdgl757-ocaml5.3.0-x509-1.0.6/lib/ocaml/5.3.0/site-lib/x509/x509.cmxa /nix/store/93ysmximpw9cmh8zz54qvy0wkhp8v9kv-ocaml5.3.0-tls-2.0.2/lib/ocaml/5.3.0/site-lib/tls/tls.cmxa /nix/store/vw6rrski5vksif6qqlkydg9k74myf2vb-ocaml5.3.0-tls-lwt-2.0.2/lib/ocaml/5.3.0/site-lib/tls-lwt/tls_lwt.cmxa /nix/store/mlprlrm5jpghka1f1fwpz2wbxfd9yi44-ocaml5.3.0-result-1.5/lib/ocaml/5.3.0/site-lib/result/result.cmxa /nix/store/dasa70jscyy0l9wi84014k3c28i61na9-ocaml5.3.0-tyre-0.5/lib/ocaml/5.3.0/site-lib/tyre/tyre.cmxa /nix/store/ipf4zc0glykf8l8vl7hrsg8n1dpcxgg7-ocaml5.3.0-uucp-17.0.0/lib/ocaml/5.3.0/site-lib/uucp/uucp.cmxa /nix/store/fnygbg6y3s8qcf0vyv3imrs5i95qidzb-uuidm-0.9.10/lib/ocaml/5.3.0/site-lib/uuidm/uuidm.cmxa /nix/store/ip1abg6mr19aybza0m0a8sw0zj12fb8q-ocaml5.3.0-uunf-17.0.0/lib/ocaml/5.3.0/site-lib/uunf/uunf.cmxa /nix/store/llcjwj6mb4m2cdahvdi1sl41fkjq64k5-ocaml5.3.0-xmlm-1.4.0/lib/ocaml/5.3.0/site-lib/xmlm/xmlm.cmxa lib/seppo_lib.cmxa bin/.seppo_bin.eobjs/native/dune__exe.cmx bin/.seppo_bin.eobjs/native/dune__exe__Res.cmx bin/.seppo_bin.eobjs/native/dune__exe__Cgi.cmx bin/.seppo_bin.eobjs/native/dune__exe__Version.cmx bin/.seppo_bin.eobjs/native/dune__exe__Shell.cmx bin/.seppo_bin.eobjs/native/dune__exe__Seppo_bin.cmx)
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (411/414, 3 left) (jobs: 1)
                                     </pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- acgtk
- cmdstan
- framac
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- seppo
- stog
- why3find

  :white_check_mark: 29 packages built:

- alt-ergo
- alt-ergo.bin
- beluga
- caper
- cerberus
- docfd
- dune-release
- easycrypt
- fstar
- gradescope-submit
- hol_light
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- ocsigen-i18n
- odig
- opam-publish
- patdiff
- reason
- rtop
- sail-riscv
- satyrographos
- slipshow
- soupault
- stanc
- wasm
- why3
- why3.dev

---

Error logs: `aarch64-darwin`

acgtk
<pre>Done: 98% (1397/1413, 16 left) (jobs: 1)

Done: 99% (1402/1413, 11 left) (jobs: 3)

Done: 99% (1403/1413, 10 left) (jobs: 3)

Done: 99% (1404/1413, 9 left) (jobs: 3)

Done: 99% (1406/1413, 7 left) (jobs: 2)

File &quot;src/scripting/dune&quot;, lines 29-32, characters 0-67:
29 | (rule
30 |  (action
31 |   (with-stdout-to doc.mld_part
32 |    (run ./doc.exe))))
Fatal error: exception Out of memory
Done: 99% (1406/1413, 7 left) (jobs: 2)

Done: 99% (1407/1413, 6 left, 1 failed) (jobs: 1)
                                                 </pre>

cmdstan
<pre>In file included from stan/lib/stan_math/stan/math/prim.hpp:11:
In file included from stan/lib/stan_math/stan/math/prim/constraint.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/fun.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/fun/abs.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/core.hpp:4:
In file included from stan/lib/stan_math/stan/math/prim/core/init_threadpool_tbb.hpp:18:
In file included from stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task_arena.h:23:
stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task.h:590:28: error: in-class initializer for static data member is not a constant expression
  590 |     static const kind_type binding_completed = kind_type(bound+1);
      |                            ^                   ~~~~~~~~~~~~~~~~~~
stan/lib/stan_math/lib/tbb_2020.3/include/tbb/task.h:590:48: note: integer value 2 is outside the valid range of values [0, 1] for the enumeration type &#x27;kind_type&#x27;
  590 |     static const kind_type binding_completed = kind_type(bound+1);
      |                                                ^
1 error generated.
make: *** [make/program:30: stan/src/stan/model/model_header.hpp.gch/model_header_21_1.hpp.gch] Error 1
make: *** Waiting for unfinished jobs....
1 error generated.
make: *** [make/command:6: bin/cmdstan/stansummary.o] Error 1
1 error generated.
make: *** [make/program:14: src/cmdstan/main.o] Error 1</pre>

framac
<pre>Done: 99% (15863/15889, 26 left) (jobs: 3)

Done: 99% (15865/15889, 24 left) (jobs: 3)

Done: 99% (15869/15889, 20 left) (jobs: 3)

Done: 99% (15871/15889, 18 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15878/15889, 11 left) (jobs: 2)

Done: 99% (15881/15889, 8 left) (jobs: 1)

Done: 99% (15883/15889, 6 left) (jobs: 1)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/q5r9j4ymmwxwjc5mp8jc87mfhv8d5163-frama-c-31.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>

seppo
<pre>Done: 98% (406/414, 8 left) (jobs: 2)

Done: 98% (407/414, 7 left) (jobs: 1)

Done: 98% (408/414, 6 left) (jobs: 2)

Done: 99% (410/414, 4 left) (jobs: 1)

Done: 99% (411/414, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 30, characters 7-16:
30 |  (name seppo_bin)
            ^^^^^^^^^
(cd _build/default &amp;&amp; /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/bin/ocamlopt.opt -safe-string -cclib -g -o bin/seppo_bin.exe /nix/store/x5ci2zh3brbqikfammnshmf9321gbg2i-ocaml5.3.0-stringext-1.6.0/lib/ocaml/5.3.0/site-lib/stringext/stringext.cmxa /nix/store/4ahwmj5gyrasbfps1zijzvynz9drzf40-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf/bigstringaf.cmxa -I /nix/store/4ahwmj5gyrasbfps1zijzvynz9drzf40-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf /nix/store/6kfi975jwzsj2j2a4nlp5n52jmx5ziqm-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom/angstrom.cmxa /nix/store/sbrx326vgihggxq978siv5md07132jcd-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/uri.cmxa /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/ptime.cmxa /nix/store/qlwvcsvpxi0jpdii2f47m60qkwdvzwxi-ocaml5.3.0-decoders-1.0.0/lib/ocaml/5.3.0/site-lib/decoders/decoders.cmxa /nix/store/i2aw133akazzgsk3p0a1dpz0zd9wjncw-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf/uutf.cmxa /nix/store/3qiqp623sdmb3wfb2m63cr6vhlcv71pp-ocaml5.3.0-jsonm-1.0.2/lib/ocaml/5.3.0/site-lib/jsonm/jsonm.cmxa /nix/store/40mg3m739rvhjpsrwsj471zag1ivp584-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct/cstruct.cmxa -I /nix/store/40mg3m739rvhjpsrwsj471zag1ivp584-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct /nix/store/ymbdnfx5lps58v2bbdn6xcrd2ky1ngdw-ocaml5.3.0-hex-1.5.0/lib/ocaml/5.3.0/site-lib/hex/hex.cmxa /nix/store/ianrw0cqy1iba5p722xyhb3yhxnh136i-ocaml5.3.0-sexplib0-0.17.0/lib/ocaml/5.3.0/site-lib/sexplib0/sexplib0.cmxa /nix/store/fyk8rjw1095h4l71p1f2505sb30brzcq-ocaml5.3.0-ezjsonm-1.3.0/lib/ocaml/5.3.0/site-lib/ezjsonm/ezjsonm.cmxa /nix/store/wxlh61m5j32vzpr5r4ad0di8zyrjiy74-ocaml5.3.0-decoders-ezjsonm-1.0.0/lib/ocaml/5.3.0/site-lib/decoders-ezjsonm/decoders_ezjsonm.cmxa /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/unix/unix.cmxa /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/lwt.cmxa as2_vocab/as2_vocab.cmxa /nix/store/crzypp62ixs02v5h9qfwvmbi1z49ykhy-ocaml5.3.0-fmt-0.11.0/lib/ocaml/5.3.0/site-lib/fmt/fmt.cmxa /nix/store/v1pwqq7m9vv8c1gmydsga1n5qaf85r62-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/logs.cmxa /nix/store/v1pwqq7m9vv8c1gmydsga1n5qaf85r62-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/lwt/logs_lwt.cmxa /nix/store/jy36ddfhj7454pkgjg63riwv9faqm06v-ocaml5.3.0-macaddr-5.6.1/lib/ocaml/5.3.0/site-lib/macaddr/macaddr.cmxa /nix/store/r3l3hji1lmsl4xrj39jzrxgfd0vx8njq-ocaml5.3.0-domain-name-0.4.1/lib/ocaml/5.3.0/site-lib/domain-name/domain_name.cmxa /nix/store/2z2zlgfv13d5gxypm434r9asqcdnhbpf-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/ipaddr.cmxa /nix/store/xpiq1frychhycf4lnd1z2g31h72xjyim-ocaml5.3.0-ppx_sexp_conv-0.17.1/lib/ocaml/5.3.0/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/n0vlycfmn2lkyn20rwlk2yixbhyd14ai-ocaml5.3.0-ipaddr-sexp-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr-sexp/ipaddr_sexp.cmxa /nix/store/4rcpv67pdsa20wavb95cdydvhs6kgdgh-ocaml5.3.0-astring-0.8.5/lib/ocaml/5.3.0/site-lib/astring/astring.cmxa /nix/store/62n5lk3zkgss8kxi20k4yca4vdklvr36-ocaml5.3.0-conduit-8.0.0/lib/ocaml/5.3.0/site-lib/conduit/conduit.cmxa /nix/store/gkgi1asy4va18pivyi9z4x53vm3b2pmf-ocaml5.3.0-conduit-lwt-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt/conduit_lwt.cmxa /nix/store/87742hdvxpnblqz3q82rqylhr1m7pgys-ocaml5.3.0-magic-mime-1.3.1/lib/ocaml/5.3.0/site-lib/magic-mime/magic_mime_library.cmxa /nix/store/v4rc7sbpygc5szciiinz8c8709m8c0s6-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/ocplib_endian.cmxa /nix/store/v4rc7sbpygc5szciiinz8c8709m8c0s6-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring/ocplib_endian_bigstring.cmxa /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/threads/threads.cmxa /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix/lwt_unix.cmxa -I /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix /nix/store/sbrx326vgihggxq978siv5md07132jcd-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/services/uri_services.cmxa /nix/store/2z2zlgfv13d5gxypm434r9asqcdnhbpf-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/unix/ipaddr_unix.cmxa /nix/store/i16q6m6zrcj20vrmmwj104hk1sdf8x8r-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl/ssl.cmxa -I /nix/store/i16q6m6zrcj20vrmmwj104hk1sdf8x8r-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl /nix/store/n81dqn5xv74w89xyz0bfvahyrlwlh9v5-ocaml5.3.0-lwt_ssl-1.2.0/lib/ocaml/5.3.0/site-lib/lwt_ssl/lwt_ssl.cmxa /nix/store/disaij1syihfasdn29q6mnm0gz1mx1qs-ocaml5.3.0-conduit-lwt-unix-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt-unix/conduit_lwt_unix.cmxa /nix/store/h89j900ynnxkv60z8ncwil5c6sl2rjbz-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re/re.cmxa /nix/store/aiz8y473m9k0pmwh6a8sax1ij01d5xk4-ocaml5.3.0-uri-sexp-4.4.0/lib/ocaml/5.3.0/site-lib/uri-sexp/uri_sexp.cmxa /nix/store/ipcsyqlafp1l90966rm98khsfhb2c3qj-ocaml5.3.0-base64-3.5.1/lib/ocaml/5.3.0/site-lib/base64/base64.cmxa /nix/store/gvz5k5clniwrq964ayaac7anc62hqbl7-ocaml5.3.0-cohttp-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp/cohttp.cmxa /nix/store/1cfp0d7kalbdy0svnij22bzki8ri9i6x-ocaml5.3.0-cohttp-lwt-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt/cohttp_lwt.cmxa /nix/store/v1pwqq7m9vv8c1gmydsga1n5qaf85r62-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/fmt/logs_fmt.cmxa /nix/store/iwy6yq54k146kbp02rx45dscizqbpak1-ocaml5.3.0-cohttp-lwt-unix-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxa /nix/store/z13nn8fr5zi7zx3s1p8sbih8y0dycfq6-ocaml5.3.0-csexp-1.5.2/lib/ocaml/5.3.0/site-lib/csexp/csexp.cmxa /nix/store/nv3shxbbbjfcq22fc1si47xlb5mzdap9-ocaml5.3.0-markup-1.0.3/lib/ocaml/5.3.0/site-lib/markup/markup.cmxa /nix/store/lxw0xd2piqaa1v5mi7g59h02a8snkxwl-ocaml5.3.0-camlp-streams-5.0.1/lib/ocaml/5.3.0/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/rc967ir4zz5mzx6jyc2rki1hfbcaw3ra-ocaml5.3.0-lambdasoup-1.1.1/lib/ocaml/5.3.0/site-lib/lambdasoup/soup.cmxa /nix/store/lkywxv8jip9ab6qrs32gy6gcwqz9bmsa-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint/optint.cmxa /nix/store/16cw73h1a80gmf5mvnfjvma6zwsnar92-ocaml5.3.0-mcdb-0-unstable-2025-06-03/lib/ocaml/5.3.0/site-lib/mcdb/mcdb.cmxa /nix/store/yyxm7yi3dgv9za7nyyv8kyn629dm9x7i-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf/eqaf.cmxa /nix/store/lj92xar5f9drhq18f8jczp6bfdbyg0yq-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto/mirage_crypto.cmxa -I /nix/store/lj92xar5f9drhq18f8jczp6bfdbyg0yq-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto /nix/store/q38rzq1sjkq7l716bygccqin8lpmjkj7-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c/digestif_c.cmxa -I /nix/store/q38rzq1sjkq7l716bygccqin8lpmjkj7-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c /nix/store/4xdndv54hsmlr0bw9q7q5dr5f4ja2z1y-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/mirage_crypto_rng.cmxa /nix/store/4xdndv54hsmlr0bw9q7q5dr5f4ja2z1y-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix/mirage_crypto_rng_unix.cmxa -I /nix/store/4xdndv54hsmlr0bw9q7q5dr5f4ja2z1y-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock/ptime_clock.cmxa -I /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock -I /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock /nix/store/8y6b7bfpizi0xd2jss0j49ppbhwbgxdh-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass/safepass.cmxa -I /nix/store/8y6b7bfpizi0xd2jss0j49ppbhwbgxdh-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/str/str.cmxa /nix/store/80yyr83aj6bvammrjrz4afaw7qzglr6h-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full/timedesc_tzdb_full.cmxa /nix/store/1mbqvk2i4bisv3q7i6wfrksgrwsdg45q-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc/timedesc_tzlocal_unix_or_utc.cmxa /nix/store/324d1r0kv7f1rmlgfch3q017qxijls4q-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc/timedesc.cmxa /nix/store/7fy3d0aj2b9a1q4jpmk7cz0i63kj45qm-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/hkdf/hkdf.cmxa /nix/store/ibgw4grsrv2b35iyjsi83fxab5n20isl-ocaml5.3.0-ohex-0.2.0/lib/ocaml/5.3.0/site-lib/ohex/ohex.cmxa /nix/store/h0s6ki7n2zxrg0666gz8dakw3rclwa9j-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith/zarith.cmxa -I /nix/store/h0s6ki7n2zxrg0666gz8dakw3rclwa9j-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith /nix/store/afh7mvn3in24mqihjd7m8h8mc6xvz3iq-ocaml5.3.0-mirage-crypto-pk-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-pk/mirage_crypto_pk.cmxa /nix/store/5dq7nhv999f0gmicfkfzvq0ngnx945s0-ocaml5.3.0-asn1-combinators-0.3.2/lib/ocaml/5.3.0/site-lib/asn1-combinators/asn1_combinators.cmxa /nix/store/hxv3bw90w09d7pf7l4i22nlppd0m8ka0-ocaml5.3.0-gmap-0.3.0/lib/ocaml/5.3.0/site-lib/gmap/gmap.cmxa /nix/store/fvlnbnyzi0nxhm3rh292s3gyrbqlz7kq-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec/mirage_crypto_ec.cmxa -I /nix/store/fvlnbnyzi0nxhm3rh292s3gyrbqlz7kq-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec /nix/store/7fy3d0aj2b9a1q4jpmk7cz0i63kj45qm-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/pbkdf/pbkdf.cmxa /nix/store/phrqa9nbq8x3f8g7d9d1k0k30bj9z3i4-ocaml5.3.0-x509-1.0.6/lib/ocaml/5.3.0/site-lib/x509/x509.cmxa /nix/store/lbmisvcsjp1ha1f358a110vv008vhdw5-ocaml5.3.0-tls-2.0.2/lib/ocaml/5.3.0/site-lib/tls/tls.cmxa /nix/store/0b2kp9j3gjmgq9pzbwrx1vn7ilv8rqrp-ocaml5.3.0-tls-lwt-2.0.2/lib/ocaml/5.3.0/site-lib/tls-lwt/tls_lwt.cmxa /nix/store/ib6m5qz3sjfjxd6061dqva8ngx3bzhz5-ocaml5.3.0-result-1.5/lib/ocaml/5.3.0/site-lib/result/result.cmxa /nix/store/syw29a52d1rqw0vj3ni0jp8hv3is7asc-ocaml5.3.0-tyre-0.5/lib/ocaml/5.3.0/site-lib/tyre/tyre.cmxa /nix/store/f173wkqhx55k22yrzsrrlz32kmljbfaq-ocaml5.3.0-uucp-17.0.0/lib/ocaml/5.3.0/site-lib/uucp/uucp.cmxa /nix/store/v70ikj032yp4nv6ifdbgwwf9cy7z1n3x-uuidm-0.9.10/lib/ocaml/5.3.0/site-lib/uuidm/uuidm.cmxa /nix/store/xzxfg2hfqjhmvz6xml5zh93kr1dmpyjv-ocaml5.3.0-uunf-17.0.0/lib/ocaml/5.3.0/site-lib/uunf/uunf.cmxa /nix/store/lvr27wvfrzn9zmjl6q1kn5nfvhyqaz3l-ocaml5.3.0-xmlm-1.4.0/lib/ocaml/5.3.0/site-lib/xmlm/xmlm.cmxa lib/seppo_lib.cmxa bin/.seppo_bin.eobjs/native/dune__exe.cmx bin/.seppo_bin.eobjs/native/dune__exe__Res.cmx bin/.seppo_bin.eobjs/native/dune__exe__Cgi.cmx bin/.seppo_bin.eobjs/native/dune__exe__Version.cmx bin/.seppo_bin.eobjs/native/dune__exe__Shell.cmx bin/.seppo_bin.eobjs/native/dune__exe__Seppo_bin.cmx)
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (411/414, 3 left) (jobs: 1)
                                     </pre>

stog
<pre>Done: 98% (824/836, 12 left) (jobs: 3)

Done: 98% (825/836, 11 left) (jobs: 3)

Done: 98% (827/836, 9 left) (jobs: 3)

Done: 99% (829/836, 7 left) (jobs: 3)

Done: 99% (831/836, 5 left) (jobs: 2)

Done: 99% (833/836, 3 left) (jobs: 1)

Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation</pre>

why3find
<pre>Done: 98% (631/640, 9 left) (jobs: 2)

Done: 98% (632/640, 8 left) (jobs: 1)

Done: 98% (633/640, 7 left) (jobs: 1)

Done: 99% (634/640, 6 left) (jobs: 2)

Done: 99% (636/640, 4 left) (jobs: 1)

Done: 99% (637/640, 3 left) (jobs: 1)

Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation</pre>
