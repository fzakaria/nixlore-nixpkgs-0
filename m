From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.domain-name: 0.4.1 -> 0.5.0
Date: Fri, 24 Oct 2025 13:22:50 +0000
Message-ID: <455216.c3443141227@nixpkgs.nixlore.dev>
In-Reply-To: <455216@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216#issuecomment-3443141227
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455216`
Commit: `d4b0ce2cfbda8fd46a274318e51596bacb2f6f34`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- comby
- ocamlPackages.bonsai
- ocamlPackages.dream-html
- ocamlPackages.minttea
- ocamlPackages.riot

  :x: 2 packages failed to build:

- ocamlPackages.http-mirage-client
- ocamlPackages.letsencrypt-mirage

  :white_check_mark: 102 packages built:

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
- ocamlPackages.tls-eio
- ocamlPackages.tls-lwt
- ocamlPackages.tls-mirage
- ocamlPackages.tuntap
- ocamlPackages.x509
- opam-publish
- seppo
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

Logs saved to `/nix/var/nix/builds/nix-84564-2303328171/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client/http-1.1.000.output&#x27;.
 ──────────────────────────────────────────────────────────────────────────────

Full test results in `/nix/var/nix/builds/nix-84564-2303328171/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client&#x27;.
2 failures! in 0.000s. 2 tests run.
Done: 92% (13/14, 1 left) (jobs: 1)
                                   </pre>
