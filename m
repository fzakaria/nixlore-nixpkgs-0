From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.domain-name: 0.4.1 -> 0.5.0
Date: Fri, 24 Oct 2025 12:12:21 +0000
Message-ID: <455216.c3442813032@nixpkgs.nixlore.dev>
In-Reply-To: <455216@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216#issuecomment-3442813032
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455216`
Commit: `94842ece8fef7ffc828faa5ebafffed113f25ed0`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- comby
- ocamlPackages.bonsai
- ocamlPackages.dream-html
- ocamlPackages.minttea
- ocamlPackages.riot

  :x: 5 packages failed to build:

- ocamlPackages.http-mirage-client
- ocamlPackages.letsencrypt-mirage
- ocamlPackages.magic-trace
- ocamlPackages.tls-eio
- seppo

  :white_check_mark: 100 packages built:

- gradescope-submit
- jackline
- nixpkgs-manual
- ocamlPackages.arp
- ocamlPackages.async_rpc_websocket
- ocamlPackages.awa
- ocamlPackages.awa-mirage
- ocamlPackages.ca-certs
- ocamlPackages.ca-certs-nss
- ocamlPackages.caqti
- ocamlPackages.caqti-async
- ocamlPackages.caqti-driver-mariadb
- ocamlPackages.caqti-driver-postgresql
- ocamlPackages.caqti-driver-sqlite3
- ocamlPackages.caqti-dynload
- ocamlPackages.caqti-eio
- ocamlPackages.caqti-lwt
- ocamlPackages.caqti-type-calendar
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp_async_websocket
- ocamlPackages.cohttp_static_handler
- ocamlPackages.colombe
- ocamlPackages.conduit
- ocamlPackages.conduit-async
- ocamlPackages.conduit-lwt
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.conduit-mirage
- ocamlPackages.dns
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client
- ocamlPackages.dns-client-lwt
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.dns-tsig
- ocamlPackages.dnssec
- ocamlPackages.domain-name
- ocamlPackages.dream
- ocamlPackages.emile
- ocamlPackages.git
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.github-unix
- ocamlPackages.gitlab-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.graphql-cohttp
- ocamlPackages.happy-eyeballs
- ocamlPackages.happy-eyeballs-lwt
- ocamlPackages.happy-eyeballs-mirage
- ocamlPackages.ipaddr
- ocamlPackages.ipaddr-cstruct
- ocamlPackages.ipaddr-sexp
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.jose
- ocamlPackages.lambdapi
- ocamlPackages.letsencrypt
- ocamlPackages.letsencrypt-app
- ocamlPackages.letsencrypt-dns
- ocamlPackages.letters
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage
- ocamlPackages.mirage-bootvar-xen
- ocamlPackages.mirage-crypto-rng-mirage
- ocamlPackages.mirage-nat
- ocamlPackages.mirage-net-xen
- ocamlPackages.mirage-protocols
- ocamlPackages.mirage-runtime
- ocamlPackages.mirage-unix
- ocamlPackages.mirage-vnetif
- ocamlPackages.mirage-xen
- ocamlPackages.mirage.dev
- ocamlPackages.mrmime
- ocamlPackages.netchannel
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.oidc
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.piaf
- ocamlPackages.plotkicadsch
- ocamlPackages.sendmail
- ocamlPackages.tcpip
- ocamlPackages.telegraml
- ocamlPackages.tls
- ocamlPackages.tls-async
- ocamlPackages.tls-lwt
- ocamlPackages.tls-mirage
- ocamlPackages.tuntap
- ocamlPackages.x509
- opam-publish
- slipshow

---

Error logs: `aarch64-darwin`

ocamlPackages.http-mirage-client
<pre>┌──────────────────────────────────────────────────────────────────────────────┐
│ [FAIL]        http/1.1          0   Simple Hello World! (GET).               │
└──────────────────────────────────────────────────────────────────────────────┘
[INFO][tcpip-stack-socket]: Dual IPv4 and IPv6 socket stack: connect
[exception] Unix.Unix_error(Unix.EPERM, &quot;bind&quot;, &quot;&quot;)
            Raised by primitive operation at Tcpv4v6_socket.listen.(fun) in file &quot;src/stack-unix/tcpv4v6_socket.ml&quot;, line 161, characters 6-50
            Called from Stdlib__List.iter in file &quot;list.ml&quot;, line 112, characters 12-15
            Called from Paf_mirage.Make.init in file &quot;lib/paf_mirage.ml&quot;, line 232, characters 4-37
            Called from Dune__exe__Test.server in file &quot;test/test.ml&quot;, line 107, characters 23-51
            Called from Dune__exe__Test.test01.(fun) in file &quot;test/test.ml&quot;, line 159, characters 4-80
            Called from Alcotest_lwt.run_test.(fun) in file &quot;src/alcotest-lwt/alcotest_lwt.ml&quot;, line 24, characters 47-57
            Called from Lwt.Sequential_composition.try_bind in file &quot;src/core/lwt.ml&quot;, line 2137, characters 10-14

Logs saved to `/nix/var/nix/builds/nix-3249-273654803/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client/http-1.1.000.output&#x27;.
 ──────────────────────────────────────────────────────────────────────────────

