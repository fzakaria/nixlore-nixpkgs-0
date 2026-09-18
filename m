From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Fri, 18 Sep 2026 12:32:25 +0000
Message-ID: <559923.c5730030281@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#issuecomment-5730030281
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#559923](https://github.com/NixOS/nixpkgs/pull/559923)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 559923`
Commit: [`42485335309c2d30b0be8a76dfbf60c95c93f844`](https://github.com/NixOS/nixpkgs/commit/42485335309c2d30b0be8a76dfbf60c95c93f844) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42485335309c2d30b0be8a76dfbf60c95c93f844..pull/559923/head))
Merge: [`255c2efd62a4d980ecf006975b6debc872695a47`](https://github.com/NixOS/nixpkgs/commit/255c2efd62a4d980ecf006975b6debc872695a47)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/35344251560

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dnsvizor

  :white_check_mark: 15 packages built:

- ocamlPackages.charrua (ocamlPackages_latest.charrua)
- ocamlPackages.charrua-server (ocamlPackages_latest.charrua-server)
- ocamlPackages.mirage (ocamlPackages_latest.mirage)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-kv-mem (ocamlPackages_latest.mirage-kv-mem)
- ocamlPackages.mirage-net-solo5 (ocamlPackages_latest.mirage-net-solo5)
- ocamlPackages.mirage-net-xen (ocamlPackages_latest.mirage-net-xen)
- ocamlPackages.mirage-runtime (ocamlPackages_latest.mirage-runtime)
- ocamlPackages.mirage-solo5 (ocamlPackages_latest.mirage-solo5)
- ocamlPackages.mirage-unix (ocamlPackages_latest.mirage-unix)
- ocamlPackages.mirage-xen (ocamlPackages_latest.mirage-xen)
- ocamlPackages.mirage.dev (ocamlPackages_latest.mirage.dev)
- ocamlPackages.netchannel (ocamlPackages_latest.netchannel)
- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)

---

Error logs: `x86_64-linux`

dnsvizor
<pre>
Done: 88% (91/103, 12 left) (jobs: 4)

Done: 89% (92/103, 11 left) (jobs: 4)

Done: 90% (93/103, 10 left) (jobs: 4)

Context: solo5
File &quot;unikernel.ml&quot;, line 24, characters 50-60:
24 |       [ Relative_distinguished_name.singleton (CN &quot;DNSvizor&quot;) ]
                                                       ^^^^^^^^^^
Error: This constant has type string but an expression was expected of type
         X509.Distinguished_name.Common_name.t
Done: 90% (93/103, 10 left) (jobs: 4)

Done: 90% (93/103, 10 left, 1 failed) (jobs: 3)

Done: 92% (95/103, 8 left, 1 failed) (jobs: 1)

make: *** [Makefile:57: build] Error 1</pre>

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- ocamlPackages.charrua (ocamlPackages_latest.charrua)
- ocamlPackages.charrua-server (ocamlPackages_latest.charrua-server)
- ocamlPackages.mirage (ocamlPackages_latest.mirage)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-kv-mem (ocamlPackages_latest.mirage-kv-mem)
- ocamlPackages.mirage-net-xen (ocamlPackages_latest.mirage-net-xen)
- ocamlPackages.mirage-runtime (ocamlPackages_latest.mirage-runtime)
- ocamlPackages.mirage-unix (ocamlPackages_latest.mirage-unix)
- ocamlPackages.mirage-xen (ocamlPackages_latest.mirage-xen)
- ocamlPackages.mirage.dev (ocamlPackages_latest.mirage.dev)
- ocamlPackages.netchannel (ocamlPackages_latest.netchannel)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- ocamlPackages.charrua (ocamlPackages_latest.charrua)
- ocamlPackages.charrua-server (ocamlPackages_latest.charrua-server)
- ocamlPackages.mirage (ocamlPackages_latest.mirage)
- ocamlPackages.mirage-crypto-rng-mirage (ocamlPackages_latest.mirage-crypto-rng-mirage)
- ocamlPackages.mirage-kv-mem (ocamlPackages_latest.mirage-kv-mem)
- ocamlPackages.mirage-net-xen (ocamlPackages_latest.mirage-net-xen)
- ocamlPackages.mirage-runtime (ocamlPackages_latest.mirage-runtime)
- ocamlPackages.mirage-unix (ocamlPackages_latest.mirage-unix)
- ocamlPackages.mirage-xen (ocamlPackages_latest.mirage-xen)
- ocamlPackages.mirage.dev (ocamlPackages_latest.mirage.dev)
- ocamlPackages.netchannel (ocamlPackages_latest.netchannel)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)
