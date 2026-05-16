From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto-rng: fix tests on x86_64-darwin
Date: Sat, 16 May 2026 19:55:12 +0000
Message-ID: <521056.c4467947133@nixpkgs.nixlore.dev>
In-Reply-To: <521056@nixpkgs.nixlore.dev>
References: <521056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521056#issuecomment-4467947133
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#521056](https://github.com/NixOS/nixpkgs/pull/521056)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521056`
Commit: [`1bcf9b24d8b601c4feafb4ef5e8d2dab34cb85f3`](https://github.com/NixOS/nixpkgs/commit/1bcf9b24d8b601c4feafb4ef5e8d2dab34cb85f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bcf9b24d8b601c4feafb4ef5e8d2dab34cb85f3..pull/521056/head))
Merge: [`0c7898dc47cf18aad46344bde1c250d173ac2866`](https://github.com/NixOS/nixpkgs/commit/0c7898dc47cf18aad46344bde1c250d173ac2866)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/25970458706

---
### `x86_64-linux`

  :white_check_mark: 81 packages built:

- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- gradescope-submit
- jackline
- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.ca-certs (ocamlPackages_latest.ca-certs)
- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.cohttp-eio (ocamlPackages_latest.cohttp-eio)
- ocamlPackages.cohttp-lwt-unix (ocamlPackages_latest.cohttp-lwt-unix)
- ocamlPackages.conduit-lwt-unix (ocamlPackages_latest.conduit-lwt-unix)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.curly (ocamlPackages_latest.curly)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client (ocamlPackages_latest.dns-client)
- ocamlPackages.dns-client-lwt (ocamlPackages_latest.dns-client-lwt)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dnssec (ocamlPackages_latest.dnssec)
- ocamlPackages.dream (ocamlPackages_latest.dream)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)
- ocamlPackages.eliom (ocamlPackages_latest.eliom)
- ocamlPackages.get-activity (ocamlPackages_latest.get-activity)
- ocamlPackages.get-activity-lib (ocamlPackages_latest.get-activity-lib)
- ocamlPackages.git (ocamlPackages_latest.git)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.github-unix (ocamlPackages_latest.github-unix)
- ocamlPackages.gitlab-unix (ocamlPackages_latest.gitlab-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.graphql-cohttp (ocamlPackages_latest.graphql-cohttp)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.jose (ocamlPackages_latest.jose)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ocamlPackages.letsencrypt (ocamlPackages_latest.letsencrypt)
- ocamlPackages.letsencrypt-app (ocamlPackages_latest.letsencrypt-app)
- ocamlPackages.letsencrypt-dns (ocamlPackages_latest.letsencrypt-dns)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-crypto-ec (ocamlPackages_latest.mirage-crypto-ec)
- ocamlPackages.mirage-crypto-pk (ocamlPackages_latest.mirage-crypto-pk)
- ocamlPackages.mirage-crypto-rng (ocamlPackages_latest.mirage-crypto-rng)
- ocamlPackages.mirage-crypto-rng-miou-unix (ocamlPackages_latest.mirage-crypto-rng-miou-unix)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.ocsigen-toolkit (ocamlPackages_latest.ocsigen-toolkit)
- ocamlPackages.ocsigen_server (ocamlPackages_latest.ocsigen_server)
- ocamlPackages.ocsipersist-pgsql-config (ocamlPackages_latest.ocsipersist-pgsql-config)
- ocamlPackages.ocsipersist-sqlite-config (ocamlPackages_latest.ocsipersist-sqlite-config)
- ocamlPackages.oidc (ocamlPackages_latest.oidc)
- ocamlPackages.otr (ocamlPackages_latest.otr)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.prometheus-app (ocamlPackages_latest.prometheus-app)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.telegraml (ocamlPackages_latest.telegraml)
- ocamlPackages.tls (ocamlPackages_latest.tls)
- ocamlPackages.tls-async (ocamlPackages_latest.tls-async)
- ocamlPackages.tls-eio (ocamlPackages_latest.tls-eio)
- ocamlPackages.tls-lwt (ocamlPackages_latest.tls-lwt)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.tls-mirage (ocamlPackages_latest.tls-mirage)
- ocamlPackages.x509 (ocamlPackages_latest.x509)
- opam-publish
- seppo
- slipshow

---
### `aarch64-linux`

  :white_check_mark: 80 packages built:

- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- gradescope-submit
- jackline
- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.ca-certs (ocamlPackages_latest.ca-certs)
- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.cohttp-eio (ocamlPackages_latest.cohttp-eio)
- ocamlPackages.cohttp-lwt-unix (ocamlPackages_latest.cohttp-lwt-unix)
- ocamlPackages.conduit-lwt-unix (ocamlPackages_latest.conduit-lwt-unix)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.curly (ocamlPackages_latest.curly)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client (ocamlPackages_latest.dns-client)
- ocamlPackages.dns-client-lwt (ocamlPackages_latest.dns-client-lwt)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dnssec (ocamlPackages_latest.dnssec)
- ocamlPackages.dream (ocamlPackages_latest.dream)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)
- ocamlPackages.eliom (ocamlPackages_latest.eliom)
- ocamlPackages.get-activity (ocamlPackages_latest.get-activity)
- ocamlPackages.get-activity-lib (ocamlPackages_latest.get-activity-lib)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.github-unix (ocamlPackages_latest.github-unix)
- ocamlPackages.gitlab-unix (ocamlPackages_latest.gitlab-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.graphql-cohttp (ocamlPackages_latest.graphql-cohttp)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.jose (ocamlPackages_latest.jose)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ocamlPackages.letsencrypt (ocamlPackages_latest.letsencrypt)
- ocamlPackages.letsencrypt-app (ocamlPackages_latest.letsencrypt-app)
- ocamlPackages.letsencrypt-dns (ocamlPackages_latest.letsencrypt-dns)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-crypto-ec (ocamlPackages_latest.mirage-crypto-ec)
- ocamlPackages.mirage-crypto-pk (ocamlPackages_latest.mirage-crypto-pk)
- ocamlPackages.mirage-crypto-rng (ocamlPackages_latest.mirage-crypto-rng)
- ocamlPackages.mirage-crypto-rng-miou-unix (ocamlPackages_latest.mirage-crypto-rng-miou-unix)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.ocsigen-toolkit (ocamlPackages_latest.ocsigen-toolkit)
- ocamlPackages.ocsigen_server (ocamlPackages_latest.ocsigen_server)
- ocamlPackages.ocsipersist-pgsql-config (ocamlPackages_latest.ocsipersist-pgsql-config)
- ocamlPackages.ocsipersist-sqlite-config (ocamlPackages_latest.ocsipersist-sqlite-config)
- ocamlPackages.oidc (ocamlPackages_latest.oidc)
- ocamlPackages.otr (ocamlPackages_latest.otr)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.prometheus-app (ocamlPackages_latest.prometheus-app)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.telegraml (ocamlPackages_latest.telegraml)
- ocamlPackages.tls (ocamlPackages_latest.tls)
- ocamlPackages.tls-async (ocamlPackages_latest.tls-async)
- ocamlPackages.tls-eio (ocamlPackages_latest.tls-eio)
- ocamlPackages.tls-lwt (ocamlPackages_latest.tls-lwt)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.tls-mirage (ocamlPackages_latest.tls-mirage)
- ocamlPackages.x509 (ocamlPackages_latest.x509)
- opam-publish
- seppo
- slipshow

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- jackline
- ocamlPackages.cohttp-eio (ocamlPackages_latest.cohttp-eio)

  :white_check_mark: 75 packages built:

- gradescope-submit
- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.ca-certs (ocamlPackages_latest.ca-certs)
- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.cohttp-lwt-unix (ocamlPackages_latest.cohttp-lwt-unix)
- ocamlPackages.conduit-lwt-unix (ocamlPackages_latest.conduit-lwt-unix)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client (ocamlPackages_latest.dns-client)
- ocamlPackages.dns-client-lwt (ocamlPackages_latest.dns-client-lwt)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dnssec (ocamlPackages_latest.dnssec)
- ocamlPackages.dream (ocamlPackages_latest.dream)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)
- ocamlPackages.eliom (ocamlPackages_latest.eliom)
- ocamlPackages.git (ocamlPackages_latest.git)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.github-unix (ocamlPackages_latest.github-unix)
- ocamlPackages.gitlab-unix (ocamlPackages_latest.gitlab-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.graphql-cohttp (ocamlPackages_latest.graphql-cohttp)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.jose (ocamlPackages_latest.jose)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ocamlPackages.letsencrypt (ocamlPackages_latest.letsencrypt)
- ocamlPackages.letsencrypt-app (ocamlPackages_latest.letsencrypt-app)
- ocamlPackages.letsencrypt-dns (ocamlPackages_latest.letsencrypt-dns)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-crypto-ec (ocamlPackages_latest.mirage-crypto-ec)
- ocamlPackages.mirage-crypto-pk (ocamlPackages_latest.mirage-crypto-pk)
- ocamlPackages.mirage-crypto-rng (ocamlPackages_latest.mirage-crypto-rng)
- ocamlPackages.mirage-crypto-rng-miou-unix (ocamlPackages_latest.mirage-crypto-rng-miou-unix)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.ocsigen-toolkit (ocamlPackages_latest.ocsigen-toolkit)
- ocamlPackages.ocsigen_server (ocamlPackages_latest.ocsigen_server)
- ocamlPackages.ocsipersist-pgsql-config (ocamlPackages_latest.ocsipersist-pgsql-config)
- ocamlPackages.ocsipersist-sqlite-config (ocamlPackages_latest.ocsipersist-sqlite-config)
- ocamlPackages.oidc (ocamlPackages_latest.oidc)
- ocamlPackages.otr (ocamlPackages_latest.otr)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.prometheus-app (ocamlPackages_latest.prometheus-app)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.telegraml (ocamlPackages_latest.telegraml)
- ocamlPackages.tls (ocamlPackages_latest.tls)
- ocamlPackages.tls-async (ocamlPackages_latest.tls-async)
- ocamlPackages.tls-eio (ocamlPackages_latest.tls-eio)
- ocamlPackages.tls-lwt (ocamlPackages_latest.tls-lwt)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.tls-mirage (ocamlPackages_latest.tls-mirage)
- ocamlPackages.x509 (ocamlPackages_latest.x509)
- opam-publish
- seppo
- slipshow

---

Error logs: `x86_64-darwin`

ocamlPackages.cohttp-eio
<pre>
Done: 94% (99/105, 6 left, 1 failed) (jobs: 3)

Done: 95% (100/105, 5 left, 1 failed) (jobs: 3)

Done: 96% (102/106, 4 left, 1 failed) (jobs: 2)

Done: 97% (103/106, 3 left, 1 failed) (jobs: 2)

Done: 98% (105/107, 2 left, 1 failed) (jobs: 1)

Done: 98% (106/108, 2 left, 1 failed) (jobs: 1)

File &quot;cohttp-eio/tests/dune&quot;, line 2, characters 7-11:
2 |  (name test)
           ^^^^
(cd _build/default/cohttp-eio/tests &amp;&amp; ./test.exe)
Fatal error: exception Unix.Unix_error(Unix.EPERM, &quot;bind&quot;, &quot;&quot;)
Done: 98% (106/108, 2 left, 1 failed) (jobs: 1)
                                               </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ocamlPackages.cohttp-eio (ocamlPackages_latest.cohttp-eio)

  :white_check_mark: 75 packages built:

- gradescope-submit
- jackline
- ocamlPackages.awa (ocamlPackages_latest.awa)
- ocamlPackages.awa-mirage (ocamlPackages_latest.awa-mirage)
- ocamlPackages.ca-certs (ocamlPackages_latest.ca-certs)
- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.cohttp-lwt-unix (ocamlPackages_latest.cohttp-lwt-unix)
- ocamlPackages.conduit-lwt-unix (ocamlPackages_latest.conduit-lwt-unix)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client (ocamlPackages_latest.dns-client)
- ocamlPackages.dns-client-lwt (ocamlPackages_latest.dns-client-lwt)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dnssec (ocamlPackages_latest.dnssec)
- ocamlPackages.dream (ocamlPackages_latest.dream)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)
- ocamlPackages.eliom (ocamlPackages_latest.eliom)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.github-unix (ocamlPackages_latest.github-unix)
- ocamlPackages.gitlab-unix (ocamlPackages_latest.gitlab-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.graphql-cohttp (ocamlPackages_latest.graphql-cohttp)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.jose (ocamlPackages_latest.jose)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ocamlPackages.letsencrypt (ocamlPackages_latest.letsencrypt)
- ocamlPackages.letsencrypt-app (ocamlPackages_latest.letsencrypt-app)
- ocamlPackages.letsencrypt-dns (ocamlPackages_latest.letsencrypt-dns)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.letters (ocamlPackages_latest.letters)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-crypto-ec (ocamlPackages_latest.mirage-crypto-ec)
- ocamlPackages.mirage-crypto-pk (ocamlPackages_latest.mirage-crypto-pk)
- ocamlPackages.mirage-crypto-rng (ocamlPackages_latest.mirage-crypto-rng)
- ocamlPackages.mirage-crypto-rng-miou-unix (ocamlPackages_latest.mirage-crypto-rng-miou-unix)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.ocsigen-toolkit (ocamlPackages_latest.ocsigen-toolkit)
- ocamlPackages.ocsigen_server (ocamlPackages_latest.ocsigen_server)
- ocamlPackages.ocsipersist-pgsql-config (ocamlPackages_latest.ocsipersist-pgsql-config)
- ocamlPackages.ocsipersist-sqlite-config (ocamlPackages_latest.ocsipersist-sqlite-config)
- ocamlPackages.oidc (ocamlPackages_latest.oidc)
- ocamlPackages.otr (ocamlPackages_latest.otr)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.prometheus-app (ocamlPackages_latest.prometheus-app)
- ocamlPackages.sendmail (ocamlPackages_latest.sendmail)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.telegraml (ocamlPackages_latest.telegraml)
- ocamlPackages.tls (ocamlPackages_latest.tls)
- ocamlPackages.tls-async (ocamlPackages_latest.tls-async)
- ocamlPackages.tls-eio (ocamlPackages_latest.tls-eio)
- ocamlPackages.tls-lwt (ocamlPackages_latest.tls-lwt)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.tls-mirage (ocamlPackages_latest.tls-mirage)
- ocamlPackages.x509 (ocamlPackages_latest.x509)
- opam-publish
- seppo
- slipshow

---

Error logs: `aarch64-darwin`

ocamlPackages.cohttp-eio
<pre>
Done: 85% (90/105, 15 left, 1 failed) (jobs: 3)

Done: 91% (96/105, 9 left, 1 failed) (jobs: 3)

Done: 92% (97/105, 8 left, 1 failed) (jobs: 3)

Done: 93% (98/105, 7 left, 1 failed) (jobs: 3)

Done: 94% (99/105, 6 left, 1 failed) (jobs: 3)

Done: 96% (101/105, 4 left, 1 failed) (jobs: 3)

File &quot;cohttp-eio/tests/dune&quot;, line 2, characters 7-11:
2 |  (name test)
           ^^^^
(cd _build/default/cohttp-eio/tests &amp;&amp; ./test.exe)
Fatal error: exception Unix.Unix_error(Unix.EPERM, &quot;bind&quot;, &quot;&quot;)
Done: 96% (101/105, 4 left, 1 failed) (jobs: 3)
                                               </pre>
