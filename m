From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.63 -> 0.107.64
Date: Mon, 18 Aug 2025 09:54:47 +0000
Message-ID: <433133.c3195976540@nixpkgs.nixlore.dev>
In-Reply-To: <433133@nixpkgs.nixlore.dev>
References: <433133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433133#issuecomment-3195976540
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433133`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/17037017357

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adguardhome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adguardhome

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adguardhome

---

Error logs: `x86_64-darwin`

adguardhome
<pre>            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-4744-4207060542/source/internal/aghnet/net_internal_test.go:203
            	Error:      	Received unexpected error:
            	            	listen udp 127.0.0.1:0: bind: operation not permitted
            	Test:       	TestCheckPort/udp_bound
    --- FAIL: TestCheckPort/can_bind (0.00s)
        net_internal_test.go:224:
            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-4744-4207060542/source/internal/aghnet/net_internal_test.go:224
            	Error:      	Received unexpected error:
            	            	listen udp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestCheckPort/can_bind
--- FAIL: TestIsAddrInUse (0.00s)
    --- FAIL: TestIsAddrInUse/addr_in_use (0.00s)
        net_internal_test.go:286:
            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-4744-4207060542/source/internal/aghnet/net_internal_test.go:286
            	Error:      	Received unexpected error:
            	            	listen tcp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestIsAddrInUse/addr_in_use
FAIL
FAIL	github.com/AdguardTeam/AdGuardHome/internal/aghnet	0.443s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adguardhome

---

Error logs: `aarch64-darwin`

adguardhome
<pre>            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-2514-2567479977/source/internal/aghnet/net_internal_test.go:203
            	Error:      	Received unexpected error:
            	            	listen udp 127.0.0.1:0: bind: operation not permitted
            	Test:       	TestCheckPort/udp_bound
    --- FAIL: TestCheckPort/can_bind (0.00s)
        net_internal_test.go:224:
            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-2514-2567479977/source/internal/aghnet/net_internal_test.go:224
            	Error:      	Received unexpected error:
            	            	listen udp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestCheckPort/can_bind
--- FAIL: TestIsAddrInUse (0.00s)
    --- FAIL: TestIsAddrInUse/addr_in_use (0.00s)
        net_internal_test.go:286:
            	Error Trace:	/nix/build/nix-build-adguardhome-0.107.64.drv-2514-2567479977/source/internal/aghnet/net_internal_test.go:286
            	Error:      	Received unexpected error:
            	            	listen tcp 0.0.0.0:0: bind: operation not permitted
            	Test:       	TestIsAddrInUse/addr_in_use
FAIL
FAIL	github.com/AdguardTeam/AdGuardHome/internal/aghnet	0.013s
FAIL</pre>
