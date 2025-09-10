From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Wed, 10 Sep 2025 13:10:04 +0000
Message-ID: <441759.c3274916581@nixpkgs.nixlore.dev>
In-Reply-To: <441759@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#issuecomment-3274916581
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441759`
Commit: [`656d03b48ef32d63110f46a4fa0a23dbf2e35787`](https://github.com/NixOS/nixpkgs/commit/656d03b48ef32d63110f46a4fa0a23dbf2e35787) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/656d03b48ef32d63110f46a4fa0a23dbf2e35787..pull/441759/head))
Merge: [`83695ba4a96601134b0c24ef0768779b85bdb61a`](https://github.com/NixOS/nixpkgs/commit/83695ba4a96601134b0c24ef0768779b85bdb61a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17614544451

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
<pre>Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
buildPhase completed in 1 minutes 6 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/enfein/mieru/v3/apis/common	0.448s
ok  	github.com/enfein/mieru/v3/apis/model	0.358s
ok  	github.com/enfein/mieru/v3/pkg/appctl	0.883s
ok  	github.com/enfein/mieru/v3/pkg/cipher	0.708s
--- FAIL: TestUnusedTCPPort (0.01s)
    pick_port_test.go:27: UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestUnusedUDPPort (0.00s)
    pick_port_test.go:40: UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/common	0.416s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>Building subPackage ./pkg/version/updater
Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/enfein/mieru/v3/apis/common	0.016s
ok  	github.com/enfein/mieru/v3/apis/model	0.006s
ok  	github.com/enfein/mieru/v3/pkg/appctl	0.033s
ok  	github.com/enfein/mieru/v3/pkg/cipher	0.084s
--- FAIL: TestUnusedTCPPort (0.00s)
    pick_port_test.go:27: UnusedTCPPort() failed: net.Listen() failed: listen tcp :0: bind: operation not permitted
--- FAIL: TestUnusedUDPPort (0.00s)
    pick_port_test.go:40: UnusedUDPPort() failed: net.ListenPacket() failed: listen udp :0: bind: operation not permitted
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/common	0.007s
FAIL</pre>
