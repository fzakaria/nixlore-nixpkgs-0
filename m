From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-ptime: 5.1.0 -> 5.2.0
Date: Fri, 24 Oct 2025 09:00:17 +0000
Message-ID: <454520.c3441956843@nixpkgs.nixlore.dev>
In-Reply-To: <454520@nixpkgs.nixlore.dev>
References: <454520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454520#issuecomment-3441956843
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454520`
Commit: `c2ab1ba1f25cf34ae3a7b41e04d1a47dcbfa7389`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- ocamlPackages.http-mirage-client
- ocamlPackages.letsencrypt-mirage

  :white_check_mark: 23 packages built:

- nixpkgs-manual
- ocamlPackages.ca-certs-nss
- ocamlPackages.conduit-mirage
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage-ptime
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.plotkicadsch
- ocamlPackages.tls-mirage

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

Logs saved to `/nix/var/nix/builds/nix-62695-1154912014/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client/http-1.1.000.output&#x27;.
 ──────────────────────────────────────────────────────────────────────────────

Full test results in `/nix/var/nix/builds/nix-62695-1154912014/http-mirage-client-0.0.10/_build/default/test/_build/_tests/http-mirage-client&#x27;.
2 failures! in 0.000s. 2 tests run.
Done: 92% (13/14, 1 left) (jobs: 1)
                                   </pre>

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- nixpkgs-manual
- ocamlPackages.ca-certs-nss
- ocamlPackages.conduit-mirage
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.http-mirage-client
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.letsencrypt-mirage
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage-ptime
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.plotkicadsch
- ocamlPackages.tls-mirage
