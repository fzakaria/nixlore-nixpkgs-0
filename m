From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.88.3 -> 1.88.4
Date: Wed, 15 Oct 2025 09:42:15 +0000
Message-ID: <452121.c3405512793@nixpkgs.nixlore.dev>
In-Reply-To: <452121@nixpkgs.nixlore.dev>
References: <452121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452121#issuecomment-3405512793
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452121`
Commit: [`2d3f530b7061ba9983cc8c2f5fe2d51113cfea0e`](https://github.com/NixOS/nixpkgs/commit/2d3f530b7061ba9983cc8c2f5fe2d51113cfea0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d3f530b7061ba9983cc8c2f5fe2d51113cfea0e..pull/452121/head))
Merge: [`093a16617b522c347d53f750ad3476d0faa65f29`](https://github.com/NixOS/nixpkgs/commit/093a16617b522c347d53f750ad3476d0faa65f29)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18523590465

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
- trayscale

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
- trayscale

---
### `x86_64-darwin` (sandbox = relaxed)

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
<pre>created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 50
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76

goroutine 5334 [select, 9 minutes]:
github.com/hashicorp/raft.(*Raft).runFSM(0xc001e522c8)
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/fsm.go:240 +0x265
github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 50
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76

goroutine 5373 [select, 9 minutes]:
github.com/hashicorp/raft.(*Raft).runFSM(0xc001e52588)
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/fsm.go:240 +0x265
github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 50
	/nix/build/nix-8146-2418830792/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76
FAIL	tailscale.com/tsconsensus	601.513s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale.derper
- trayscale
