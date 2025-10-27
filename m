From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.domain-name: 0.4.1 -> 0.5.0
Date: Mon, 27 Oct 2025 19:44:06 +0000
Message-ID: <455216.c3453022996@nixpkgs.nixlore.dev>
In-Reply-To: <455216@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216#issuecomment-3453022996
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i rebased to latest master but the [ci failed](https://github.com/NixOS/nixpkgs/actions/runs/18853438880/job/53795321500?pr=455216#step:3:26), then i tried to close and reopen but still failing?

local build seem to work

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455216`
Commit: `1692ed589f13f01da84a148e25954a5febc336a0`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- comby
- ocamlPackages.bonsai
- ocamlPackages.dream-html
- ocamlPackages.minttea
- ocamlPackages.riot

  :white_check_mark: 104 packages built:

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
