From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tls-eio: 2.0.1 -> 2.0.2
Date: Sat, 20 Sep 2025 17:31:59 +0000
Message-ID: <435892.c3315128972@nixpkgs.nixlore.dev>
In-Reply-To: <435892@nixpkgs.nixlore.dev>
References: <435892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435892#issuecomment-3315128972
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435892`
Commit: [`abb5c4631098eca5c9ac01f7a2ddb573348d35b5`](https://github.com/NixOS/nixpkgs/commit/abb5c4631098eca5c9ac01f7a2ddb573348d35b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abb5c4631098eca5c9ac01f7a2ddb573348d35b5..pull/435892/head))
Merge: [`e4f5d7d6d40332f61ee413f1dd5f5e363eb6eada`](https://github.com/NixOS/nixpkgs/commit/e4f5d7d6d40332f61ee413f1dd5f5e363eb6eada)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17882742597

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jackline
- seppo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jackline
- seppo

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- jackline
- seppo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- seppo

  :white_check_mark: 1 package built:

- jackline

---

Error logs: `aarch64-darwin`

seppo
<pre>Done: 98% (406/414, 8 left) (jobs: 2)

Done: 98% (407/414, 7 left) (jobs: 1)

Done: 98% (408/414, 6 left) (jobs: 2)

Done: 99% (410/414, 4 left) (jobs: 1)

Done: 99% (411/414, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 30, characters 7-16:
30 |  (name seppo_bin)
            ^^^^^^^^^
(cd _build/default &amp;&amp; /nix/store/naz1pw0w8ipg10svng4i9xdl4h6330qs-ocaml-5.3.0/bin/ocamlopt.opt -safe-string -cclib -g -o bin/seppo_bin.exe /nix/store/n23xckqw4rp88p0z1hwp0ndlp7jzd2zx-ocaml5.3.0-stringext-1.6.0/lib/ocaml/5.3.0/site-lib/stringext/stringext.cmxa /nix/store/c0dkjqw4r1i38vrxsj70mkisdsabk3r0-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf/bigstringaf.cmxa -I /nix/store/c0dkjqw4r1i38vrxsj70mkisdsabk3r0-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf /nix/store/r3d97naxzcfpnhzivkd159la84sfhb9s-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom/angstrom.cmxa /nix/store/fz8xy4jkhh0wp3akm7hy9z3m611ijjdw-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/uri.cmxa /nix/store/l2adwpz23k7bs4i91yjj79k1h759jqmp-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/ptime.cmxa /nix/store/ji914pl10nc7l2yfjrd4vsl11q7xhcra-ocaml5.3.0-decoders-1.0.0/lib/ocaml/5.3.0/site-lib/decoders/decoders.cmxa /nix/store/m5jmwfpd3c9g9c8kka9p6rx5p21cmw90-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf/uutf.cmxa /nix/store/bzv6xbg1j19amw1l3bm4sjs09ia9vzm7-ocaml5.3.0-jsonm-1.0.2/lib/ocaml/5.3.0/site-lib/jsonm/jsonm.cmxa /nix/store/z97bi4a4ks84wnq98vj9gxxgh3da6yry-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct/cstruct.cmxa -I /nix/store/z97bi4a4ks84wnq98vj9gxxgh3da6yry-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct /nix/store/bw9zv6i4jh49x33knhbkcav7cmhxx7x4-ocaml5.3.0-hex-1.5.0/lib/ocaml/5.3.0/site-lib/hex/hex.cmxa /nix/store/12kiiylvkq55ibi6rysngz5ppm6ydvla-ocaml5.3.0-sexplib0-0.17.0/lib/ocaml/5.3.0/site-lib/sexplib0/sexplib0.cmxa /nix/store/3cyly63rfqcymf70vpz1kci12pk8436n-ocaml5.3.0-ezjsonm-1.3.0/lib/ocaml/5.3.0/site-lib/ezjsonm/ezjsonm.cmxa /nix/store/30n7z5027kysfm30cgmla8wq2qz4xff7-ocaml5.3.0-decoders-ezjsonm-1.0.0/lib/ocaml/5.3.0/site-lib/decoders-ezjsonm/decoders_ezjsonm.cmxa /nix/store/naz1pw0w8ipg10svng4i9xdl4h6330qs-ocaml-5.3.0/lib/ocaml/unix/unix.cmxa /nix/store/jvr74fx9jiqm5yjl8q92xgknqb5hfg96-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/lwt.cmxa as2_vocab/as2_vocab.cmxa /nix/store/6pdalggamijxzcxwwk9j2jwi9r395xss-ocaml5.3.0-fmt-0.11.0/lib/ocaml/5.3.0/site-lib/fmt/fmt.cmxa /nix/store/qf8mycpk1rfl7nv54vq1yia69rgik109-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/logs.cmxa /nix/store/qf8mycpk1rfl7nv54vq1yia69rgik109-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/lwt/logs_lwt.cmxa /nix/store/4vgq4c270fvgc1nr2i37n7a0z4kb7yiq-ocaml5.3.0-macaddr-5.6.1/lib/ocaml/5.3.0/site-lib/macaddr/macaddr.cmxa /nix/store/pkgm9dm4rf4d7qxii1r0mbc9h2hl36xc-ocaml5.3.0-domain-name-0.4.1/lib/ocaml/5.3.0/site-lib/domain-name/domain_name.cmxa /nix/store/x28lpfrg51mdbkcd4rlam6z1g0lwixmp-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/ipaddr.cmxa /nix/store/fc7wwsc7z161fg9iis1xw0mw8rsq3ai1-ocaml5.3.0-ppx_sexp_conv-0.17.1/lib/ocaml/5.3.0/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/2578k3x86xi28jlq61kz6mwwr26jd86k-ocaml5.3.0-ipaddr-sexp-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr-sexp/ipaddr_sexp.cmxa /nix/store/bp602gsy8ax2dill3dywpd1iqgfvm114-ocaml5.3.0-astring-0.8.5/lib/ocaml/5.3.0/site-lib/astring/astring.cmxa /nix/store/i0jnmal61n8filypbdrk4rkbx7wngk4i-ocaml5.3.0-conduit-8.0.0/lib/ocaml/5.3.0/site-lib/conduit/conduit.cmxa /nix/store/0zcszcpycjjzg40s4d5jyhq7sn185lwh-ocaml5.3.0-conduit-lwt-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt/conduit_lwt.cmxa /nix/store/cvqgg1zqvg8rbvprja0xy6naq6168l1n-ocaml5.3.0-magic-mime-1.3.1/lib/ocaml/5.3.0/site-lib/magic-mime/magic_mime_library.cmxa /nix/store/fi0a67cc161mzj2hyirxv8f99ii1i1r3-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/ocplib_endian.cmxa /nix/store/fi0a67cc161mzj2hyirxv8f99ii1i1r3-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring/ocplib_endian_bigstring.cmxa /nix/store/naz1pw0w8ipg10svng4i9xdl4h6330qs-ocaml-5.3.0/lib/ocaml/threads/threads.cmxa /nix/store/jvr74fx9jiqm5yjl8q92xgknqb5hfg96-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix/lwt_unix.cmxa -I /nix/store/jvr74fx9jiqm5yjl8q92xgknqb5hfg96-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix /nix/store/fz8xy4jkhh0wp3akm7hy9z3m611ijjdw-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/services/uri_services.cmxa /nix/store/x28lpfrg51mdbkcd4rlam6z1g0lwixmp-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/unix/ipaddr_unix.cmxa /nix/store/w68w214f67cf43y4p4m7w07m3wsm4sgx-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl/ssl.cmxa -I /nix/store/w68w214f67cf43y4p4m7w07m3wsm4sgx-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl /nix/store/q5f7mbhf992ka4l9mj4biypknaz9hpv6-ocaml5.3.0-lwt_ssl-1.2.0/lib/ocaml/5.3.0/site-lib/lwt_ssl/lwt_ssl.cmxa /nix/store/q71hrjjrhcxml020j5vnl6hnzyxzfy74-ocaml5.3.0-conduit-lwt-unix-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt-unix/conduit_lwt_unix.cmxa /nix/store/10a7fb1q623hz50g7b3ndgsnn6cvq0jk-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re/re.cmxa /nix/store/q1w0v711nz9frhkbzb0a2sk0xjydich6-ocaml5.3.0-uri-sexp-4.4.0/lib/ocaml/5.3.0/site-lib/uri-sexp/uri_sexp.cmxa /nix/store/b9w91s0mmfmwxl8x088gydi0blzx4zni-ocaml5.3.0-base64-3.5.1/lib/ocaml/5.3.0/site-lib/base64/base64.cmxa /nix/store/7wm2g7nc388k7vpwpnl8c8nxwzpial4a-ocaml5.3.0-cohttp-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp/cohttp.cmxa /nix/store/d8ycnnsk4f7nhnksxv7ihgmjmvq5gmm9-ocaml5.3.0-cohttp-lwt-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt/cohttp_lwt.cmxa /nix/store/qf8mycpk1rfl7nv54vq1yia69rgik109-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/fmt/logs_fmt.cmxa /nix/store/5gmvlp4vm32872j5gbk9bswy25kq94yr-ocaml5.3.0-cohttp-lwt-unix-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxa /nix/store/c142vwrbamqrmrkjnj0mswizd3arcd5d-ocaml5.3.0-csexp-1.5.2/lib/ocaml/5.3.0/site-lib/csexp/csexp.cmxa /nix/store/jpq2r2i88xcgw512pj6snx672ci4sgip-ocaml5.3.0-markup-1.0.3/lib/ocaml/5.3.0/site-lib/markup/markup.cmxa /nix/store/p1jr389a3zkhwdq00ibqgyijjcg7dbav-ocaml5.3.0-camlp-streams-5.0.1/lib/ocaml/5.3.0/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/9wc2iqxaka5n7vfzb93rymvmsk9zklmq-ocaml5.3.0-lambdasoup-1.1.1/lib/ocaml/5.3.0/site-lib/lambdasoup/soup.cmxa /nix/store/6hgwwfwhhvxq14x0m9l1jxcjbvcf92ib-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint/optint.cmxa /nix/store/4k7607qc0z8b7r1i619s875n9fiya99a-ocaml5.3.0-mcdb-0-unstable-2025-06-03/lib/ocaml/5.3.0/site-lib/mcdb/mcdb.cmxa /nix/store/v39s83pq1kjfi790689cs7bcc80aqlag-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf/eqaf.cmxa /nix/store/14i1dy36wksy2z5czlafsqm4580pg6bh-ocaml5.3.0-mirage-crypto-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto/mirage_crypto.cmxa -I /nix/store/14i1dy36wksy2z5czlafsqm4580pg6bh-ocaml5.3.0-mirage-crypto-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto /nix/store/k0kkspk3nlaigrcqb4mv642bbiv493ay-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c/digestif_c.cmxa -I /nix/store/k0kkspk3nlaigrcqb4mv642bbiv493ay-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c /nix/store/0s9y9x093wcdx04c3ac1h9db4kfzar6q-ocaml5.3.0-mirage-crypto-rng-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/mirage_crypto_rng.cmxa /nix/store/0s9y9x093wcdx04c3ac1h9db4kfzar6q-ocaml5.3.0-mirage-crypto-rng-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix/mirage_crypto_rng_unix.cmxa -I /nix/store/0s9y9x093wcdx04c3ac1h9db4kfzar6q-ocaml5.3.0-mirage-crypto-rng-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix /nix/store/l2adwpz23k7bs4i91yjj79k1h759jqmp-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock/ptime_clock.cmxa -I /nix/store/l2adwpz23k7bs4i91yjj79k1h759jqmp-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock -I /nix/store/l2adwpz23k7bs4i91yjj79k1h759jqmp-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock /nix/store/hwpw9a2bqcpzz06vw4kh7nnljaijdszx-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass/safepass.cmxa -I /nix/store/hwpw9a2bqcpzz06vw4kh7nnljaijdszx-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass /nix/store/naz1pw0w8ipg10svng4i9xdl4h6330qs-ocaml-5.3.0/lib/ocaml/str/str.cmxa /nix/store/lp10n6ql2as69d4s5aik84fkyjrqhakj-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full/timedesc_tzdb_full.cmxa /nix/store/54qlxbcxgj517xla6yf86sgkr4fm27jz-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc/timedesc_tzlocal_unix_or_utc.cmxa /nix/store/iama7hh8phk20wcrwd7xkbr4nads5j2s-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc/timedesc.cmxa /nix/store/cpmawxyyds6n7iya1h9riaqa63mxmhg3-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/hkdf/hkdf.cmxa /nix/store/gg4l0slhn3yzrv0p0b2nq7yjfjjrrq87-ocaml5.3.0-ohex-0.2.0/lib/ocaml/5.3.0/site-lib/ohex/ohex.cmxa /nix/store/r97y5yjfc4xbqdfab4a3f6ljydhdg5i2-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith/zarith.cmxa -I /nix/store/r97y5yjfc4xbqdfab4a3f6ljydhdg5i2-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith /nix/store/kxj6yri55a55j9wzy198c0nhyxmwx0sw-ocaml5.3.0-mirage-crypto-pk-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-pk/mirage_crypto_pk.cmxa /nix/store/3rvb4i5psw232c39sxipf6g15ywz91wj-ocaml5.3.0-asn1-combinators-0.3.2/lib/ocaml/5.3.0/site-lib/asn1-combinators/asn1_combinators.cmxa /nix/store/idkiw4lqay4a92axf9b4izd06kjyqff4-ocaml5.3.0-gmap-0.3.0/lib/ocaml/5.3.0/site-lib/gmap/gmap.cmxa /nix/store/7qdzyv6zbcbyfihbnm19nwl5g22dwgrz-ocaml5.3.0-mirage-crypto-ec-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec/mirage_crypto_ec.cmxa -I /nix/store/7qdzyv6zbcbyfihbnm19nwl5g22dwgrz-ocaml5.3.0-mirage-crypto-ec-2.0.1/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec /nix/store/cpmawxyyds6n7iya1h9riaqa63mxmhg3-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/pbkdf/pbkdf.cmxa /nix/store/cv0l2610xi9y1781yj55p0mqp190y5p1-ocaml5.3.0-x509-1.0.6/lib/ocaml/5.3.0/site-lib/x509/x509.cmxa /nix/store/z9qlpis2gyg8ifiy60fj33nng7ry5rj5-ocaml5.3.0-tls-2.0.2/lib/ocaml/5.3.0/site-lib/tls/tls.cmxa /nix/store/v5y1x96n8wpnv37xhgbnbf1khq1lv632-ocaml5.3.0-tls-lwt-2.0.2/lib/ocaml/5.3.0/site-lib/tls-lwt/tls_lwt.cmxa /nix/store/v4bh44r0az910mnq04b6v0p6j4ki0lcd-ocaml5.3.0-result-1.5/lib/ocaml/5.3.0/site-lib/result/result.cmxa /nix/store/r01d37kw2arzrwmmjwbl5kl4p8q42ig3-ocaml5.3.0-tyre-0.5/lib/ocaml/5.3.0/site-lib/tyre/tyre.cmxa /nix/store/95q11ks282cmi3y57cmf2235iv3nvdm5-ocaml5.3.0-uucp-17.0.0/lib/ocaml/5.3.0/site-lib/uucp/uucp.cmxa /nix/store/0d60bc3gr0lq0jm4hpz7lbykfpjhh3v8-uuidm-0.9.10/lib/ocaml/5.3.0/site-lib/uuidm/uuidm.cmxa /nix/store/axypny85c176bm6zg004flffz42wn766-ocaml5.3.0-uunf-17.0.0/lib/ocaml/5.3.0/site-lib/uunf/uunf.cmxa /nix/store/ziz3rk670zmhalp4ihffyahasczzc96c-ocaml5.3.0-xmlm-1.4.0/lib/ocaml/5.3.0/site-lib/xmlm/xmlm.cmxa lib/seppo_lib.cmxa bin/.seppo_bin.eobjs/native/dune__exe.cmx bin/.seppo_bin.eobjs/native/dune__exe__Res.cmx bin/.seppo_bin.eobjs/native/dune__exe__Cgi.cmx bin/.seppo_bin.eobjs/native/dune__exe__Version.cmx bin/.seppo_bin.eobjs/native/dune__exe__Shell.cmx bin/.seppo_bin.eobjs/native/dune__exe__Seppo_bin.cmx)
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (411/414, 3 left) (jobs: 1)
                                     </pre>
