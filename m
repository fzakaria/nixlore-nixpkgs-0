From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 26 Jul 2025 15:05:35 +0000
Message-ID: <428442.c3122030307@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3122030307
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428442`
Commit: `6ad4e82f393a797b6fccc00a53bc51616a55f2e0`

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
<pre>github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 28
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76

goroutine 5147 [select]:
github.com/hashicorp/raft.(*NetworkTransport).listen(0xc002d5afc0)
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/net_transport.go:586 +0x1aa
created by github.com/hashicorp/raft.NewNetworkTransportWithConfig in goroutine 28
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/net_transport.go:242 +0x2ac

goroutine 5150 [select, 3 minutes]:
github.com/hashicorp/raft.(*Raft).runSnapshots(0xc002d1db88)
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/snapshot.go:74 +0x18b
github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 28
	/private/tmp/nix-build-tailscale-1.86.1.drv-0/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76
FAIL	tailscale.com/tsconsensus	600.055s
FAIL</pre>
