From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grype: 0.108.0 -> 0.111.1
Date: Mon, 27 Apr 2026 13:29:26 +0000
Message-ID: <513995.c4327357847@nixpkgs.nixlore.dev>
In-Reply-To: <513995@nixpkgs.nixlore.dev>
References: <513995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513995#issuecomment-4327357847
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513995`
Commit: [`ab3c38bdf5f2a3092e43bc1badb523f29a83c2f2`](https://github.com/NixOS/nixpkgs/commit/ab3c38bdf5f2a3092e43bc1badb523f29a83c2f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab3c38bdf5f2a3092e43bc1badb523f29a83c2f2..pull/513995/head))
Merge: [`90dff507f6fb9f708b8d50c4eebd4fe75d9091a7`](https://github.com/NixOS/nixpkgs/commit/90dff507f6fb9f708b8d50c4eebd4fe75d9091a7)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/24996850581

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>--- FAIL: Test_defaultHTTPClientHasCert (0.81s)
    --- FAIL: Test_defaultHTTPClientHasCert/should_use_single_custom_cert (0.81s)
        curator_test.go:137: Generating Key/Cert Fixture
        curator_test.go:165: out: ./generate-x509-cert-pair.sh
        curator_test.go:165: err: ++ hostname
        curator_test.go:165: err: ++ sed &#x27;s/[&#x27;\&#x27;&#x27;&#x27;\&#x27;&#x27;]/&#x27;\&#x27;&#x27;/g&#x27;
        curator_test.go:165: err: ++ sed &#x27;s/[^a-zA-Z0-9.-]/-/g&#x27;
        curator_test.go:165: err: + HOSTNAME=sat12-dp146-42fc911f-be07-4fc5-8bf5-5ed16efd1274-1A0D5F27603C.local
        curator_test.go:165: err: + openssl genrsa -out server.key 2048
        curator_test.go:165: err: + openssl req -new -x509 -sha256 -key server.key -out server.crt -days 3650 -reqexts SAN -extensions SAN -config /dev/fd/63 -subj /C=US/ST=Test/L=Test/O=Test/CN=sat12-dp146-42fc911f-be07-4fc5-8bf5-5ed16efd1274-1A0D5F27603C.local.local
        curator_test.go:165: err: ++ cat /etc/ssl/openssl.cnf /dev/fd/63
        curator_test.go:165: err: +++ printf &#x27;[SAN]\nsubjectAltName=DNS:sat12-dp146-42fc911f-be07-4fc5-8bf5-5ed16efd1274-1A0D5F27603C.local.local&#x27;
        curator_test.go:165: err: cat: /etc/ssl/openssl.cnf: Operation not permitted
        curator_test.go:165: err: 0092DD0202000000:error:06800097:asn1 encoding routines:ASN1_mbstring_ncopy:string too long:crypto/asn1/a_mbstr.c:115:maxsize=64
        curator_test.go:165: err: req: Error adding subject name attribute &quot;/CN=sat12-dp146-42fc911f-be07-4fc5-8bf5-5ed16efd1274-1A0D5F27603C.local.local&quot;
        curator_test.go:165: err: make: *** [Makefile:25: server.crt] Error 1
        curator_test.go:181: failed to generate fixture: rc=2
FAIL
FAIL	github.com/anchore/grype/grype/db/v5/distribution	5.661s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>--- FAIL: Test_defaultHTTPClientHasCert (0.09s)
    --- FAIL: Test_defaultHTTPClientHasCert/should_use_single_custom_cert (0.09s)
        curator_test.go:137: Generating Key/Cert Fixture
        curator_test.go:165: out: ./generate-x509-cert-pair.sh
        curator_test.go:165: err: ++ hostname
        curator_test.go:165: err: ++ sed &#x27;s/[&#x27;\&#x27;&#x27;&#x27;\&#x27;&#x27;]/&#x27;\&#x27;&#x27;/g&#x27;
        curator_test.go:165: err: ++ sed &#x27;s/[^a-zA-Z0-9.-]/-/g&#x27;
        curator_test.go:165: err: + HOSTNAME=sjc20-bb660-ae510f5e-0a65-4d0f-9aa8-ae13c9798a8f-C24B20E0A703.local
        curator_test.go:165: err: + openssl genrsa -out server.key 2048
        curator_test.go:165: err: + openssl req -new -x509 -sha256 -key server.key -out server.crt -days 3650 -reqexts SAN -extensions SAN -config /dev/fd/63 -subj /C=US/ST=Test/L=Test/O=Test/CN=sjc20-bb660-ae510f5e-0a65-4d0f-9aa8-ae13c9798a8f-C24B20E0A703.local.local
        curator_test.go:165: err: ++ cat /etc/ssl/openssl.cnf /dev/fd/63
        curator_test.go:165: err: +++ printf &#x27;[SAN]\nsubjectAltName=DNS:sjc20-bb660-ae510f5e-0a65-4d0f-9aa8-ae13c9798a8f-C24B20E0A703.local.local&#x27;
        curator_test.go:165: err: cat: /etc/ssl/openssl.cnf: Operation not permitted
        curator_test.go:165: err: 40A29BFF01000000:error:06800097:asn1 encoding routines:ASN1_mbstring_ncopy:string too long:crypto/asn1/a_mbstr.c:115:maxsize=64
        curator_test.go:165: err: req: Error adding subject name attribute &quot;/CN=sjc20-bb660-ae510f5e-0a65-4d0f-9aa8-ae13c9798a8f-C24B20E0A703.local.local&quot;
        curator_test.go:165: err: make: *** [Makefile:25: server.crt] Error 1
        curator_test.go:181: failed to generate fixture: rc=2
FAIL
FAIL	github.com/anchore/grype/grype/db/v5/distribution	1.796s
FAIL</pre>
