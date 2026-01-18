From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: 0.1.5 -> 0.1.6
Date: Sun, 18 Jan 2026 07:07:21 +0000
Message-ID: <481240.c3764998055@nixpkgs.nixlore.dev>
In-Reply-To: <481240@nixpkgs.nixlore.dev>
References: <481240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481240#issuecomment-3764998055
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481240`
Commit: [`a643634bfe9510bdbd863f5f2d5c282442f7f472`](https://github.com/NixOS/nixpkgs/commit/a643634bfe9510bdbd863f5f2d5c282442f7f472) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a643634bfe9510bdbd863f5f2d5c282442f7f472..pull/481240/head))
Merge: [`1e5ba7fea3e4bd4461d949e2064acf33eeede674`](https://github.com/NixOS/nixpkgs/commit/1e5ba7fea3e4bd4461d949e2064acf33eeede674)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/21107627200

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tsshd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tsshd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `x86_64-darwin`

tsshd
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tsshd
Building subPackage ./tsshd
buildPhase completed in 1 minutes 16 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestKCP_PassSaltValidation (0.01s)
    kcp_test.go:41: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestKCP_OOB (0.00s)
    kcp_test.go:172: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_InitialPacketSize (0.00s)
    quic_test.go:125: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_RespectMTU (0.00s)
    quic_test.go:194: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_CertValidation (0.00s)
    quic_test.go:395: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/trzsz/tsshd/tsshd	1.433s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `aarch64-darwin`

tsshd
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tsshd
Building subPackage ./tsshd
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestKCP_PassSaltValidation (0.00s)
    kcp_test.go:41: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestKCP_OOB (0.00s)
    kcp_test.go:172: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_InitialPacketSize (0.00s)
    quic_test.go:125: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_RespectMTU (0.00s)
    quic_test.go:194: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestQUIC_CertValidation (0.00s)
    quic_test.go:395: failed to listen on UDP address &quot;127.0.0.1:0&quot;: listen udp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/trzsz/tsshd/tsshd	0.672s
FAIL</pre>
