From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.15.0;_oc?= =?utf-8?q?amlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Mon, 27 Jul 2026 16:45:58 +0000
Message-ID: <524459.c5094136374@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459#issuecomment-5094136374
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524459`
Commit: `65a65287ff97189224ce67138f04c9eee29ad99a`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- ocamlPackages.cohttp-eio
- ocamlPackages.eio-ssl
- ocamlPackages.piaf
- ocamlPackages_latest.cohttp-eio
- ocamlPackages_latest.eio-ssl
- ocamlPackages_latest.piaf

  :white_check_mark: 35 packages built:

- docfd
- nixtamal
- ocamlPackages.caqti-eio
- ocamlPackages.eio
- ocamlPackages.eio_linux
- ocamlPackages.eio_main
- ocamlPackages.eio_posix
- ocamlPackages.gluten-eio
- ocamlPackages.h2-eio
- ocamlPackages.httpun-eio
- ocamlPackages.linol-eio
- ocamlPackages.lwt_eio
- ocamlPackages.multipart_form-eio
- ocamlPackages.pgx_eio
- ocamlPackages.tar-eio
- ocamlPackages.tls-eio
- ocamlPackages.uring
- ocamlPackages.wayland
- ocamlPackages_latest.caqti-eio
- ocamlPackages_latest.eio
- ocamlPackages_latest.eio_linux
- ocamlPackages_latest.eio_main
- ocamlPackages_latest.eio_posix
- ocamlPackages_latest.gluten-eio
- ocamlPackages_latest.h2-eio
- ocamlPackages_latest.httpun-eio
- ocamlPackages_latest.linol-eio
- ocamlPackages_latest.lwt_eio
- ocamlPackages_latest.multipart_form-eio
- ocamlPackages_latest.pgx_eio
- ocamlPackages_latest.tar-eio
- ocamlPackages_latest.tls-eio
- ocamlPackages_latest.uring
- ocamlPackages_latest.wayland
- wayland-proxy-virtwl

---

Error logs: `x86_64-linux`

ocamlPackages.cohttp-eio
<pre>
Done: 87% (90/103, 13 left, 1 failed) (jobs: 4)

Done: 94% (97/103, 6 left, 1 failed) (jobs: 3)

Done: 96% (100/104, 4 left, 1 failed) (jobs: 2)

(cd _build/default/cohttp-eio/tests &amp;&amp; ./test.exe)
Testing `cohttp-eio&#x27;.
This run has ID `HDOWZ5CA&#x27;.

  [OK]          cohttp-eio server          0   root.
  [OK]          cohttp-eio server          1   missing.
  [OK]          cohttp-eio server          2   streaming response.
  [OK]          cohttp-eio server          3   request body.

Full test results in `~/cohttp-6.2.1/_build/default/cohttp-eio/tests/_build/_tests/cohttp-eio&#x27;.
Test Successful in 0.000s. 4 tests run.
Done: 96% (100/104, 4 left, 1 failed) (jobs: 2)
                                               </pre>

ocamlPackages.eio-ssl
<pre>         Expected declaration
       The value getsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
Done: 64% (22/34, 12 left) (jobs: 2)

