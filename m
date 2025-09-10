From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Wed, 10 Sep 2025 17:24:27 +0000
Message-ID: <441759.c3275842697@nixpkgs.nixlore.dev>
In-Reply-To: <441759@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#issuecomment-3275842697
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441759`
Commit: [`cad766b9eaf1d694c0215365d502f0b4a33836f6`](https://github.com/NixOS/nixpkgs/commit/cad766b9eaf1d694c0215365d502f0b4a33836f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cad766b9eaf1d694c0215365d502f0b4a33836f6..pull/441759/head))
Merge: [`50aace5da21a1e98902c54b75fcb17416ba5da61`](https://github.com/NixOS/nixpkgs/commit/50aace5da21a1e98902c54b75fcb17416ba5da61)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17621317810

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `x86_64-darwin`

mieru
<pre>ok  	github.com/enfein/mieru/v3/pkg/appctl	0.835s
ok  	github.com/enfein/mieru/v3/pkg/cipher	0.591s
ok  	github.com/enfein/mieru/v3/pkg/common	0.440s
ok  	github.com/enfein/mieru/v3/pkg/congestion	1.561s
ok  	github.com/enfein/mieru/v3/pkg/deque	0.400s
ok  	github.com/enfein/mieru/v3/pkg/log	0.405s
ok  	github.com/enfein/mieru/v3/pkg/mathext	0.376s
ok  	github.com/enfein/mieru/v3/pkg/metrics	2.137s
--- FAIL: TestIPv4TCPUnderlay (0.01s)
    mux_test.go:100: common.UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestIPv6TCPUnderlay (0.00s)
    mux_test.go:132: common.UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestIPv4UDPUnderlay (0.00s)
    mux_test.go:164: common.UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
--- FAIL: TestIPv6UDPUnderlay (0.00s)
    mux_test.go:196: common.UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
Initializing server multiplexer
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/protocol	1.387s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>ok  	github.com/enfein/mieru/v3/pkg/appctl	0.026s
ok  	github.com/enfein/mieru/v3/pkg/cipher	0.076s
ok  	github.com/enfein/mieru/v3/pkg/common	0.007s
ok  	github.com/enfein/mieru/v3/pkg/congestion	1.097s
ok  	github.com/enfein/mieru/v3/pkg/deque	0.005s
ok  	github.com/enfein/mieru/v3/pkg/log	0.005s
ok  	github.com/enfein/mieru/v3/pkg/mathext	0.005s
ok  	github.com/enfein/mieru/v3/pkg/metrics	1.372s
--- FAIL: TestIPv4TCPUnderlay (0.00s)
    mux_test.go:100: common.UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestIPv6TCPUnderlay (0.00s)
    mux_test.go:132: common.UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestIPv4UDPUnderlay (0.00s)
    mux_test.go:164: common.UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
--- FAIL: TestIPv6UDPUnderlay (0.00s)
    mux_test.go:196: common.UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
Initializing server multiplexer
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/protocol	0.865s
FAIL</pre>
