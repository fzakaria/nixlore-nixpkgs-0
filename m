From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.1 -> 1.104.2
Date: Wed, 21 Oct 2026 04:38:14 +0000
Message-ID: <576637.c6308174259@nixpkgs.nixlore.dev>
In-Reply-To: <576637@nixpkgs.nixlore.dev>
References: <576637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576637#issuecomment-6308174259
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576637 --package tailscale.tests`
Commit: `28427eef571bbb085812d3c1457bf2b4e85f5272`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tailscale.tests.go-drive

  ✅ 20 tests built:

- tailscale.tests.go-client
- tailscale.tests.go-derp
- tailscale.tests.go-feature
- tailscale.tests.go-ipn
- tailscale.tests.go-k8s-operator
- tailscale.tests.go-kube
- tailscale.tests.go-net
- tailscale.tests.go-other
- tailscale.tests.go-ssh
- tailscale.tests.go-tsnet
- tailscale.tests.go-tstest
- tailscale.tests.go-tsweb
- tailscale.tests.go-control
- tailscale.tests.go-util
- tailscale.tests.go-wgengine
- tailscale.tests.go-cmd
- tailscale.tests.tailscale-nginx-auth
- tailscale.tests.go-cmd-testwrapper
- tailscale.tests.go-types
- tailscale.tests.headscale

---

tailscale.tests.go-drive
<pre>        + goroutine profile: total 3

        + 1 @ 0x49020a 0x468977 0x720345 0x496f21
        + #	0x720344	github.com/jellydator/ttlcache/v3.(*Cache[...]).Start+0x1c4	/build/source/vendor/github.com/jellydator/ttlcache/v3/cache.go:701
    resource.go:65: goroutine count: expected 2, got 3
2026/10/21 04:30:42 statcache.set error: XML syntax error on line 1: attribute name without = in element
--- FAIL: TestUnicodeNormalizationInsensitivity (3.23s)
    resource.go:61: goroutine diff (-start +end):
        - goroutine profile: total 3
        + goroutine profile: total 5

        - 1 @ 0x49020a 0x468977 0x720345 0x496f21
        + 3 @ 0x49020a 0x468977 0x720345 0x496f21
          #	0x720344	github.com/jellydator/ttlcache/v3.(*Cache[...]).Start+0x1c4	/build/source/vendor/github.com/jellydator/ttlcache/v3/cache.go:701
    resource.go:65: goroutine count: expected 3, got 5
FAIL
FAIL	tailscale.com/drive/driveimpl/compositedav	6.989s
ok  	tailscale.com/drive/driveimpl/dirfs	0.212s
ok  	tailscale.com/drive/driveimpl/shared	0.021s
FAIL</pre>