(cd _build/default &amp;&amp; /nix/store/q470ahkjqcqlk7475a2yslrviqhc83p2-ocaml-5.4.1/bin/ocamlc.opt -w -40 -g -bin-annot -bin-annot-occurrences -I src/.eio_ssl.objs/byte -I /nix/store/0l41wnypgmngjvpw4jn96sxwawdbgh49-ocaml5.4.1-lwt-dllist-1.0.1/lib/ocaml/5.4.1/site-lib/lwt-dllist -I /nix/store/0xndnv4l4qhpkq0wsxhk12nl365nsza4-ocaml5.4.1-eio-1.4/lib/ocaml/5.4.1/site-lib/eio -I /nix/store/0xndnv4l4qhpkq0wsxhk12nl365nsza4-ocaml5.4.1-eio-1.4/lib/ocaml/5.4.1/site-lib/eio/core -I /nix/store/0xndnv4l4qhpkq0wsxhk12nl365nsza4-ocaml5.4.1-eio-1.4/lib/ocaml/5.4.1/site-lib/eio/runtime_events -I /nix/store/0xndnv4l4qhpkq0wsxhk12nl365nsza4-ocaml5.4.1-eio-1.4/lib/ocaml/5.4.1/site-lib/eio/unix -I /nix/store/0xndnv4l4qhpkq0wsxhk12nl365nsza4-ocaml5.4.1-eio-1.4/lib/ocaml/5.4.1/site-lib/eio/utils -I /nix/store/2lgf08ad35bc02lz5zrnnvsdc8808bwb-ocaml5.4.1-ssl-0.7.0/lib/ocaml/5.4.1/site-lib/ssl -I /nix/store/53vdax141sz040qlbq0fpama80c8dndj-ocaml5.4.1-bigstringaf-0.10.0/lib/ocaml/5.4.1/site-lib/bigstringaf -I /nix/store/969gc00i9j9mqddnnzsjpba06h7av129-ocaml5.4.1-cstruct-6.2.0/lib/ocaml/5.4.1/site-lib/cstruct -I /nix/store/db2f4gg89xm1534cq5r8z3j00qdr200y-ocaml5.4.1-fmt-0.11.0/lib/ocaml/5.4.1/site-lib/fmt -I /nix/store/hvgm3ccj1jwq4n2sarvk46s9qa75z76r-ocaml5.4.1-thread-table-1.0.0/lib/ocaml/5.4.1/site-lib/thread-table -I /nix/store/imlyqamsal36qnig7ifb90njxjpk8v5r-ocaml5.4.1-seq-0.1/lib/ocaml/5.4.1/site-lib/seq -I /nix/store/j1rayb4lanhgdxg29kynjrr9xmq406g1-ocaml5.4.1-domain-local-await-1.0.1/lib/ocaml/5.4.1/site-lib/domain-local-await -I /nix/store/nc79i1aasqkdcccs6mrn2flqxj0rqdbk-ocaml5.4.1-hmap-0.8.1/lib/ocaml/5.4.1/site-lib/hmap -I /nix/store/q470ahkjqcqlk7475a2yslrviqhc83p2-ocaml-5.4.1/lib/ocaml/runtime_events -I /nix/store/q470ahkjqcqlk7475a2yslrviqhc83p2-ocaml-5.4.1/lib/ocaml/threads -I /nix/store/q470ahkjqcqlk7475a2yslrviqhc83p2-ocaml-5.4.1/lib/ocaml/unix -I /nix/store/rhycbxc09ycn643as1k84q0207f42sd0-ocaml5.4.1-mtime-2.1.0/lib/ocaml/5.4.1/site-lib/mtime -I /nix/store/rhycbxc09ycn643as1k84q0207f42sd0-ocaml5.4.1-mtime-2.1.0/lib/ocaml/5.4.1/site-lib/mtime/clock -I /nix/store/s69msp6zafs17y6ik9hw6w1kzfmk2x1s-ocaml5.4.1-optint-0.3.0/lib/ocaml/5.4.1/site-lib/optint -I /nix/store/s7m8adlv09r00gs755lyzj3ji753005m-ocaml5.4.1-psq-0.2.1/lib/ocaml/5.4.1/site-lib/psq -cmi-file src/.eio_ssl.objs/byte/eio_ssl.cmi -no-alias-deps -o src/.eio_ssl.objs/byte/eio_ssl.cmo -c -impl src/eio_ssl.ml)
File &quot;src/eio_ssl.ml&quot;, line 250, characters 45-47:
250 |   let ops = Eio.Net.Pi.stream_socket (module Pi) in
                                                   ^^
Error: Signature mismatch:
       ...
       The value setsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
       The value getsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
Done: 64% (22/34, 12 left) (jobs: 2)
                                    </pre>

ocamlPackages_latest.cohttp-eio
<pre>
Done: 90% (93/103, 10 left, 1 failed) (jobs: 5)

Done: 94% (97/103, 6 left, 1 failed) (jobs: 3)

Done: 98% (103/105, 2 left, 1 failed) (jobs: 1)

(cd _build/default/cohttp-eio/tests &amp;&amp; ./test.exe)
Testing `cohttp-eio&#x27;.
This run has ID `9E6TOODJ&#x27;.

  [OK]          cohttp-eio server          0   root.
  [OK]          cohttp-eio server          1   missing.
  [OK]          cohttp-eio server          2   streaming response.
  [OK]          cohttp-eio server          3   request body.

