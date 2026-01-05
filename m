From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.92.3 -> 1.92.4
Date: Mon, 05 Jan 2026 16:58:11 +0000
Message-ID: <476474.c3711287026@nixpkgs.nixlore.dev>
In-Reply-To: <476474@nixpkgs.nixlore.dev>
References: <476474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476474#issuecomment-3711287026
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476474`
Commit: `c777297ea9dfbddc741bcc51e6f33aa80c6ed1fb`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

Error logs: `aarch64-linux`

tailscale
<pre>ok  	tailscale.com/net/stunserver	0.004s
ok  	tailscale.com/net/tcpinfo	0.025s
ok  	tailscale.com/net/tlsdial	0.434s
ok  	tailscale.com/net/tlsdial/blockblame	0.004s
ok  	tailscale.com/net/tsaddr	0.008s
ok  	tailscale.com/net/tsdial	0.006s
ok  	tailscale.com/net/tshttpproxy	0.011s
ok  	tailscale.com/net/tstun	0.016s
ok  	tailscale.com/net/udprelay	3.085s
ok  	tailscale.com/net/udprelay/endpoint	0.008s
ok  	tailscale.com/packages/deb	0.015s
--- FAIL: TestGetList (0.00s)
    portlist_test.go:31: seek /proc/net/tcp: illegal seek
--- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
    portlist_test.go:53: seek /proc/net/tcp: illegal seek
--- FAIL: TestPoller (0.00s)
    portlist_test.go:76: seek /proc/net/tcp: illegal seek
FAIL
FAIL	tailscale.com/portlist	0.007s
FAIL</pre>
