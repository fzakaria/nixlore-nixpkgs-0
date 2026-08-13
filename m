From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 15:56:39 +0000
Message-ID: <551948.rc3776926974@nixpkgs.nixlore.dev>
In-Reply-To: <551948.rc3772504803@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev> <551948.rc3772504803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#discussion_r3776926974
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix

And another failure at `x86_64-linux`: https://github.com/panchoh/niriga/actions/runs/31716977373/job/94507265094

I’m going to rebase on top of `nixpkgs-unstable` and rerun the tests.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `c57cda269b295c0bf5ca885d7075ae001bb0604c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- scion
- scion-bootstrapper

---

scion
<pre>    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:110:
        	Error Trace:	/build/source/pkg/snet/squic/net_test.go:110
        	Error:      	&quot;78&quot; is not less than &quot;50&quot;
        	Test:       	TestAcceptLoopParallelism
FAIL
FAIL	github.com/scionproto/scion/pkg/snet/squic	1.777s
FAIL</pre>
