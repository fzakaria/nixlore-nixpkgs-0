From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.92.4 -> 1.92.5
Date: Wed, 07 Jan 2026 04:39:42 +0000
Message-ID: <477557.r3633320271@nixpkgs.nixlore.dev>
In-Reply-To: <477557@nixpkgs.nixlore.dev>
References: <477557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477557#pullrequestreview-3633320271
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477557`
Commit: `e040e4b0ebf90587c606adf66ae0fe7568858cc0`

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
<pre>ok         tailscale.com/net/stunserver    0.003s
ok      tailscale.com/net/tcpinfo       0.023s
ok      tailscale.com/net/tlsdial       0.496s
ok      tailscale.com/net/tlsdial/blockblame    0.001s
ok      tailscale.com/net/tsaddr        0.003s
ok      tailscale.com/net/tsdial        0.002s
ok      tailscale.com/net/tshttpproxy   0.004s
ok      tailscale.com/net/tstun 0.008s
ok      tailscale.com/net/udprelay      2.711s
ok      tailscale.com/net/udprelay/endpoint     0.003s
ok      tailscale.com/packages/deb      0.006s
--- FAIL: TestGetList (0.00s)
    portlist_test.go:31: seek /proc/net/tcp: illegal seek
--- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
    portlist_test.go:53: seek /proc/net/tcp: illegal seek
--- FAIL: TestPoller (0.00s)
    portlist_test.go:76: seek /proc/net/tcp: illegal seek
FAIL
FAIL    tailscale.com/portlist  0.005s
FAIL</pre>

It seems to me there might be something wrong with my environment :(
