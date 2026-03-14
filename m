From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.71 -> 0.107.73
Date: Sat, 14 Mar 2026 17:08:30 +0000
Message-ID: <498634.c4060901293@nixpkgs.nixlore.dev>
In-Reply-To: <498634@nixpkgs.nixlore.dev>
References: <498634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498634#issuecomment-4060901293
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498634`
Commit: `9e1cc056207e0d6ca2eb9222f60065fa6680b810`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- adguardhome

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

adguardhome
<pre>            	Error Trace:	/nix/var/nix/builds/nix-52032-1204909631/source/internal/aghnet/net_internal_test.go:180
            	Error:      	Received unexpected error:
            	            	listen udp 127.0.0.1:0: bind: operation not permitted
            	Test:       	TestCheckPort/udp_bound
    --- FAIL: TestCheckPort/can_bind (0.00s)
        net_internal_test.go:201:
            	Error Trace:	/nix/var/nix/builds/nix-52032-1204909631/source/internal/aghnet/net_internal_test.go:201
            	Error:      	Received unexpected error:
            	            	listen udp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestCheckPort/can_bind
--- FAIL: TestIsAddrInUse (0.00s)
    --- FAIL: TestIsAddrInUse/addr_in_use (0.00s)
        net_internal_test.go:263:
            	Error Trace:	/nix/var/nix/builds/nix-52032-1204909631/source/internal/aghnet/net_internal_test.go:263
            	Error:      	Received unexpected error:
            	            	listen tcp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestIsAddrInUse/addr_in_use
FAIL
FAIL	github.com/AdguardTeam/AdGuardHome/internal/aghnet	0.177s
FAIL</pre>
