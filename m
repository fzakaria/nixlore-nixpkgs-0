From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 03:52:47 +0000
Message-ID: <551948.c5275744411@nixpkgs.nixlore.dev>
In-Reply-To: <551948@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#issuecomment-5275744411
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using https://github.com/jian-lin/niriga.
Run: https://github.com/panchoh/niriga/actions/runs/31664389449

When I run the test locally yesterday (on `x86_64-linux`) I also got same or similar issues (`CONNECTION_REFUSED`) in one of the runs. Subsequent runs went fine, so I suspect a racy test.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `aarch64-darwin`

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
        	Error Trace:	/nix/var/nix/builds/nix-4092-1107630026/source/pkg/snet/squic/net_test.go:110
        	Error:      	&quot;121&quot; is not less than &quot;50&quot;
        	Test:       	TestAcceptLoopParallelism
FAIL
FAIL	github.com/scionproto/scion/pkg/snet/squic	1.801s
FAIL</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `aarch64-linux`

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
        	Error:      	&quot;122&quot; is not less than &quot;50&quot;
        	Test:       	TestAcceptLoopParallelism
FAIL
FAIL	github.com/scionproto/scion/pkg/snet/squic	1.620s
FAIL</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- scion
- scion-bootstrapper
