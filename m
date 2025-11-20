From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.90.7 -> 1.90.8
Date: Thu, 20 Nov 2025 10:32:06 +0000
Message-ID: <463235.c3557159811@nixpkgs.nixlore.dev>
In-Reply-To: <463235@nixpkgs.nixlore.dev>
References: <463235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463235#issuecomment-3557159811
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 463235` Commit: `b858377ece3e023a90c91b8e603ca4cb20da828f`
> 
> ### `aarch64-linux`
> ❌ 3 packages failed to build:
> * tailscale
> * tailscale.derper
> * trayscale
> 
> ✅ 2 packages built:
> * tailscale-gitops-pusher
> * tailscale-nginx-auth
> 
> Error logs: `aarch64-linux`
> tailscale
> ok  	tailscale.com/net/stunserver	0.009s
> ok  	tailscale.com/net/tcpinfo	0.110s
> ok  	tailscale.com/net/tlsdial	2.691s
> ok  	tailscale.com/net/tlsdial/blockblame	0.008s
> ok  	tailscale.com/net/tsaddr	0.015s
> ok  	tailscale.com/net/tsdial	0.011s
> ok  	tailscale.com/net/tshttpproxy	0.020s
> ok  	tailscale.com/net/tstun	0.038s
> ok  	tailscale.com/net/udprelay	16.975s
> ok  	tailscale.com/net/udprelay/endpoint	0.011s
> ok  	tailscale.com/packages/deb	0.033s
> --- FAIL: TestGetList (0.00s)
>     portlist_test.go:19: seek /proc/net/tcp: illegal seek
> --- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
>     portlist_test.go:40: seek /proc/net/tcp: illegal seek
> --- FAIL: TestPoller (0.00s)
>     portlist_test.go:61: seek /proc/net/tcp: illegal seek
> FAIL
> FAIL	tailscale.com/portlist	0.016s
> FAIL

It was [due to old kernel](https://github.com/tailscale/tailscale/issues/16966#issuecomment-3234340216) on my arm64 VM.