Full test results in `/nix/var/nix/builds/nix-3249-273654803/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client&#x27;.
2 failures! in 0.001s. 2 tests run.
Done: 92% (13/14, 1 left) (jobs: 1)
                                   </pre>

ocamlPackages.magic-trace
<pre>Done: 93% (827/888, 61 left, 5 failed) (jobs: 4)

Done: 93% (829/888, 59 left, 5 failed) (jobs: 4)

Done: 93% (831/888, 57 left, 5 failed) (jobs: 5)

Done: 94% (835/888, 53 left, 5 failed) (jobs: 4)

Done: 94% (837/888, 51 left, 5 failed) (jobs: 3)

Done: 94% (839/888, 49 left, 5 failed) (jobs: 2)

Done: 94% (841/888, 47 left, 5 failed) (jobs: 1)

Done: 94% (843/888, 45 left, 5 failed) (jobs: 3)

Done: 95% (845/888, 43 left, 5 failed) (jobs: 4)

Done: 95% (847/888, 41 left, 5 failed) (jobs: 3)
                                                </pre>

ocamlPackages.tls-eio
<pre>Done: 83% (77/92, 15 left) (jobs: 6)

Done: 92% (85/92, 7 left) (jobs: 3)

Done: 93% (86/92, 6 left) (jobs: 3)

Done: 95% (88/92, 4 left) (jobs: 2)

Done: 96% (89/92, 3 left) (jobs: 2)

Done: 96% (90/93, 3 left) (jobs: 2)

Done: 97% (91/93, 2 left) (jobs: 2)

(cd _build/default/eio/tests &amp;&amp; ./fuzz.exe --repeat 200)
random ops: PASS

Done: 97% (91/93, 2 left) (jobs: 2)

Done: 98% (92/93, 1 left) (jobs: 1)</pre>

seppo
<pre>Done: 98% (406/414, 8 left) (jobs: 2)

Done: 98% (407/414, 7 left) (jobs: 1)

Done: 98% (408/414, 6 left) (jobs: 2)

Done: 99% (410/414, 4 left) (jobs: 1)

Done: 99% (411/414, 3 left) (jobs: 1)

File &quot;bin/dune&quot;, line 30, characters 7-16:
30 |  (name seppo_bin)
            ^^^^^^^^^
(cd _build/default &amp;&amp; /nix/store/4908bkwzqrcm7klzilq4bkrz21wkjhap-ocaml-5.3.0/bin/ocamlopt.opt -safe-string -cclib -g -o bin/seppo_bin.exe /nix/store/mn26gdcz0z8191pafmxkwxdr9fc9dlnn-ocaml5.3.0-stringext-1.6.0/lib/ocaml/5.3.0/site-lib/stringext/stringext.cmxa /nix/store/mpbvsrw068y6yrsxz6mb38vp5yr1ir8b-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf/bigstringaf.cmxa -I /nix/store/mpbvsrw068y6yrsxz6mb38vp5yr1ir8b-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf /nix/store/kapf1grivwl9amfkg9ycdr5whza995fv-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom/angstrom.cmxa /nix/store/spywl9gacqhgx5z4w59zvxylsfdifg3g-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/uri.cmxa /nix/store/b9qs2ki5ijlqcn8qhf67kl86cmcxfx90-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/ptime.cmxa /nix/store/k3y90dja41a0k7w05cxwxjgnp8g1np7k-ocaml5.3.0-decoders-1.0.0/lib/ocaml/5.3.0/site-lib/decoders/decoders.cmxa /nix/store/3mlgbk3izr624qv9f9rbpc02c4css1bj-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf/uutf.cmxa /nix/store/nrww4vngwimlz44lgpmi53mrd8a1iyrq-ocaml5.3.0-jsonm-1.0.2/lib/ocaml/5.3.0/site-lib/jsonm/jsonm.cmxa /nix/store/q7h9jnirjsikqdfla0fqbcja0sl966iq-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct/cstruct.cmxa -I /nix/store/q7h9jnirjsikqdfla0fqbcja0sl966iq-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct /nix/store/6xnhg3pm0cy8r5ywrsvsvsw89yv0yg2s-ocaml5.3.0-hex-1.5.0/lib/ocaml/5.3.0/site-lib/hex/hex.cmxa /nix/store/pq6ymc2bwc8yi5vpyarnncbx0plkc499-ocaml5.3.0-sexplib0-0.17.0/lib/ocaml/5.3.0/site-lib/sexplib0/sexplib0.cmxa /nix/store/zgw9d1k13zp28pd87rnjqi3xkr62x220-ocaml5.3.0-ezjsonm-1.3.0/lib/ocaml/5.3.0/site-lib/ezjsonm/ezjsonm.cmxa /nix/store/v0bb9vzvcpmvnpgs4zm1f6b8zhsrh263-ocaml5.3.0-decoders-ezjsonm-1.0.0/lib/ocaml/5.3.0/site-lib/decoders-ezjsonm/decoders_ezjsonm.cmxa /nix/store/4908bkwzqrcm7klzilq4bkrz21wkjhap-ocaml-5.3.0/lib/ocaml/unix/unix.cmxa /nix/store/g6xz5kjcl3jgdk0qj51041vw1lav59pa-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/lwt.cmxa as2_vocab/as2_vocab.cmxa /nix/store/q9dmbcbj61mqnzjqjjaannjgq9id4vl4-ocaml5.3.0-fmt-0.11.0/lib/ocaml/5.3.0/site-lib/fmt/fmt.cmxa /nix/store/rpnsmp7ljjmgxx7533qdcr70jiw5f1yv-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/logs.cmxa /nix/store/rpnsmp7ljjmgxx7533qdcr70jiw5f1yv-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/lwt/logs_lwt.cmxa /nix/store/f38zx71a5gm59662x2m6wgn4ihk1jjgl-ocaml5.3.0-macaddr-5.6.1/lib/ocaml/5.3.0/site-lib/macaddr/macaddr.cmxa /nix/store/i7f9nya5jvhgq0h9a81bllnibp72xbgd-ocaml5.3.0-domain-name-0.5.0/lib/ocaml/5.3.0/site-lib/domain-name/domain_name.cmxa /nix/store/1agp8x2vzp2lw9vg3j97aqp9ar5l3lnw-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/ipaddr.cmxa /nix/store/0k76c3dlrfhzm7ph07ghi8x7vflm4vbh-ocaml5.3.0-ppx_sexp_conv-0.17.1/lib/ocaml/5.3.0/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/fviz5jyksqhnnqikgqjrh9ys82qxm7pw-ocaml5.3.0-ipaddr-sexp-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr-sexp/ipaddr_sexp.cmxa /nix/store/cx58i99pd6qmk1bm264mfd1v65cqg83w-ocaml5.3.0-astring-0.8.5/lib/ocaml/5.3.0/site-lib/astring/astring.cmxa /nix/store/y9zm9vb0v5lqddd551dx7ybdmnxs109l-ocaml5.3.0-conduit-8.0.0/lib/ocaml/5.3.0/site-lib/conduit/conduit.cmxa /nix/store/s6ag2111mxq9y3l830dh62qlp05yha64-ocaml5.3.0-conduit-lwt-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt/conduit_lwt.cmxa /nix/store/qhlckd67rdgq258750vcflssb8kj29y2-ocaml5.3.0-magic-mime-1.3.1/lib/ocaml/5.3.0/site-lib/magic-mime/magic_mime_library.cmxa /nix/store/wg3xfkx0gmphq0wbi9kb61hrd5bp6azi-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/ocplib_endian.cmxa /nix/store/wg3xfkx0gmphq0wbi9kb61hrd5bp6azi-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring/ocplib_endian_bigstring.cmxa /nix/store/4908bkwzqrcm7klzilq4bkrz21wkjhap-ocaml-5.3.0/lib/ocaml/threads/threads.cmxa /nix/store/g6xz5kjcl3jgdk0qj51041vw1lav59pa-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix/lwt_unix.cmxa -I /nix/store/g6xz5kjcl3jgdk0qj51041vw1lav59pa-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix /nix/store/spywl9gacqhgx5z4w59zvxylsfdifg3g-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/services/uri_services.cmxa /nix/store/1agp8x2vzp2lw9vg3j97aqp9ar5l3lnw-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/unix/ipaddr_unix.cmxa /nix/store/imhawjdv5vqb7q1lqs683gscgiv8my24-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl/ssl.cmxa -I /nix/store/imhawjdv5vqb7q1lqs683gscgiv8my24-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl /nix/store/d9zdav2xprzr1y4hs9frqnv99jzdxr61-ocaml5.3.0-lwt_ssl-1.2.0/lib/ocaml/5.3.0/site-lib/lwt_ssl/lwt_ssl.cmxa /nix/store/kwpigkdd10wdzpmi85wl30dqxx6h2hpm-ocaml5.3.0-conduit-lwt-unix-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt-unix/conduit_lwt_unix.cmxa /nix/store/ck2hhb567jj8ih3di0arapzvpbxmhwis-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re/re.cmxa /nix/store/wyhxfwb9a55g02hl8bvk3k5jsapi2rwy-ocaml5.3.0-uri-sexp-4.4.0/lib/ocaml/5.3.0/site-lib/uri-sexp/uri_sexp.cmxa /nix/store/kkvwbxhmhcyzv6nrxzrfqnvn76a5mmzv-ocaml5.3.0-base64-3.5.1/lib/ocaml/5.3.0/site-lib/base64/base64.cmxa /nix/store/fk8vjrm713gxwvf61qw9jkgmaa3v663g-ocaml5.3.0-cohttp-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp/cohttp.cmxa /nix/store/3zpj7nz7yq90s7ps9zlrdnipfjzm2idi-ocaml5.3.0-cohttp-lwt-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt/cohttp_lwt.cmxa /nix/store/rpnsmp7ljjmgxx7533qdcr70jiw5f1yv-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/fmt/logs_fmt.cmxa /nix/store/254x4lyszg9yyx0gfi7f29g949478j8h-ocaml5.3.0-cohttp-lwt-unix-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxa /nix/store/8mlhz750chwhajqai53i0w53z5201qqn-ocaml5.3.0-csexp-1.5.2/lib/ocaml/5.3.0/site-lib/csexp/csexp.cmxa /nix/store/167bj59wxm94ddj0inqi2i2pzah5q8xy-ocaml5.3.0-markup-1.0.3/lib/ocaml/5.3.0/site-lib/markup/markup.cmxa /nix/store/iikxj3gsfk27ipsyk4lz6pqcall8a926-ocaml5.3.0-camlp-streams-5.0.1/lib/ocaml/5.3.0/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/qy4szkfgf1r34r59pxgs9jlc9s2r6m73-ocaml5.3.0-lambdasoup-1.1.1/lib/ocaml/5.3.0/site-lib/lambdasoup/soup.cmxa /nix/store/w5b4ncgwwhvcyl6hb7p9f0vnpf5fpi3b-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint/optint.cmxa /nix/store/0f0813i4yisfm87p2wajb4sfsm2pk048-ocaml5.3.0-mcdb-0-unstable-2025-06-03/lib/ocaml/5.3.0/site-lib/mcdb/mcdb.cmxa /nix/store/l5raw5bv30qwkm6slp472m60fbh3pbfg-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf/eqaf.cmxa /nix/store/249wnvzrfixwh653glbwpln44nh76sp1-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto/mirage_crypto.cmxa -I /nix/store/249wnvzrfixwh653glbwpln44nh76sp1-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto /nix/store/8sp2d2qca872gnsx9p60p58cinxgk92g-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c/digestif_c.cmxa -I /nix/store/8sp2d2qca872gnsx9p60p58cinxgk92g-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c /nix/store/llyrxfpbrhr8pgh7fnnn6cr5in33ygi9-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/mirage_crypto_rng.cmxa /nix/store/llyrxfpbrhr8pgh7fnnn6cr5in33ygi9-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix/mirage_crypto_rng_unix.cmxa -I /nix/store/llyrxfpbrhr8pgh7fnnn6cr5in33ygi9-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix /nix/store/b9qs2ki5ijlqcn8qhf67kl86cmcxfx90-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock/ptime_clock.cmxa -I /nix/store/b9qs2ki5ijlqcn8qhf67kl86cmcxfx90-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock -I /nix/store/b9qs2ki5ijlqcn8qhf67kl86cmcxfx90-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock /nix/store/36yr2i895p63hpqyqxcsr1cl9jygnczc-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass/safepass.cmxa -I /nix/store/36yr2i895p63hpqyqxcsr1cl9jygnczc-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass /nix/store/4908bkwzqrcm7klzilq4bkrz21wkjhap-ocaml-5.3.0/lib/ocaml/str/str.cmxa /nix/store/1l99n85dg67w40fvlml33vcn70gkcdcq-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full/timedesc_tzdb_full.cmxa /nix/store/fs0wacw3rvf2wvdik951wagnsjngdzn7-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc/timedesc_tzlocal_unix_or_utc.cmxa /nix/store/35kvyg0acgapx0cl8375rm1f1nsf9f8b-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc/timedesc.cmxa /nix/store/yx7f9klhrar90rsh08k9xaq210df9g86-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/hkdf/hkdf.cmxa /nix/store/35hn5v8adlcvy6lb4b3rg78l0aijxss4-ocaml5.3.0-ohex-0.2.0/lib/ocaml/5.3.0/site-lib/ohex/ohex.cmxa /nix/store/cmcckcfycjfgzdc51i6bwz1acv3mp6kq-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith/zarith.cmxa -I /nix/store/cmcckcfycjfgzdc51i6bwz1acv3mp6kq-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith /nix/store/nffvmhrw37h4lqyyhighzcg3lqa4nw3s-ocaml5.3.0-mirage-crypto-pk-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-pk/mirage_crypto_pk.cmxa /nix/store/lkxbkh1swa98bjsmrrmyhmz5m7s0wry1-ocaml5.3.0-asn1-combinators-0.3.2/lib/ocaml/5.3.0/site-lib/asn1-combinators/asn1_combinators.cmxa /nix/store/nylam8zkhkbbz8ki4w81y034lb1da8zh-ocaml5.3.0-gmap-0.3.0/lib/ocaml/5.3.0/site-lib/gmap/gmap.cmxa /nix/store/q63i8hfmh1czrjmd4ay63a1ind0w2j9j-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec/mirage_crypto_ec.cmxa -I /nix/store/q63i8hfmh1czrjmd4ay63a1ind0w2j9j-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec /nix/store/yx7f9klhrar90rsh08k9xaq210df9g86-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/pbkdf/pbkdf.cmxa /nix/store/iisswivrq073lrm887dp913pawk3ny1j-ocaml5.3.0-x509-1.0.6/lib/ocaml/5.3.0/site-lib/x509/x509.cmxa /nix/store/sgvana193ghmxxx2xpps9rlligwl1bmk-ocaml5.3.0-tls-2.0.2/lib/ocaml/5.3.0/site-lib/tls/tls.cmxa /nix/store/0mx7ix3gvm9r2jrjrdplxcxkzxbm7ka5-ocaml5.3.0-tls-lwt-2.0.2/lib/ocaml/5.3.0/site-lib/tls-lwt/tls_lwt.cmxa /nix/store/bxd2bjnn4gayd48pmzbixrhxdnkvn855-ocaml5.3.0-result-1.5/lib/ocaml/5.3.0/site-lib/result/result.cmxa /nix/store/d2lmjdvqwrpyrnjzam01s888rwxin4d5-ocaml5.3.0-tyre-0.5/lib/ocaml/5.3.0/site-lib/tyre/tyre.cmxa /nix/store/k51zbmz7l4s8sc18lif6z3gchfgg7i29-ocaml5.3.0-uucp-17.0.0/lib/ocaml/5.3.0/site-lib/uucp/uucp.cmxa /nix/store/8z01f787z85l85yywqpjxsxrq32q5w9m-uuidm-0.9.10/lib/ocaml/5.3.0/site-lib/uuidm/uuidm.cmxa /nix/store/iavbpwpp607w5rhj6sksj9x2vmxcwrv0-ocaml5.3.0-uunf-17.0.0/lib/ocaml/5.3.0/site-lib/uunf/uunf.cmxa /nix/store/rk9wcs1s42w5db60gg8b2b6zq1rpyazy-ocaml5.3.0-xmlm-1.4.0/lib/ocaml/5.3.0/site-lib/xmlm/xmlm.cmxa lib/seppo_lib.cmxa bin/.seppo_bin.eobjs/native/dune__exe.cmx bin/.seppo_bin.eobjs/native/dune__exe__Res.cmx bin/.seppo_bin.eobjs/native/dune__exe__Cgi.cmx bin/.seppo_bin.eobjs/native/dune__exe__Version.cmx bin/.seppo_bin.eobjs/native/dune__exe__Shell.cmx bin/.seppo_bin.eobjs/native/dune__exe__Seppo_bin.cmx)
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (411/414, 3 left) (jobs: 1)
                                     </pre>

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- comby
- ocamlPackages.bonsai
- ocamlPackages.dream-html
- ocamlPackages.minttea
- ocamlPackages.riot

  :white_check_mark: 109 packages built:

- dune-release
- gradescope-submit
- jackline
- nixpkgs-manual
- ocamlPackages.arp
- ocamlPackages.async_rpc_websocket
- ocamlPackages.awa
- ocamlPackages.awa-mirage
- ocamlPackages.ca-certs
- ocamlPackages.ca-certs-nss
- ocamlPackages.caqti
- ocamlPackages.caqti-async
- ocamlPackages.caqti-driver-mariadb
- ocamlPackages.caqti-driver-postgresql
- ocamlPackages.caqti-driver-sqlite3
- ocamlPackages.caqti-dynload
- ocamlPackages.caqti-eio
- ocamlPackages.caqti-lwt
- ocamlPackages.caqti-type-calendar
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp_async_websocket
- ocamlPackages.cohttp_static_handler
- ocamlPackages.colombe
- ocamlPackages.conduit
- ocamlPackages.conduit-async
- ocamlPackages.conduit-lwt
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.conduit-mirage
- ocamlPackages.curly
- ocamlPackages.dns
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client
- ocamlPackages.dns-client-lwt
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.dns-tsig
- ocamlPackages.dnssec
- ocamlPackages.domain-name
- ocamlPackages.dream
- ocamlPackages.emile
- ocamlPackages.get-activity
- ocamlPackages.get-activity-lib
- ocamlPackages.git
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.github-unix
- ocamlPackages.gitlab-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.graphql-cohttp
- ocamlPackages.happy-eyeballs
- ocamlPackages.happy-eyeballs-lwt
- ocamlPackages.happy-eyeballs-mirage
- ocamlPackages.http-mirage-client
- ocamlPackages.ipaddr
- ocamlPackages.ipaddr-cstruct
- ocamlPackages.ipaddr-sexp
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.jose
- ocamlPackages.lambdapi
- ocamlPackages.letsencrypt
- ocamlPackages.letsencrypt-app
- ocamlPackages.letsencrypt-dns
- ocamlPackages.letsencrypt-mirage
- ocamlPackages.letters
- ocamlPackages.magic-trace
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage
- ocamlPackages.mirage-bootvar-xen
- ocamlPackages.mirage-crypto-rng-mirage
- ocamlPackages.mirage-nat
- ocamlPackages.mirage-net-xen
- ocamlPackages.mirage-protocols
- ocamlPackages.mirage-runtime
- ocamlPackages.mirage-unix
- ocamlPackages.mirage-vnetif
- ocamlPackages.mirage-xen
- ocamlPackages.mirage.dev
- ocamlPackages.mrmime
- ocamlPackages.netchannel
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.oidc
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.piaf
- ocamlPackages.plotkicadsch
- ocamlPackages.sendmail
- ocamlPackages.tcpip
- ocamlPackages.telegraml
- ocamlPackages.tls
- ocamlPackages.tls-async
- ocamlPackages.tls-eio
- ocamlPackages.tls-lwt
- ocamlPackages.tls-mirage
- ocamlPackages.tuntap
- ocamlPackages.x509
- opam-publish
- seppo
- slipshow
