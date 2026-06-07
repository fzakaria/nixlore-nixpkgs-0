From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: Fix on Darwin
Date: Sun, 07 Jun 2026 02:04:46 +0000
Message-ID: <528984.c4641110726@nixpkgs.nixlore.dev>
In-Reply-To: <528984@nixpkgs.nixlore.dev>
References: <528984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528984#issuecomment-4641110726
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528984`
Commit: [`5c4108db616f7ad5d701fe1513628a2ffda8fa66`](https://github.com/NixOS/nixpkgs/commit/5c4108db616f7ad5d701fe1513628a2ffda8fa66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c4108db616f7ad5d701fe1513628a2ffda8fa66..pull/528984/head))
Merge: [`02764a330cf1397819212f464ea071e377140f3e`](https://github.com/NixOS/nixpkgs/commit/02764a330cf1397819212f464ea071e377140f3e)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27079555719

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- coredns
- kuma
- kuma-experimental

---

coredns
<pre>Building subPackage ./plugin/tls
Building subPackage ./plugin/trace
Building subPackage ./plugin/transfer
Building subPackage ./plugin/tsig
Building subPackage ./plugin/view
Building subPackage ./plugin/whoami
Building subPackage ./request
Building subPackage ./test
buildPhase completed in 10 minutes 41 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
grpc://example.com.:53 on 127.0.0.1
quic://example.com.:53 on 127.0.0.1
--- FAIL: TestServerQUIC_ServeQUIC_TSIGBadSigSetsTsigStatus (0.26s)
    server_quic_test.go:521: quic.DialAddr() failed: write udp [::]:54624-&gt;127.0.0.1:53272: sendmsg: operation not permitted
--- FAIL: TestServerQUIC_ServeQUIC_TSIGValidSigLeavesTsigStatusNil (0.08s)
    server_quic_test.go:652: quic.DialAddr() failed: write udp [::]:59589-&gt;127.0.0.1:65312: sendmsg: operation not permitted
FAIL
FAIL	github.com/coredns/coredns/core/dnsserver	2.152s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- coredns
- kuma
- kuma-experimental

---

coredns
<pre>Building subPackage ./plugin/tls
Building subPackage ./plugin/trace
Building subPackage ./plugin/transfer
Building subPackage ./plugin/tsig
Building subPackage ./plugin/view
Building subPackage ./plugin/whoami
Building subPackage ./request
Building subPackage ./test
buildPhase completed in 1 minutes 39 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
grpc://example.com.:53 on 127.0.0.1
quic://example.com.:53 on 127.0.0.1
--- FAIL: TestServerQUIC_ServeQUIC_TSIGBadSigSetsTsigStatus (0.08s)
    server_quic_test.go:521: quic.DialAddr() failed: write udp [::]:55217-&gt;127.0.0.1:51011: sendmsg: operation not permitted
--- FAIL: TestServerQUIC_ServeQUIC_TSIGValidSigLeavesTsigStatusNil (0.06s)
    server_quic_test.go:652: quic.DialAddr() failed: write udp [::]:55546-&gt;127.0.0.1:49940: sendmsg: operation not permitted
FAIL
FAIL	github.com/coredns/coredns/core/dnsserver	0.677s
FAIL</pre>
