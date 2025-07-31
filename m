From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Thu, 31 Jul 2025 17:49:45 +0000
Message-ID: <428442.c3140853242@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3140853242
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428442`
Commit: `0a1c3249a287685384b066b2b1cc47a31bfafd7d`

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

Error logs: `x86_64-darwin`

tailscale
<pre>ok  	tailscale.com/tempfork/acme	4.335s
ok  	tailscale.com/tempfork/gliderlabs/ssh	0.013s
ok  	tailscale.com/tempfork/heap	0.011s
ok  	tailscale.com/tempfork/sshtest/ssh	0.879s
ok  	tailscale.com/tka	1.342s
ok  	tailscale.com/tsconsensus	46.899s
ok  	tailscale.com/tsnet	0.024s [no tests to run]
ok  	tailscale.com/tstest	0.033s
ok  	tailscale.com/tstest/archtest	0.008s
ok  	tailscale.com/tstest/deptest	0.015s
ok  	tailscale.com/tstest/iosdeps	0.315s
ok  	tailscale.com/tstest/jsdeps	0.297s
ok  	tailscale.com/tstest/natlab	0.013s
--- FAIL: TestProtocolQEMU (0.00s)
    vnet_test.go:539: listen unix /nix/var/nix/builds/nix-build-tailscale-1.86.2.drv-1289-2658856026/TestProtocolQEMU331567467/001/vnet.sock: bind: invalid argument
--- FAIL: TestProtocolUnixDgram (0.00s)
    vnet_test.go:588: listen unixgram /nix/var/nix/builds/nix-build-tailscale-1.86.2.drv-1289-2658856026/TestProtocolUnixDgram3125167875/001/vnet.sock: bind: invalid argument
FAIL
FAIL	tailscale.com/tstest/natlab/vnet	0.053s
FAIL</pre>
