From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubefwd: 1.22.5 -> 1.25.9
Date: Sun, 04 Jan 2026 02:15:47 +0000
Message-ID: <476762.c3707539000@nixpkgs.nixlore.dev>
In-Reply-To: <476762@nixpkgs.nixlore.dev>
References: <476762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476762#issuecomment-3707539000
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476762`
Commit: `c5952aa459a5593589c787dd57be89bae7277ea7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kubefwd

---

Error logs: `x86_64-linux`

kubefwd
<pre>Building subPackage ./pkg/fwdcfg
Building subPackage ./pkg/fwdhost
Building subPackage ./pkg/fwdip
Building subPackage ./pkg/fwdmcp
Building subPackage ./pkg/fwdmcp/testutil
Building subPackage ./pkg/fwdmetrics
Building subPackage ./pkg/fwdnet
Building subPackage ./pkg/fwdns
Building subPackage ./pkg/fwdport
Building subPackage ./pkg/fwdpub
Building subPackage ./pkg/fwdservice
Building subPackage ./pkg/fwdsvcregistry
Building subPackage ./pkg/fwdtui
Building subPackage ./pkg/fwdtui/components
Building subPackage ./pkg/fwdtui/events
Building subPackage ./pkg/fwdtui/state
Building subPackage ./pkg/fwdtui/styles
Building subPackage ./pkg/utils
Building subPackage ./test/integration
main module (github.com/txn2/kubefwd) does not contain package github.com/txn2/kubefwd/test/integration</pre>
