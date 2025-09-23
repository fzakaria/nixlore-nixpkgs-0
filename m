From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate: 0.52.0 -> 0.53.0
Date: Tue, 23 Sep 2025 14:04:28 +0000
Message-ID: <439588.c3324167365@nixpkgs.nixlore.dev>
In-Reply-To: <439588@nixpkgs.nixlore.dev>
References: <439588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439588#issuecomment-3324167365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439588`
Commit: `bfe339a1ed564dd144dee3299946ec8398c96b87`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gate

---

Error logs: `x86_64-linux`

gate
<pre>Building subPackage ./pkg/version
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	go.minekube.com/gate/pkg/edition/java/auth	0.004s
ok  	go.minekube.com/gate/pkg/edition/java/config	0.004s
ok  	go.minekube.com/gate/pkg/edition/java/internal/protoutil	0.004s
ok  	go.minekube.com/gate/pkg/edition/java/lite	0.004s
ok  	go.minekube.com/gate/pkg/edition/java/ping	0.004s
ok  	go.minekube.com/gate/pkg/edition/java/proto/nbtconv	0.004s
--- FAIL: TestPackets (0.01s)
    packet_test.go:319:
        	Error Trace:	/build/source/pkg/edition/java/proto/packet/packet_test.go:350
        	            				/build/source/pkg/edition/java/proto/packet/packet_test.go:319
        	Error:      	Received unexpected error:
        	            	error decoding binary tag: nbt: fail to decode tag &quot;&quot;: unexpected TAG_End
        	Test:       	TestPackets
        	Messages:   	Type: packet.DialogShow, Direction: ServerBound, Version: 1.7.2-1.7.5, Note: a decode from bufA1
FAIL
FAIL	go.minekube.com/gate/pkg/edition/java/proto/packet	0.091s
FAIL</pre>
