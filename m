From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: 0.3.0 -> 0.6.0
Date: Tue, 01 Sep 2026 12:31:50 +0000
Message-ID: <558650.c5493986568@nixpkgs.nixlore.dev>
In-Reply-To: <558650@nixpkgs.nixlore.dev>
References: <558650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558650#issuecomment-5493986568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  tailcat> Building subPackage ./cmd/tailcat
  tailcat> buildPhase completed in 43 seconds
  tailcat> Running phase: checkPhase
  tailcat> --- FAIL: TestServeExitNode (20.14s)
  tailcat>     serve_test.go:109: DERP httpsrv listener: 127.0.0.1:38899
  tailcat>     serve_test.go:113: server blob: tco2FwWCC1mx2UIh_iVU7XvhY7RDEYS30V1eOGaBV-ywixvEMBK2FrWCDpZjuADUOehAPBDz-lquA2mOY3zdnVz0LMULfCGONGMGFpAQ
  tailcat>     --- FAIL: TestServeExitNode/client_ipport (10.02s)
  tailcat>         serve_test.go:119: client to 127.0.0.1:41269: exit status 1
  tailcat>             client stderr:
  tailcat>             2026/09/01 12:21:38 tailcat Ping: context deadline exceeded
  tailcat>     --- FAIL: TestServeExitNode/socks5 (10.02s)
  tailcat>         serve_test.go:143: socks: 2026/09/01 12:21:48 tailcat Ping: context deadline exceeded
  tailcat>         serve_test.go:150: never saw the SOCKS proxy address on stderr
  tailcat>     stuntest.go:65: STUN server shutdown
  tailcat> FAIL
  tailcat> FAIL   github.com/tailscale/tailcat/cmd/tailcat        62.405s
  tailcat> FAIL
```
