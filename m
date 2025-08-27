From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.86.4 -> 1.86.5
Date: Wed, 27 Aug 2025 14:40:08 +0000
Message-ID: <437536.c3228484199@nixpkgs.nixlore.dev>
In-Reply-To: <437536@nixpkgs.nixlore.dev>
References: <437536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3228484199
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437536`
Commit: `0f80c96611163ee3d1ed1de502d48ec271dbeeef`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

Error logs: `x86_64-linux`

tailscale
<pre>ok  	tailscale.com/net/stunserver	0.002s
ok  	tailscale.com/net/tcpinfo	0.032s
ok  	tailscale.com/net/tlsdial	0.656s
ok  	tailscale.com/net/tlsdial/blockblame	0.002s
ok  	tailscale.com/net/tsaddr	0.005s
ok  	tailscale.com/net/tsdial	0.003s
ok  	tailscale.com/net/tshttpproxy	0.006s
ok  	tailscale.com/net/tstun	0.010s
ok  	tailscale.com/net/udprelay	0.113s
ok  	tailscale.com/net/udprelay/endpoint	0.004s
ok  	tailscale.com/packages/deb	0.010s
--- FAIL: TestGetList (0.00s)
    portlist_test.go:19: seek /proc/net/tcp: illegal seek
--- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
    portlist_test.go:40: seek /proc/net/tcp: illegal seek
--- FAIL: TestPoller (0.00s)
    portlist_test.go:61: seek /proc/net/tcp: illegal seek
FAIL
FAIL	tailscale.com/portlist	0.005s
FAIL</pre>