Full test results in `~/cohttp-6.2.1/_build/default/cohttp-eio/tests/_build/_tests/cohttp-eio&#x27;.
Test Successful in 0.001s. 4 tests run.
Done: 98% (103/105, 2 left, 1 failed) (jobs: 1)
                                               </pre>

ocamlPackages_latest.eio-ssl
<pre>         Expected declaration
       The value getsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
Done: 64% (22/34, 12 left) (jobs: 2)

(cd _build/default &amp;&amp; /nix/store/yrsgb16lbiyksxsvcglaiqn63hrkirlw-ocaml-5.5.0/bin/ocamlc.opt -w -40 -g -bin-annot -bin-annot-occurrences -I src/.eio_ssl.objs/byte -I /nix/store/3igwcw1hgy0h92m1pbawmbwnkyaizw9r-ocaml5.5.0-domain-local-await-1.0.1/lib/ocaml/5.5.0/site-lib/domain-local-await -I /nix/store/3mksf2ljv462y90v0kwgblysmn8w2q2k-ocaml5.5.0-lwt-dllist-1.0.1/lib/ocaml/5.5.0/site-lib/lwt-dllist -I /nix/store/4malnzwd2xiiy77ak8c37ixrhn5si6pz-ocaml5.5.0-thread-table-1.0.0/lib/ocaml/5.5.0/site-lib/thread-table -I /nix/store/a1p3xcjp574z1cv6ips7l381sx3qwypc-ocaml5.5.0-fmt-0.11.0/lib/ocaml/5.5.0/site-lib/fmt -I /nix/store/firf7z8dj2i57mpqma4pwawbqimh6p24-ocaml5.5.0-eio-1.4/lib/ocaml/5.5.0/site-lib/eio -I /nix/store/firf7z8dj2i57mpqma4pwawbqimh6p24-ocaml5.5.0-eio-1.4/lib/ocaml/5.5.0/site-lib/eio/core -I /nix/store/firf7z8dj2i57mpqma4pwawbqimh6p24-ocaml5.5.0-eio-1.4/lib/ocaml/5.5.0/site-lib/eio/runtime_events -I /nix/store/firf7z8dj2i57mpqma4pwawbqimh6p24-ocaml5.5.0-eio-1.4/lib/ocaml/5.5.0/site-lib/eio/unix -I /nix/store/firf7z8dj2i57mpqma4pwawbqimh6p24-ocaml5.5.0-eio-1.4/lib/ocaml/5.5.0/site-lib/eio/utils -I /nix/store/hf1x2mk09f6ysfibvp6b0sbv592vjsbj-ocaml5.5.0-cstruct-6.2.0/lib/ocaml/5.5.0/site-lib/cstruct -I /nix/store/i9yfly5pkw4nc5d37vrdb8gbfph91k2w-ocaml5.5.0-seq-0.1/lib/ocaml/5.5.0/site-lib/seq -I /nix/store/j73vnhnhn6bfmncv0gbhd59c1d1v82xw-ocaml5.5.0-bigstringaf-0.10.0/lib/ocaml/5.5.0/site-lib/bigstringaf -I /nix/store/mcabri7a143mfkznk8vqgpy9sm6bw49c-ocaml5.5.0-mtime-2.1.0/lib/ocaml/5.5.0/site-lib/mtime -I /nix/store/mcabri7a143mfkznk8vqgpy9sm6bw49c-ocaml5.5.0-mtime-2.1.0/lib/ocaml/5.5.0/site-lib/mtime/clock -I /nix/store/n852i5mcq5xyjjdr2h7hrfb0lqi2cmjm-ocaml5.5.0-ssl-0.7.0/lib/ocaml/5.5.0/site-lib/ssl -I /nix/store/p1gb82anbkx4vqp8y22b8jpd4hilyx0s-ocaml5.5.0-optint-0.3.0/lib/ocaml/5.5.0/site-lib/optint -I /nix/store/rly04wzls1j21210ign9cb1s1mfp147l-ocaml5.5.0-psq-0.2.1/lib/ocaml/5.5.0/site-lib/psq -I /nix/store/xj4faag1bjvj2cw2apfy9yaab3y4sfd5-ocaml5.5.0-hmap-0.8.1/lib/ocaml/5.5.0/site-lib/hmap -I /nix/store/yrsgb16lbiyksxsvcglaiqn63hrkirlw-ocaml-5.5.0/lib/ocaml/runtime_events -I /nix/store/yrsgb16lbiyksxsvcglaiqn63hrkirlw-ocaml-5.5.0/lib/ocaml/threads -I /nix/store/yrsgb16lbiyksxsvcglaiqn63hrkirlw-ocaml-5.5.0/lib/ocaml/unix -cmi-file src/.eio_ssl.objs/byte/eio_ssl.cmi -no-alias-deps -o src/.eio_ssl.objs/byte/eio_ssl.cmo -c -impl src/eio_ssl.ml)
File &quot;src/eio_ssl.ml&quot;, line 250, characters 45-47:
250 |   let ops = Eio.Net.Pi.stream_socket (module Pi) in
                                                   ^^
Error: Signature mismatch:
       ...
       The value setsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
       The value getsockopt is required but not provided
       File &quot;lib_eio/net.mli&quot;, line 493, characters 12-35:
         Expected declaration
Done: 64% (22/34, 12 left) (jobs: 2)
                                    </pre>
