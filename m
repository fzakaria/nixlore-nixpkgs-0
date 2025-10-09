From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mdx:_2.5.0_=E2=86=92_2.5.1?=
Date: Thu, 09 Oct 2025 11:31:01 +0000
Message-ID: <450191.c3385433192@nixpkgs.nixlore.dev>
In-Reply-To: <450191@nixpkgs.nixlore.dev>
References: <450191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450191#issuecomment-3385433192
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450191`
Commit: [`2893ae3d4e009eb861f6c8d2549d706bb14ede21`](https://github.com/NixOS/nixpkgs/commit/2893ae3d4e009eb861f6c8d2549d706bb14ede21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2893ae3d4e009eb861f6c8d2549d706bb14ede21..pull/450191/head))
Merge: [`34ee5b2ddc6d30c978a65914766b6f5958bce864`](https://github.com/NixOS/nixpkgs/commit/34ee5b2ddc6d30c978a65914766b6f5958bce864)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18372250674

---
### `x86_64-linux`

  :x: 1 package failed to build:

- liquidsoap

  :white_check_mark: 10 packages built:

- alt-ergo
- alt-ergo.bin
- docfd
- framac
- msat
- owi
- satyrographos
- seppo
- soupault
- wayland-proxy-virtwl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- liquidsoap

  :white_check_mark: 10 packages built:

- alt-ergo
- alt-ergo.bin
- docfd
- framac
- msat
- owi
- satyrographos
- seppo
- soupault
- wayland-proxy-virtwl

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- seppo

  :white_check_mark: 7 packages built:

- alt-ergo
- alt-ergo.bin
- docfd
- framac
- msat
- satyrographos
- soupault

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- framac
- seppo

  :white_check_mark: 6 packages built:

- alt-ergo
- alt-ergo.bin
- docfd
- msat
- satyrographos
- soupault

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (15855/15889, 34 left) (jobs: 3)

Done: 99% (15857/15889, 32 left) (jobs: 3)

Done: 99% (15859/15889, 30 left) (jobs: 3)

Done: 99% (15861/15889, 28 left) (jobs: 3)

Done: 99% (15863/15889, 26 left) (jobs: 3)

Done: 99% (15869/15889, 20 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15883/15889, 6 left) (jobs: 1)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/43d2rpd4dkgmjy9wf23pfhnpib4xkzpm-frama-c-31.0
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
(cd _build/default &amp;&amp; /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/bin/ocamlopt.opt -safe-string -cclib -g -o bin/seppo_bin.exe /nix/store/x5ci2zh3brbqikfammnshmf9321gbg2i-ocaml5.3.0-stringext-1.6.0/lib/ocaml/5.3.0/site-lib/stringext/stringext.cmxa /nix/store/4ahwmj5gyrasbfps1zijzvynz9drzf40-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf/bigstringaf.cmxa -I /nix/store/4ahwmj5gyrasbfps1zijzvynz9drzf40-ocaml5.3.0-bigstringaf-0.10.0/lib/ocaml/5.3.0/site-lib/bigstringaf /nix/store/8ngxvb55d9hmmc80csmrzy9af18zv7ad-ocaml5.3.0-angstrom-0.16.1/lib/ocaml/5.3.0/site-lib/angstrom/angstrom.cmxa /nix/store/91kx6nvhbww76w49zx2676h0cnzagnyd-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/uri.cmxa /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/ptime.cmxa /nix/store/sdbpm0yr05vxy4r53g8wni6r022jfc9h-ocaml5.3.0-decoders-1.0.0/lib/ocaml/5.3.0/site-lib/decoders/decoders.cmxa /nix/store/i2aw133akazzgsk3p0a1dpz0zd9wjncw-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf/uutf.cmxa /nix/store/3qiqp623sdmb3wfb2m63cr6vhlcv71pp-ocaml5.3.0-jsonm-1.0.2/lib/ocaml/5.3.0/site-lib/jsonm/jsonm.cmxa /nix/store/40mg3m739rvhjpsrwsj471zag1ivp584-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct/cstruct.cmxa -I /nix/store/40mg3m739rvhjpsrwsj471zag1ivp584-ocaml5.3.0-cstruct-6.2.0/lib/ocaml/5.3.0/site-lib/cstruct /nix/store/ymbdnfx5lps58v2bbdn6xcrd2ky1ngdw-ocaml5.3.0-hex-1.5.0/lib/ocaml/5.3.0/site-lib/hex/hex.cmxa /nix/store/ianrw0cqy1iba5p722xyhb3yhxnh136i-ocaml5.3.0-sexplib0-0.17.0/lib/ocaml/5.3.0/site-lib/sexplib0/sexplib0.cmxa /nix/store/fyk8rjw1095h4l71p1f2505sb30brzcq-ocaml5.3.0-ezjsonm-1.3.0/lib/ocaml/5.3.0/site-lib/ezjsonm/ezjsonm.cmxa /nix/store/afplp2w2v3kp6sm6hv45npl2wv0ygs9f-ocaml5.3.0-decoders-ezjsonm-1.0.0/lib/ocaml/5.3.0/site-lib/decoders-ezjsonm/decoders_ezjsonm.cmxa /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/unix/unix.cmxa /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/lwt.cmxa as2_vocab/as2_vocab.cmxa /nix/store/crzypp62ixs02v5h9qfwvmbi1z49ykhy-ocaml5.3.0-fmt-0.11.0/lib/ocaml/5.3.0/site-lib/fmt/fmt.cmxa /nix/store/vbcvbghbswvqkfpbz1mv8vvq0pj28dlx-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/logs.cmxa /nix/store/vbcvbghbswvqkfpbz1mv8vvq0pj28dlx-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/lwt/logs_lwt.cmxa /nix/store/1bsbbnvdd9cpzkk4pnacwj9jhi74ms6s-ocaml5.3.0-macaddr-5.6.1/lib/ocaml/5.3.0/site-lib/macaddr/macaddr.cmxa /nix/store/r3l3hji1lmsl4xrj39jzrxgfd0vx8njq-ocaml5.3.0-domain-name-0.4.1/lib/ocaml/5.3.0/site-lib/domain-name/domain_name.cmxa /nix/store/s16r7ljnwrp59vqjrgnsmy5zrk53h5fi-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/ipaddr.cmxa /nix/store/6049rxf3cwwdyqaqnzwjk84v8pzbccc9-ocaml5.3.0-ppx_sexp_conv-0.17.1/lib/ocaml/5.3.0/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cmxa /nix/store/ymgy6n0qkqsb9qirb5m8nnqq96hv6bjn-ocaml5.3.0-ipaddr-sexp-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr-sexp/ipaddr_sexp.cmxa /nix/store/4rcpv67pdsa20wavb95cdydvhs6kgdgh-ocaml5.3.0-astring-0.8.5/lib/ocaml/5.3.0/site-lib/astring/astring.cmxa /nix/store/sxmyp2fqhcxd0g80hx9cf0sxs8pmspw6-ocaml5.3.0-conduit-8.0.0/lib/ocaml/5.3.0/site-lib/conduit/conduit.cmxa /nix/store/rm18x2zdzba8f911wv0fsrqm278kprw0-ocaml5.3.0-conduit-lwt-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt/conduit_lwt.cmxa /nix/store/87742hdvxpnblqz3q82rqylhr1m7pgys-ocaml5.3.0-magic-mime-1.3.1/lib/ocaml/5.3.0/site-lib/magic-mime/magic_mime_library.cmxa /nix/store/v4rc7sbpygc5szciiinz8c8709m8c0s6-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/ocplib_endian.cmxa /nix/store/v4rc7sbpygc5szciiinz8c8709m8c0s6-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring/ocplib_endian_bigstring.cmxa /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/threads/threads.cmxa /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix/lwt_unix.cmxa -I /nix/store/xxk515k4cf3a7jzkga92wvr3v3klbya5-ocaml5.3.0-lwt-5.9.2/lib/ocaml/5.3.0/site-lib/lwt/unix /nix/store/91kx6nvhbww76w49zx2676h0cnzagnyd-ocaml5.3.0-uri-4.4.0/lib/ocaml/5.3.0/site-lib/uri/services/uri_services.cmxa /nix/store/s16r7ljnwrp59vqjrgnsmy5zrk53h5fi-ocaml5.3.0-ipaddr-5.6.1/lib/ocaml/5.3.0/site-lib/ipaddr/unix/ipaddr_unix.cmxa /nix/store/i16q6m6zrcj20vrmmwj104hk1sdf8x8r-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl/ssl.cmxa -I /nix/store/i16q6m6zrcj20vrmmwj104hk1sdf8x8r-ocaml5.3.0-ssl-0.7.0/lib/ocaml/5.3.0/site-lib/ssl /nix/store/n81dqn5xv74w89xyz0bfvahyrlwlh9v5-ocaml5.3.0-lwt_ssl-1.2.0/lib/ocaml/5.3.0/site-lib/lwt_ssl/lwt_ssl.cmxa /nix/store/iashvkb1s0i8pfjp4wpa7xyzic6cz53c-ocaml5.3.0-conduit-lwt-unix-8.0.0/lib/ocaml/5.3.0/site-lib/conduit-lwt-unix/conduit_lwt_unix.cmxa /nix/store/h89j900ynnxkv60z8ncwil5c6sl2rjbz-ocaml5.3.0-re-1.12.0/lib/ocaml/5.3.0/site-lib/re/re.cmxa /nix/store/2bnwb66fwcfqjni6279aayp61984lbn0-ocaml5.3.0-uri-sexp-4.4.0/lib/ocaml/5.3.0/site-lib/uri-sexp/uri_sexp.cmxa /nix/store/zmqk5l007z877bh6b9pbsv4h8wwip907-ocaml5.3.0-base64-3.5.1/lib/ocaml/5.3.0/site-lib/base64/base64.cmxa /nix/store/lpp4syn7pkaky3w7dmz1cbfrzgflwjg1-ocaml5.3.0-cohttp-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp/cohttp.cmxa /nix/store/5s4rg7ddnxdvbr1b4b9xcvpr9jhb1svw-ocaml5.3.0-cohttp-lwt-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt/cohttp_lwt.cmxa /nix/store/vbcvbghbswvqkfpbz1mv8vvq0pj28dlx-ocaml5.3.0-logs-0.9.0/lib/ocaml/5.3.0/site-lib/logs/fmt/logs_fmt.cmxa /nix/store/46ai81si4wsbfvgrygbhwb9lz3fyi4bg-ocaml5.3.0-cohttp-lwt-unix-5.3.1/lib/ocaml/5.3.0/site-lib/cohttp-lwt-unix/cohttp_lwt_unix.cmxa /nix/store/z13nn8fr5zi7zx3s1p8sbih8y0dycfq6-ocaml5.3.0-csexp-1.5.2/lib/ocaml/5.3.0/site-lib/csexp/csexp.cmxa /nix/store/nv3shxbbbjfcq22fc1si47xlb5mzdap9-ocaml5.3.0-markup-1.0.3/lib/ocaml/5.3.0/site-lib/markup/markup.cmxa /nix/store/lxw0xd2piqaa1v5mi7g59h02a8snkxwl-ocaml5.3.0-camlp-streams-5.0.1/lib/ocaml/5.3.0/site-lib/camlp-streams/camlp_streams.cmxa /nix/store/rc967ir4zz5mzx6jyc2rki1hfbcaw3ra-ocaml5.3.0-lambdasoup-1.1.1/lib/ocaml/5.3.0/site-lib/lambdasoup/soup.cmxa /nix/store/lkywxv8jip9ab6qrs32gy6gcwqz9bmsa-ocaml5.3.0-optint-0.3.0/lib/ocaml/5.3.0/site-lib/optint/optint.cmxa /nix/store/16cw73h1a80gmf5mvnfjvma6zwsnar92-ocaml5.3.0-mcdb-0-unstable-2025-06-03/lib/ocaml/5.3.0/site-lib/mcdb/mcdb.cmxa /nix/store/yyxm7yi3dgv9za7nyyv8kyn629dm9x7i-ocaml5.3.0-eqaf-0.10/lib/ocaml/5.3.0/site-lib/eqaf/eqaf.cmxa /nix/store/lj92xar5f9drhq18f8jczp6bfdbyg0yq-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto/mirage_crypto.cmxa -I /nix/store/lj92xar5f9drhq18f8jczp6bfdbyg0yq-ocaml5.3.0-mirage-crypto-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto /nix/store/mdlmhlrgbn8nzf7ramrfagcymb2ayv9m-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c/digestif_c.cmxa -I /nix/store/mdlmhlrgbn8nzf7ramrfagcymb2ayv9m-ocaml5.3.0-digestif-1.3.0/lib/ocaml/5.3.0/site-lib/digestif/c /nix/store/cbjw3qrmrxm6faf28m48n064wfb574l8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/mirage_crypto_rng.cmxa /nix/store/cbjw3qrmrxm6faf28m48n064wfb574l8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix/mirage_crypto_rng_unix.cmxa -I /nix/store/cbjw3qrmrxm6faf28m48n064wfb574l8-ocaml5.3.0-mirage-crypto-rng-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-rng/unix /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock/ptime_clock.cmxa -I /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock -I /nix/store/zxc1ap3kca0f2knn9v2wwgqcj20swqcc-ocaml5.3.0-ptime-1.2.0/lib/ocaml/5.3.0/site-lib/ptime/clock /nix/store/8y6b7bfpizi0xd2jss0j49ppbhwbgxdh-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass/safepass.cmxa -I /nix/store/8y6b7bfpizi0xd2jss0j49ppbhwbgxdh-ocaml5.3.0-safepass-3.1/lib/ocaml/5.3.0/site-lib/safepass /nix/store/g6011phsh5swrnifckvc9i8n46lfw22f-ocaml-5.3.0/lib/ocaml/str/str.cmxa /nix/store/80yyr83aj6bvammrjrz4afaw7qzglr6h-ocaml5.3.0-timedesc-tzdb-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzdb/full/timedesc_tzdb_full.cmxa /nix/store/1mbqvk2i4bisv3q7i6wfrksgrwsdg45q-ocaml5.3.0-timedesc-tzlocal-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc-tzlocal/unix-or-utc/timedesc_tzlocal_unix_or_utc.cmxa /nix/store/gdc4fli06hm401dw14z16wpwsgf9895r-ocaml5.3.0-timedesc-3.1.0/lib/ocaml/5.3.0/site-lib/timedesc/timedesc.cmxa /nix/store/9h0pz1i0ky3iwsgmiysp3yb010wzvfsc-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/hkdf/hkdf.cmxa /nix/store/ibgw4grsrv2b35iyjsi83fxab5n20isl-ocaml5.3.0-ohex-0.2.0/lib/ocaml/5.3.0/site-lib/ohex/ohex.cmxa /nix/store/h0s6ki7n2zxrg0666gz8dakw3rclwa9j-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith/zarith.cmxa -I /nix/store/h0s6ki7n2zxrg0666gz8dakw3rclwa9j-ocaml5.3.0-zarith-1.14/lib/ocaml/5.3.0/site-lib/zarith /nix/store/si61gi8pwacibskcgp0qb2qd9phgrwhc-ocaml5.3.0-mirage-crypto-pk-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-pk/mirage_crypto_pk.cmxa /nix/store/5dq7nhv999f0gmicfkfzvq0ngnx945s0-ocaml5.3.0-asn1-combinators-0.3.2/lib/ocaml/5.3.0/site-lib/asn1-combinators/asn1_combinators.cmxa /nix/store/hxv3bw90w09d7pf7l4i22nlppd0m8ka0-ocaml5.3.0-gmap-0.3.0/lib/ocaml/5.3.0/site-lib/gmap/gmap.cmxa /nix/store/py4h9pqlc2r0wjpy1324aknigdl75nv3-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec/mirage_crypto_ec.cmxa -I /nix/store/py4h9pqlc2r0wjpy1324aknigdl75nv3-ocaml5.3.0-mirage-crypto-ec-2.0.2/lib/ocaml/5.3.0/site-lib/mirage-crypto-ec /nix/store/9h0pz1i0ky3iwsgmiysp3yb010wzvfsc-ocaml5.3.0-kdf-1.0.0/lib/ocaml/5.3.0/site-lib/kdf/pbkdf/pbkdf.cmxa /nix/store/6jzpm2h548n1ayfcjbcby6q8r8i4h6pp-ocaml5.3.0-x509-1.0.6/lib/ocaml/5.3.0/site-lib/x509/x509.cmxa /nix/store/a75aw00lsyv6j2psiwmrqzhch6a06mg9-ocaml5.3.0-tls-2.0.2/lib/ocaml/5.3.0/site-lib/tls/tls.cmxa /nix/store/nxka7kjzkkq8i2r3k86mzz3vycdqdaks-ocaml5.3.0-tls-lwt-2.0.2/lib/ocaml/5.3.0/site-lib/tls-lwt/tls_lwt.cmxa /nix/store/ib6m5qz3sjfjxd6061dqva8ngx3bzhz5-ocaml5.3.0-result-1.5/lib/ocaml/5.3.0/site-lib/result/result.cmxa /nix/store/syw29a52d1rqw0vj3ni0jp8hv3is7asc-ocaml5.3.0-tyre-0.5/lib/ocaml/5.3.0/site-lib/tyre/tyre.cmxa /nix/store/f173wkqhx55k22yrzsrrlz32kmljbfaq-ocaml5.3.0-uucp-17.0.0/lib/ocaml/5.3.0/site-lib/uucp/uucp.cmxa /nix/store/v70ikj032yp4nv6ifdbgwwf9cy7z1n3x-uuidm-0.9.10/lib/ocaml/5.3.0/site-lib/uuidm/uuidm.cmxa /nix/store/xzxfg2hfqjhmvz6xml5zh93kr1dmpyjv-ocaml5.3.0-uunf-17.0.0/lib/ocaml/5.3.0/site-lib/uunf/uunf.cmxa /nix/store/lvr27wvfrzn9zmjl6q1kn5nfvhyqaz3l-ocaml5.3.0-xmlm-1.4.0/lib/ocaml/5.3.0/site-lib/xmlm/xmlm.cmxa lib/seppo_lib.cmxa bin/.seppo_bin.eobjs/native/dune__exe.cmx bin/.seppo_bin.eobjs/native/dune__exe__Res.cmx bin/.seppo_bin.eobjs/native/dune__exe__Cgi.cmx bin/.seppo_bin.eobjs/native/dune__exe__Version.cmx bin/.seppo_bin.eobjs/native/dune__exe__Shell.cmx bin/.seppo_bin.eobjs/native/dune__exe__Seppo_bin.cmx)
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File &quot;caml_startup&quot;, line 1:
Error: Error during linking (exit code 1)
Done: 99% (411/414, 3 left) (jobs: 1)
                                     </pre>
